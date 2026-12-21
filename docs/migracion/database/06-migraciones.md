# Fuentes, versiones y migraciones

[README](README.md) · [06-migraciones](06-migraciones.md) · [10-riesgos-bd](10-riesgos-bd.md)

## Cómo leer el catálogo

S identifica un SQL y P un PHP. El número después de los dos puntos identifica la línea inicial del objeto, cláusula o sentencia en el archivo de origen. Los códigos pertenecen a esta revisión. El [diccionario](04-diccionario-datos.md) reúne las variantes por nombre literal y la [matriz](05-relaciones.md) conserva las acciones de las claves foráneas.

| Conjunto | Archivos SQL leídos | Clasificación |
|---|---:|---|
| database/migrations, nivel raíz | 59 | Incluye ejemplos, ajustes, una reversión y cambios operativos. Se excluyó un archivo identificado como respaldo |
| migrations/fixes | 4 | Correctivos de asistencia |
| migrations/master | 6 | Registro de empresas y seguimiento |
| migrations/tenant | 47 | 44 ordinarios, dos .down.sql y un HOTFIX |
| database/migrations_consolidated | 54 | Histórico con esquemas y cambios repetidos |
| database/install | 8 | Cuatro alternativas y los cuatro archivos referenciados por WizardModel |
| database, raíz | 6 | Esquemas y extensiones |
| database/queries y database/scripts | 4 | Diagnóstico y calendario |
| databases | 16 | Familia histórica en plural, incluidos nueve archivos con prefijo migration_ que se cuentan aparte de los directorios de migración |
| Raíz del proyecto, scripts y pruebas | 11 | Complementos y consultas |

**Total** de 215 SQL. Hay 116 archivos analizados bajo migrations, 113 sin sufijo de reversión. Junto con los 54 consolidados se obtienen 170 archivos en familias de migración. No se interpreta esta suma como número de versiones únicas o exitosas. Los 355 PHP abarcan 325 de app, dos de bin, 17 de database, dos de databases, tres utilidades raíz y seis de scripts/cron. Las rutas excluidas incluyen copias, archivos de datos, prueba de conexión y utilidades ajenas al alcance estructural.

## Alta nueva y actualización posterior

| Vía | Descubrimiento y orden | Registro y límites |
|---|---|---|
| WizardModel:190–264,276–322 | S009 estructura, S010 procedimientos, S011 triggers, S012 semilla de relaciones. Continúa si falta algún archivo del primer conjunto | S009 incluye DROP TABLE antes de definiciones. Entre las categorías con INSERT aparecen opciones de empresa, roles, menús, horarios, tipos, conceptos y calendarios de configuración. No se publican valores |
| WizardModel:336–466,481–508 | Solo SQL directos en tenant. Excluye nombres con HOTFIX. No excluye explícitamente .down.sql. Ordena por fecha extraída o nombre para archivos sin fecha | 46 candidatos por nombre, incluidas S121 y S126 de reversión. SqlImporter sin transacción para esta etapa. Suma fallos y continúa tras excepciones de archivo. No se detectó escritura de schema_migrations en ese bucle |
| P294:72–149,226–288 | CLI de empresa. Excluye .down.sql y no se observó el filtro HOTFIX del asistente. Orden lexicográfico de la versión de cabecera o nombre base | 45 candidatos por nombre. Compara versión y checksum. Si cambia avisa y no repite. ensureMigrationsTable precede a la rama dryRun (105–115), por lo que esa opción puede crear una tabla |
| P547:46,144,230–272, P548:124 y P549:95–175 | Otros ejecutores de la raíz. P547 consulta empresas activas y busca archivos en tenant. P549 usa archivo y lote | Crean migrations_history. No se ha demostrado sincronización con schema_migrations ni con migration_log |
| P543:86–89,125,192,251–253 | bin/test-migration-system.php importa un caso y su reversión | Contiene DROP TABLE y alteraciones. No es una verificación de solo lectura y no se ejecutó |

## Transacción y recuperación

`app/Core/SqlImporter.php:37–75,85–201,215–345` configura PDO MySQL, admite sustituciones, separa delimitadores, maneja comentarios y selecciona query o exec según la sentencia. Con transacciones habilitadas intenta comenzar una en la línea 107. Verifica el estado de la conexión antes de confirmar o revertir.

P294:171–215 crea SqlImporter con la opción predeterminada, abre transacción y luego importa. El importador puede intentar una segunda apertura en la misma conexión. Si la importación prospera, el ejecutor registra versión, descripción, ruta, duración y checksum antes del commit. El DDL MySQL puede confirmar de forma implícita. El historial por sí solo no certifica atomicidad ni ausencia de cambios tras un error.

P294:325–377 selecciona versiones recientes por fecha, deriva el nombre .down.sql de la ruta registrada, omite archivos ausentes e intenta eliminar la versión al revertir. Solo se localizaron dos archivos de reversión en tenant y uno en la raíz. El retorno al estado anterior no está demostrado. P294:493–507 también puede devolver una lista vacía tras un error consultando la maestra.

**Recomendación posterior.** Comprobar por empresa versión registrada, definición efectiva y cambios parciales antes de cualquier reintento. Verificar casos de archivo faltante, versión repetida, discrepancia de checksum, doble apertura y orden alta/CLI. Las comprobaciones activas quedan fuera de A.

## DDL generado desde PHP

P273:112 crea system_logs. P294:304 y P543:89 contienen schema_migrations. P547:230, P548:124 y P549:95 crean migrations_history. P561:74,89 contiene una copia auxiliar y acumulados_por_planilla. P562:63 contiene tipos_acumulados. WizardModel:187 crea la base. Las cinco tablas auxiliares de copia se reconocieron únicamente por declaraciones presentes en las fuentes permitidas. No se abrió ningún respaldo.

## Fuentes SQL

C y A cuentan sentencias detectadas, no tablas adicionales. O agrupa vistas, procedimientos, funciones, eventos y triggers. C incluye las cinco declaraciones auxiliares de copia. La última columna señala DROP TABLE o renombre. Los archivos sin DDL identificado pueden contener semillas, ajustes, verificación o SQL dinámico.

| ID | Archivo | Familia | C | A | O | Bajas o renombres |
|---|---|---|---|---|---|---|
| S001 | `add_reabierta_estado.sql` | Auxiliar | 1 | 2 | 0 | — |
| S002 | `create_acumulados_por_planilla_table.sql` | Auxiliar | 1 | 0 | 0 | — |
| S003 | `database/add_employee_fields.sql` | Esquema o extensión | 0 | 3 | 1 | — |
| S004 | `database/company_table.sql` | Esquema o extensión | 1 | 0 | 0 | — |
| S005 | `database/install/install.sql` | Instalación alternativa | 26 | 0 | 3 | — |
| S006 | `database/install/install_clean.sql` | Instalación alternativa | 26 | 0 | 3 | — |
| S007 | `database/install/install_clean_fixed.sql` | Instalación alternativa | 29 | 0 | 0 | admin→DROP, attendance→DROP, cargos→DROP, cashadvance→DROP, companies→DROP, concepto→DROP, concepto_frecuencias→DROP, concepto_situaciones→DROP, concepto_tipos_planilla→DROP, creditors→DROP, creditors_table→DROP, deductions→DROP, employees→DROP, frecuencias→DROP, funciones→DROP, menu_items→DROP, organigrama→DROP, overtime→DROP, partidas→DROP, planilla_cabecera→DROP, planilla_detalle→DROP, posiciones→DROP, position→DROP, role_permissions→DROP, roles→DROP, route_permissions→DROP, schedules→DROP, situaciones→DROP, tipos_planilla→DROP |
| S008 | `database/install/install_real_schema.sql` | Instalación alternativa | 29 | 0 | 0 | admin→DROP, attendance→DROP, cargos→DROP, cashadvance→DROP, companies→DROP, concepto→DROP, concepto_frecuencias→DROP, concepto_situaciones→DROP, concepto_tipos_planilla→DROP, creditors→DROP, creditors_table→DROP, deductions→DROP, employees→DROP, frecuencias→DROP, funciones→DROP, menu_items→DROP, organigrama→DROP, overtime→DROP, partidas→DROP, planilla_cabecera→DROP, planilla_detalle→DROP, posiciones→DROP, position→DROP, role_permissions→DROP, roles→DROP, route_permissions→DROP, schedules→DROP, situaciones→DROP, tipos_planilla→DROP |
| S009 | `database/install/planilla_base.sql` | Instalador Wizard | 63 | 0 | 16 | acumulados_por_empleado→DROP, acumulados_por_planilla→DROP, admin→DROP, attendance→DROP, attendance_absence_log→DROP, attendance_alerts→DROP, attendance_api_config→DROP, attendance_calculations→DROP, attendance_concepts_mapping→DROP, attendance_detail→DROP, attendance_devices→DROP, attendance_file_imports→DROP, attendance_header→DROP, attendance_raw_data→DROP, attendance_records→DROP, attendance_sync_log→DROP, business_calendar→DROP, calendar_sync_log→DROP, cargos→DROP, cashadvance→DROP, companies→DROP, concepto→DROP, concepto_frecuencias→DROP, concepto_situaciones→DROP, concepto_tipos_planilla→DROP, conceptos_acumulados→DROP, creditors→DROP, creditors_table→DROP, deductions→DROP, empleados_acumulados_historicos→DROP, employee_payroll_salaries→DROP, employee_terminations→DROP, employees→DROP, frecuencias→DROP, funciones→DROP, liquidation_calculations→DROP, liquidation_config→DROP, liquidation_history→DROP, menu_items→DROP, organigrama→DROP, overtime→DROP, partidas→DROP, payroll_attendance_details→DROP, payroll_attendance_summary→DROP, planilla_auditoria→DROP, planilla_cabecera→DROP, planilla_detalle→DROP, planillas_acumulados_consolidados→DROP, posiciones→DROP, position→DROP, role_permissions→DROP, roles→DROP, route_permissions→DROP, schedules→DROP, situaciones→DROP, temp_planilla_detalle→DROP, tipos_acumulados→DROP, tipos_planilla→DROP, vacation_annual_balances→DROP, vacation_calculations→DROP, vacation_calendar→DROP, vacation_policies→DROP, vacation_requests→DROP |
| S010 | `database/install/planilla_base_sp.sql` | Instalador Wizard | 0 | 0 | 5 | — |
| S011 | `database/install/planilla_base_trg.sql` | Instalador Wizard | 0 | 0 | 7 | — |
| S012 | `database/install/seed_concepto_relations.sql` | Instalador Wizard | 0 | 8 | 0 | — |
| S013 | `database/migrations/2025_09_27_1400_fix_acumulados_por_planilla_frecuencia.sql` | Raíz de migraciones | 0 | 5 | 0 | — |
| S014 | `database/migrations/2025_10_06_add_patronal_to_acumulados_tipo_concepto.sql` | Raíz de migraciones | 0 | 1 | 0 | — |
| S015 | `database/migrations/2025_10_09_attendance_api_integration.sql` | Raíz de migraciones | 3 | 0 | 0 | — |
| S016 | `database/migrations/2025_10_10_attendance_calculations.sql` | Raíz de migraciones | 2 | 0 | 0 | — |
| S017 | `database/migrations/2025_10_10_employee_payroll_salaries.sql` | Raíz de migraciones | 2 | 0 | 0 | — |
| S018 | `database/migrations/2025_10_17_attendance_refactor_structure.sql` | Raíz de migraciones | 4 | 0 | 0 | — |
| S019 | `database/migrations/2025_10_20_attendance_alerts_system.sql` | Raíz de migraciones | 1 | 0 | 9 | — |
| S020 | `database/migrations/2025_10_20_payroll_attendance_integration.sql` | Raíz de migraciones | 3 | 0 | 3 | — |
| S021 | `database/migrations/2025_10_23_add_attendance_detail_fk.sql` | Raíz de migraciones | 0 | 2 | 0 | — |
| S022 | `database/migrations/2025_10_23_fix_attendance_calculations_fk.sql` | Raíz de migraciones | 0 | 5 | 0 | — |
| S023 | `database/migrations/2025_10_30_create_attendance_records.sql` | Raíz de migraciones | 1 | 0 | 9 | — |
| S024 | `database/migrations/2025_11_03_add_lunch_break_to_attendance_detail.sql` | Raíz de migraciones | 0 | 1 | 3 | — |
| S025 | `database/migrations/2025_11_03_add_lunch_break_to_attendance_detail_fixed.sql` | Raíz de migraciones | 0 | 9 | 3 | — |
| S026 | `database/migrations/2025_11_03_add_lunch_break_to_schedules.sql` | Raíz de migraciones | 0 | 1 | 0 | — |
| S027 | `database/migrations/2025_11_03_add_marca_asistencia_to_employees.sql` | Raíz de migraciones | 0 | 1 | 0 | — |
| S028 | `database/migrations/2025_11_12_fix_vacation_balance_calculation.sql` | Raíz de migraciones | 0 | 0 | 0 | — |
| S029 | `database/migrations/2025_11_13_add_paid_holiday_to_business_calendar.sql` | Raíz de migraciones | 0 | 1 | 0 | — |
| S030 | `database/migrations/2025_11_13_create_calendar_sync_log.sql` | Raíz de migraciones | 1 | 0 | 0 | — |
| S031 | `database/migrations/2025_11_15_add_overtime_approval_to_attendance_calculations.sql` | Raíz de migraciones | 0 | 2 | 4 | — |
| S032 | `database/migrations/2025_11_15_add_overtime_eligible_to_employees.sql` | Raíz de migraciones | 0 | 1 | 0 | — |
| S033 | `database/migrations/2025_11_15_add_payroll_id_to_vacation_requests.sql` | Raíz de migraciones | 0 | 2 | 0 | — |
| S034 | `database/migrations/2025_11_15_add_tolerance_fields_to_schedules.sql` | Raíz de migraciones | 0 | 1 | 0 | — |
| S035 | `database/migrations/2025_11_15_complete_overtime_migration.sql` | Raíz de migraciones | 0 | 0 | 4 | — |
| S036 | `database/migrations/2025_11_15_final_overtime_setup.sql` | Raíz de migraciones | 0 | 0 | 4 | — |
| S037 | `database/migrations/2025_11_20_000001_add_example_test_column.down.sql` | Reversión | 0 | 2 | 0 | — |
| S038 | `database/migrations/2025_11_20_000001_add_example_test_column.sql` | Raíz de migraciones | 0 | 2 | 0 | — |
| S039 | `database/migrations/2025_11_26_create_role_actions_system.sql` | Raíz de migraciones | 2 | 0 | 2 | — |
| S040 | `database/migrations/2025_11_26_update_menu_items_system_modules.sql` | Raíz de migraciones | 0 | 8 | 0 | — |
| S041 | `database/migrations/2025_12_05_add_email_config_to_companies.sql` | Raíz de migraciones | 0 | 8 | 0 | — |
| S042 | `database/migrations/2026_02_02_overtime_approval_system.sql` | Raíz de migraciones | 2 | 0 | 3 | — |
| S043 | `database/migrations/EJECUTAR_DESPUES_DE_MIGRAR_marcar_superadmin.sql` | Raíz de migraciones | 0 | 0 | 0 | — |
| S044 | `database/migrations/add_employee_contract_payment_fields.sql` | Raíz de migraciones | 0 | 3 | 0 | — |
| S045 | `database/migrations/add_gastos_representacion_to_employees.sql` | Raíz de migraciones | 0 | 1 | 0 | — |
| S046 | `database/migrations/add_liquidation_cancellation_system.sql` | Raíz de migraciones | 0 | 4 | 0 | — |
| S047 | `database/migrations/add_logos_to_companies.sql` | Raíz de migraciones | 0 | 2 | 0 | — |
| S048 | `database/migrations/add_missing_liquidation_concepts.sql` | Raíz de migraciones | 0 | 0 | 0 | — |
| S049 | `database/migrations/add_organigrama_id_to_employees.sql` | Raíz de migraciones | 0 | 3 | 0 | — |
| S050 | `database/migrations/add_organizational_hierarchy.sql` | Raíz de migraciones | 0 | 2 | 4 | — |
| S051 | `database/migrations/add_organizational_hierarchy_fixed.sql` | Raíz de migraciones | 0 | 4 | 2 | — |
| S052 | `database/migrations/add_organizational_hierarchy_safe.sql` | Raíz de migraciones | 0 | 6 | 2 | — |
| S053 | `database/migrations/add_organizational_hierarchy_simple.sql` | Raíz de migraciones | 0 | 6 | 0 | — |
| S054 | `database/migrations/add_payroll_signature_fields.sql` | Raíz de migraciones | 0 | 1 | 0 | — |
| S055 | `database/migrations/add_referencia_valor_to_planilla_detalle.sql` | Raíz de migraciones | 0 | 2 | 0 | — |
| S056 | `database/migrations/add_tipo_acumulado_to_acumulados_por_empleado.sql` | Raíz de migraciones | 0 | 1 | 0 | — |
| S057 | `database/migrations/change_frecuencia_to_id_acumulados_por_empleado.sql` | Raíz de migraciones | 0 | 5 | 0 | — |
| S058 | `database/migrations/change_organigrama_path_to_id_planilla_detalle.sql` | Raíz de migraciones | 0 | 2 | 0 | — |
| S059 | `database/migrations/complete_liquidation_cancellation_system.sql` | Raíz de migraciones | 0 | 1 | 0 | — |
| S060 | `database/migrations/create_acumulados_tables.sql` | Raíz de migraciones | 4 | 0 | 2 | — |
| S061 | `database/migrations/create_business_calendar.sql` | Raíz de migraciones | 1 | 0 | 0 | — |
| S062 | `database/migrations/create_liquidation_system.sql` | Raíz de migraciones | 4 | 1 | 0 | — |
| S063 | `database/migrations/create_vacation_system.sql` | Raíz de migraciones | 5 | 0 | 0 | — |
| S064 | `database/migrations/fix_frecuencia_cleanup_planilla_fix_2025_09_26.sql` | Raíz de migraciones | 0 | 1 | 0 | — |
| S065 | `database/migrations/fix_liquidation_concepts_safe.sql` | Raíz de migraciones | 0 | 0 | 0 | — |
| S066 | `database/migrations/fix_liquidation_final_clean.sql` | Raíz de migraciones | 0 | 0 | 0 | — |
| S067 | `database/migrations/fix_missing_frecuencia_fk_local.sql` | Raíz de migraciones | 0 | 1 | 0 | — |
| S068 | `database/migrations/fix_planilla_estado_enum.sql` | Raíz de migraciones | 0 | 1 | 0 | — |
| S069 | `database/migrations/fixes/2025_10_28_fix_attendance_data_cleanup.sql` | Corrección | 3 | 0 | 0 | employees_backup_20251028→DROP, attendance_header_backup_20251028→DROP, attendance_detail_backup_20251028→DROP |
| S070 | `database/migrations/fixes/2025_10_28_fix_attendance_mysql8_critical.sql` | Corrección | 2 | 6 | 0 | — |
| S071 | `database/migrations/fixes/2025_10_28_fix_attendance_mysql8_procedures.sql` | Corrección | 0 | 0 | 3 | — |
| S072 | `database/migrations/fixes/2025_10_28_fix_attendance_mysql8_views.sql` | Corrección | 0 | 0 | 7 | — |
| S073 | `database/migrations/improve_liquidation_calculations_structure.sql` | Raíz de migraciones | 0 | 3 | 0 | — |
| S074 | `database/migrations/master/2025_11_18_create_tenants.sql` | Maestra | 1 | 1 | 0 | — |
| S075 | `database/migrations/master/2025_11_21_add_company_info_to_tenants.sql` | Maestra | 0 | 4 | 0 | — |
| S076 | `database/migrations/master/2025_11_21_add_licenses_to_existing_tenants.sql` | Maestra | 0 | 0 | 0 | — |
| S077 | `database/migrations/master/2025_11_24_add_license_sync_fields_to_tenants.sql` | Maestra | 0 | 3 | 0 | — |
| S078 | `database/migrations/master/2025_12_24_063845_remove_unique_slug_constraint.sql` | Maestra | 0 | 2 | 0 | — |
| S079 | `database/migrations/master/2025_12_26_improve_migrations_tracking.sql` | Maestra | 0 | 6 | 0 | — |
| S080 | `database/migrations/remove_estado_laboral_enum_field.sql` | Raíz de migraciones | 0 | 1 | 0 | — |
| S081 | `database/migrations/remove_incluir_en_acumulado_field_2025_09_26.sql` | Raíz de migraciones | 0 | 1 | 0 | — |
| S082 | `database/migrations/tenant/2025_12_11_add_cargo_funcion_to_organigrama.sql` | Empresa | 0 | 4 | 0 | — |
| S083 | `database/migrations/tenant/2025_12_11_add_partida_presupuestaria_to_employees_positions.sql` | Empresa | 0 | 6 | 0 | — |
| S084 | `database/migrations/tenant/2025_12_11_create_partidas_presupuestarias.sql` | Empresa | 1 | 0 | 0 | — |
| S085 | `database/migrations/tenant/2025_12_11_rename_partidas_to_cuentas_contables.sql` | Empresa | 0 | 2 | 0 | partidas→cuentas_contables |
| S086 | `database/migrations/tenant/2025_12_12_add_tarifa_hora_to_employees.sql` | Empresa | 0 | 2 | 0 | — |
| S087 | `database/migrations/tenant/2025_12_17_add_cargo_to_funciones.sql` | Empresa | 0 | 0 | 0 | — |
| S088 | `database/migrations/tenant/2025_12_17_add_departamento_to_cargos.sql` | Empresa | 0 | 0 | 0 | — |
| S089 | `database/migrations/tenant/2025_12_17_clean_employees_legacy_fields.sql` | Empresa | 0 | 8 | 0 | — |
| S090 | `database/migrations/tenant/2025_12_17_clean_organigrama_legacy_fields.sql` | Empresa | 0 | 3 | 0 | — |
| S091 | `database/migrations/tenant/2025_12_18_rename_organigrama_to_departamento.sql` | Empresa | 0 | 4 | 0 | — |
| S092 | `database/migrations/tenant/2025_12_18_update_tarifa_hora_precision.sql` | Empresa | 0 | 2 | 0 | — |
| S093 | `database/migrations/tenant/2025_12_20_loans_module.sql` | Empresa | 2 | 0 | 0 | — |
| S094 | `database/migrations/tenant/2025_12_22_add_tipo_planilla_to_acumulados_por_empleado.sql` | Empresa | 0 | 1 | 0 | — |
| S095 | `database/migrations/tenant/2025_12_22_employee_daily_schedules.sql` | Empresa | 1 | 0 | 0 | — |
| S096 | `database/migrations/tenant/2025_12_23_add_creditor_to_loans.sql` | Empresa | 0 | 2 | 0 | — |
| S097 | `database/migrations/tenant/2025_12_24_add_status_to_loans.sql` | Empresa | 0 | 2 | 0 | — |
| S098 | `database/migrations/tenant/2025_12_24_create_loan_installment_concept_example.sql` | Empresa | 0 | 0 | 0 | — |
| S099 | `database/migrations/tenant/2025_12_24_update_loans_installments_status.sql` | Empresa | 0 | 4 | 0 | — |
| S100 | `database/migrations/tenant/2025_12_28_fix_unidad_migration.sql` | Empresa | 0 | 0 | 0 | — |
| S101 | `database/migrations/tenant/2025_12_28_rename_referencia_valor_to_unidad.sql` | Empresa | 0 | 1 | 0 | — |
| S102 | `database/migrations/tenant/2025_12_29_add_creditor_id_to_conceptos.sql` | Empresa | 0 | 2 | 0 | — |
| S103 | `database/migrations/tenant/2025_12_29_create_employee_files_catalogs.sql` | Empresa | 2 | 0 | 0 | — |
| S104 | `database/migrations/tenant/2025_12_29_fix_organigrama_column_names.sql` | Empresa | 0 | 5 | 0 | — |
| S105 | `database/migrations/tenant/2025_12_30_201300_fix_departamento_and_cargo_columns.sql` | Empresa | 0 | 4 | 0 | — |
| S106 | `database/migrations/tenant/2025_12_30_201400_rename_organigrama_to_departamento_all_tables.sql` | Empresa | 0 | 6 | 0 | — |
| S107 | `database/migrations/tenant/2025_12_30_add_organigrama_id_to_employees.sql` | Empresa | 0 | 2 | 0 | — |
| S108 | `database/migrations/tenant/2025_12_30_create_employee_files.sql` | Empresa | 2 | 0 | 0 | — |
| S109 | `database/migrations/tenant/2025_12_30_rename_organigrama_id_to_departamento_id.sql` | Empresa | 0 | 3 | 0 | — |
| S110 | `database/migrations/tenant/2025_12_31_140000_add_mail_config_to_companies.sql` | Empresa | 0 | 7 | 0 | — |
| S111 | `database/migrations/tenant/2025_12_31_add_employee_files_document_correlative.sql` | Empresa | 0 | 2 | 0 | — |
| S112 | `database/migrations/tenant/2025_12_31_seed_employee_license_types.sql` | Empresa | 0 | 0 | 0 | — |
| S113 | `database/migrations/tenant/2026_01_02_080000_create_employee_manual_concepts.sql` | Empresa | 1 | 0 | 0 | — |
| S114 | `database/migrations/tenant/2026_01_02_090000_add_hora_to_employee_manual_concepts.sql` | Empresa | 0 | 1 | 0 | — |
| S115 | `database/migrations/tenant/2026_01_06_fix_loan_installments_planilla_id.sql` | Empresa | 0 | 6 | 0 | — |
| S116 | `database/migrations/tenant/2026_01_12_fix_planilla_cabecera_autoincrement.sql` | Empresa | 0 | 1 | 0 | — |
| S117 | `database/migrations/tenant/2026_01_13_add_tiene_bono_asistencia_to_employees.sql` | Empresa | 0 | 1 | 0 | — |
| S118 | `database/migrations/tenant/2026_01_14_add_pagado_status_to_loans.sql` | Empresa | 0 | 1 | 0 | — |
| S119 | `database/migrations/tenant/2026_01_16_employee_additional_fields.sql` | Empresa | 2 | 0 | 0 | — |
| S120 | `database/migrations/tenant/2026_01_26_add_is_system_admin_to_admin.sql` | Empresa | 0 | 1 | 0 | — |
| S121 | `database/migrations/tenant/2026_01_26_fix_attendance_records_auto_increment.down.sql` | Reversión | 0 | 0 | 0 | — |
| S122 | `database/migrations/tenant/2026_01_26_fix_attendance_records_auto_increment.sql` | Empresa | 0 | 1 | 0 | — |
| S123 | `database/migrations/tenant/2026_02_02_add_overtime_approvals_menu_item.sql` | Empresa | 0 | 0 | 0 | — |
| S124 | `database/migrations/tenant/2026_02_02_create_overtime_approvals_tables.sql` | Empresa | 2 | 0 | 1 | — |
| S125 | `database/migrations/tenant/2026_02_24_add_innova_export_menu_item.sql` | Empresa | 0 | 0 | 0 | — |
| S126 | `database/migrations/tenant/2026_05_13_add_lunch_flexible_to_schedules.down.sql` | Reversión | 0 | 0 | 0 | — |
| S127 | `database/migrations/tenant/2026_05_13_add_lunch_flexible_to_schedules.sql` | Empresa | 0 | 2 | 0 | — |
| S128 | `database/migrations/tenant/HOTFIX_rename_organigrama_to_departamento.sql` | Correctivo excepcional | 0 | 6 | 0 | — |
| S129 | `database/migrations_consolidated/2025_09_17_0129_employee_fields.sql` | Consolidado histórico | 0 | 3 | 1 | — |
| S130 | `database/migrations_consolidated/2025_09_17_0130_company_table.sql` | Consolidado histórico | 1 | 0 | 0 | — |
| S131 | `database/migrations_consolidated/2025_09_17_0131_multitenancy_schema.sql` | Consolidado histórico | 4 | 0 | 4 | — |
| S132 | `database/migrations_consolidated/2025_09_17_0132_payroll_tables.sql` | Consolidado histórico | 7 | 1 | 4 | — |
| S133 | `database/migrations_consolidated/2025_09_17_0133_schema.sql` | Consolidado histórico | 25 | 0 | 0 | — |
| S134 | `database/migrations_consolidated/2025_09_17_0134_tenant_schema.sql` | Consolidado histórico | 29 | 0 | 0 | admin→DROP, attendance→DROP, cargos→DROP, cashadvance→DROP, companies→DROP, concepto→DROP, concepto_frecuencias→DROP, concepto_situaciones→DROP, concepto_tipos_planilla→DROP, creditors→DROP, creditors_table→DROP, deductions→DROP, employees→DROP, frecuencias→DROP, funciones→DROP, menu_items→DROP, organigrama→DROP, overtime→DROP, partidas→DROP, planilla_cabecera→DROP, planilla_detalle→DROP, posiciones→DROP, position→DROP, role_permissions→DROP, roles→DROP, route_permissions→DROP, schedules→DROP, situaciones→DROP, tipos_planilla→DROP |
| S135 | `database/migrations_consolidated/2025_09_17_0135_install.sql` | Consolidado histórico | 0 | 0 | 0 | — |
| S136 | `database/migrations_consolidated/2025_09_17_0136_signature_fields_simple.sql` | Consolidado histórico | 0 | 4 | 0 | — |
| S137 | `database/migrations_consolidated/2025_09_17_0137_agregar_permisos_acumulados.sql` | Consolidado histórico | 0 | 0 | 0 | — |
| S138 | `database/migrations_consolidated/2025_09_17_0138_check_companies_structure.sql` | Consolidado histórico | 0 | 0 | 0 | — |
| S139 | `database/migrations_consolidated/2025_09_17_0139_organigrama_simple.sql` | Consolidado histórico | 1 | 1 | 0 | — |
| S140 | `database/migrations_consolidated/2025_09_17_0140_tipos_acumulados_produccion.sql` | Consolidado histórico | 2 | 4 | 0 | — |
| S141 | `database/migrations_consolidated/2025_09_17_0141_acumulados_fixed.sql` | Consolidado histórico | 3 | 1 | 0 | — |
| S142 | `database/migrations_consolidated/2025_09_17_0142_clave_seguro_social.sql` | Consolidado histórico | 0 | 2 | 0 | — |
| S143 | `database/migrations_consolidated/2025_09_17_0143_new_acumulados_structure.sql` | Consolidado histórico | 2 | 0 | 1 | acumulados_por_planilla→acumulados_por_planilla_backup |
| S144 | `database/migrations_consolidated/2025_09_17_0144_core_acumulados_system.sql` | Consolidado histórico | 5 | 6 | 2 | — |
| S145 | `database/migrations_consolidated/2025_09_17_0145_signature_fields_only.sql` | Consolidado histórico | 1 | 4 | 0 | — |
| S146 | `database/migrations_consolidated/2025_09_17_0146_organizational_structure.sql` | Consolidado histórico | 1 | 3 | 0 | — |
| S147 | `database/migrations_consolidated/2025_09_17_0147_signature_fields_safe.sql` | Consolidado histórico | 0 | 4 | 0 | — |
| S148 | `database/migrations_consolidated/2025_09_17_0148_organizational_chart_safe.sql` | Consolidado histórico | 2 | 2 | 0 | — |
| S149 | `database/migrations_consolidated/2025_09_17_0149_pdf_reports_signatures.sql` | Consolidado histórico | 2 | 2 | 0 | — |
| S150 | `database/migrations_consolidated/2025_09_17_0150_run_migration_v3_2_complete.sql` | Consolidado histórico | 2 | 3 | 0 | — |
| S151 | `database/migrations_consolidated/2025_09_17_0151_verify_migration_v3_2_status.sql` | Consolidado histórico | 0 | 0 | 0 | — |
| S152 | `database/migrations_consolidated/2025_09_17_0152_simple_acumulados_table.sql` | Consolidado histórico | 2 | 0 | 0 | acumulados_por_planilla→DROP |
| S153 | `database/migrations_consolidated/2025_09_17_0153_tipos_acumulados_table.sql` | Consolidado histórico | 1 | 0 | 0 | — |
| S154 | `database/migrations_consolidated/2025_09_17_0154_organizational_hierarchy.sql` | Consolidado histórico | 0 | 2 | 4 | — |
| S155 | `database/migrations_consolidated/2025_09_17_0155_organizational_hierarchy_fixed.sql` | Consolidado histórico | 0 | 4 | 2 | — |
| S156 | `database/migrations_consolidated/2025_09_17_0156_organizational_hierarchy_safe.sql` | Consolidado histórico | 0 | 6 | 2 | — |
| S157 | `database/migrations_consolidated/2025_09_17_0157_organizational_hierarchy_simple.sql` | Consolidado histórico | 0 | 6 | 0 | — |
| S158 | `database/migrations_consolidated/2025_09_17_0158_payroll_signature_fields.sql` | Consolidado histórico | 0 | 1 | 0 | — |
| S159 | `database/migrations_consolidated/2025_09_17_0159_acumulados_tables.sql` | Consolidado histórico | 4 | 0 | 2 | — |
| S160 | `database/migrations_consolidated/2025_09_17_0160_planilla_estado_enum.sql` | Consolidado histórico | 0 | 1 | 0 | — |
| S161 | `database/migrations_consolidated/2025_09_17_0266_referencia_valor_to_planilla_detalle.sql` | Consolidado histórico | 0 | 2 | 0 | — |
| S162 | `database/migrations_consolidated/2025_09_17_1277_organigrama_id_to_employees.sql` | Consolidado histórico | 0 | 3 | 0 | — |
| S163 | `database/migrations_consolidated/2025_09_17_1381_logos_to_companies.sql` | Consolidado histórico | 0 | 2 | 0 | — |
| S164 | `database/migrations_consolidated/2025_09_18_1580_change_organigrama_path_to_id_planilla_detalle.sql` | Consolidado histórico | 0 | 2 | 0 | — |
| S165 | `database/migrations_consolidated/2025_09_18_1853_tipo_acumulado_to_acumulados_por_empleado.sql` | Consolidado histórico | 0 | 1 | 0 | — |
| S166 | `database/migrations_consolidated/2025_09_19_2243_change_frecuencia_to_id_acumulados_por_empleado.sql` | Consolidado histórico | 0 | 5 | 0 | — |
| S167 | `database/migrations_consolidated/2025_09_20_1141_gastos_representacion_to_employees.sql` | Consolidado histórico | 0 | 1 | 0 | — |
| S168 | `database/migrations_consolidated/2025_09_20_1647_employee_liquidation_system.sql` | Consolidado histórico | 4 | 1 | 0 | — |
| S169 | `database/migrations_consolidated/2025_09_20_2064_employee_contract_payment_fields.sql` | Consolidado histórico | 0 | 3 | 0 | — |
| S170 | `database/migrations_consolidated/2025_09_20_2075_remove_estado_laboral_enum_field.sql` | Consolidado histórico | 0 | 1 | 0 | — |
| S171 | `database/migrations_consolidated/2025_09_21_1746_vacation_management_system.sql` | Consolidado histórico | 5 | 0 | 0 | — |
| S172 | `database/migrations_consolidated/2025_09_22_1193_panama_business_calendar.sql` | Consolidado histórico | 1 | 0 | 0 | — |
| S173 | `database/migrations_consolidated/2025_09_23_1457_liquidation_cancellation_system.sql` | Consolidado histórico | 0 | 4 | 0 | — |
| S174 | `database/migrations_consolidated/2025_09_23_1459_complete_liquidation_cancellation_system.sql` | Consolidado histórico | 0 | 1 | 0 | — |
| S175 | `database/migrations_consolidated/2025_09_23_2267_improve_liquidation_calculations_structure.sql` | Consolidado histórico | 0 | 3 | 0 | — |
| S176 | `database/migrations_consolidated/2025_09_24_0671_missing_liquidation_concepts.sql` | Consolidado histórico | 0 | 0 | 0 | — |
| S177 | `database/migrations_consolidated/2025_09_24_0673_liquidation_concepts_safe.sql` | Consolidado histórico | 0 | 0 | 0 | — |
| S178 | `database/migrations_consolidated/2025_09_24_0706_liquidation_final_clean.sql` | Consolidado histórico | 0 | 0 | 0 | — |
| S179 | `database/migrations_consolidated/2025_09_24_1520_add_termination_fields_employees.sql` | Consolidado histórico | 0 | 1 | 0 | — |
| S180 | `database/migrations_consolidated/2025_10_02_0830_vacation_requests_extended_fields.sql` | Consolidado histórico | 2 | 6 | 0 | — |
| S181 | `database/migrations_consolidated/2025_10_06_1054_multiple_tipo_planilla_support.sql` | Consolidado histórico | 1 | 2 | 0 | employees_tipo_planilla_backup_20251006→DROP |
| S182 | `database/migrations_consolidated/2026_01_16_employee_additional_fields.sql` | Consolidado histórico | 2 | 0 | 0 | — |
| S183 | `database/multitenancy_schema.sql` | Esquema o extensión | 4 | 0 | 4 | — |
| S184 | `database/payroll_tables.sql` | Esquema o extensión | 7 | 1 | 4 | — |
| S185 | `database/queries/verificar_prestamos.sql` | Auxiliar | 0 | 0 | 0 | — |
| S186 | `database/schema.sql` | Esquema o extensión | 25 | 0 | 0 | — |
| S187 | `database/scripts/init_business_calendar_2025.sql` | Auxiliar | 0 | 0 | 1 | — |
| S188 | `database/scripts/insert_holidays_panama_2025.sql` | Auxiliar | 0 | 0 | 0 | — |
| S189 | `database/scripts/verify_attendance_system.sql` | Auxiliar | 0 | 0 | 0 | — |
| S190 | `database/tenant_schema.sql` | Esquema o extensión | 29 | 0 | 0 | admin→DROP, attendance→DROP, cargos→DROP, cashadvance→DROP, companies→DROP, concepto→DROP, concepto_frecuencias→DROP, concepto_situaciones→DROP, concepto_tipos_planilla→DROP, creditors→DROP, creditors_table→DROP, deductions→DROP, employees→DROP, frecuencias→DROP, funciones→DROP, menu_items→DROP, organigrama→DROP, overtime→DROP, partidas→DROP, planilla_cabecera→DROP, planilla_detalle→DROP, posiciones→DROP, position→DROP, role_permissions→DROP, roles→DROP, route_permissions→DROP, schedules→DROP, situaciones→DROP, tipos_planilla→DROP |
| S191 | `databases/add_signature_fields_simple.sql` | Histórico plural | 0 | 4 | 0 | — |
| S192 | `databases/agregar_permisos_acumulados.sql` | Histórico plural | 0 | 0 | 0 | — |
| S193 | `databases/check_companies_structure.sql` | Histórico plural | 0 | 0 | 0 | — |
| S194 | `databases/create_organigrama_simple.sql` | Histórico plural | 1 | 1 | 0 | — |
| S195 | `databases/fix_tipos_acumulados_produccion.sql` | Histórico plural | 2 | 4 | 0 | — |
| S196 | `databases/migration_acumulados_fixed.sql` | Histórico plural | 3 | 1 | 0 | — |
| S197 | `databases/migration_clave_seguro_social.sql` | Histórico plural | 0 | 2 | 0 | — |
| S198 | `databases/migration_new_acumulados_structure.sql` | Histórico plural | 2 | 0 | 1 | acumulados_por_planilla→acumulados_por_planilla_backup |
| S199 | `databases/migration_v3.1_acumulados_sistema.sql` | Histórico plural | 5 | 6 | 2 | — |
| S200 | `databases/migration_v3.2.1_solo_campos_firmas.sql` | Histórico plural | 1 | 4 | 0 | — |
| S201 | `databases/migration_v3.2.2_estructura_organizacional.sql` | Histórico plural | 1 | 3 | 0 | — |
| S202 | `databases/migration_v3.2_fix_campos_firmas_safe.sql` | Histórico plural | 0 | 4 | 0 | — |
| S203 | `databases/migration_v3.2_fix_organigrama_safe.sql` | Histórico plural | 2 | 2 | 0 | — |
| S204 | `databases/migration_v3.2_reportes_pdf_firmas.sql` | Histórico plural | 2 | 2 | 0 | — |
| S205 | `databases/run_migration_v3.2_complete.sql` | Histórico plural | 2 | 3 | 0 | — |
| S206 | `databases/verify_migration_v3.2_status.sql` | Histórico plural | 0 | 0 | 0 | — |
| S207 | `fix_acumulados_tables.sql` | Auxiliar | 3 | 0 | 0 | — |
| S208 | `pruebas/formula_isr_para_bd.sql` | Auxiliar | 0 | 0 | 0 | — |
| S209 | `scripts/check_duplicate_records.sql` | Auxiliar | 0 | 0 | 0 | — |
| S210 | `scripts/check_employee_schedules.sql` | Auxiliar | 0 | 0 | 0 | — |
| S211 | `scripts/clean_duplicate_records_only.sql` | Auxiliar | 0 | 0 | 0 | — |
| S212 | `scripts/reset_attendance_sync.sql` | Auxiliar | 0 | 2 | 0 | — |
| S213 | `update_isr_concept.sql` | Auxiliar | 0 | 0 | 0 | — |
| S214 | `update_isr_multiline.sql` | Auxiliar | 0 | 0 | 0 | — |
| S215 | `verify_vacation_payroll.sql` | Auxiliar | 0 | 0 | 0 | — |

## Efectos de procedimientos y disparadores

Los recuentos agrupan nombres declarados. No certifican que una declaración se pueda ejecutar, que el objeto persista al terminar el archivo ni que esté instalado en una empresa.

| Fuente | Evento o llamada | Tablas y efecto visible |
|---|---|---|
| S011:8–26 | Antes de actualizar alertas | attendance_alerts recibe las marcas de reconocimiento y resolución |
| S011:38–63 | Antes de insertar o actualizar cálculos | attendance_calculations inicializa el estado de horas extra, puede rechazar una actualización mediante SIGNAL y registra la fecha de decisión |
| S011:74–93 | Antes de actualizar detalle | attendance_detail recalcula minutos de almuerzo y exceso según marcaciones y horario |
| S011:104–138 | Antes de insertar o actualizar registros | attendance_records deriva fecha, hora e identificador de deduplicación |
| S131:118,125 y S183:118,125 | Antes de actualizar el registro alternativo | multitenancy_companies y tenant_configurations mantienen fechas de actualización |
| S132:245,270 y S184:245–291 | Después de insertar o actualizar detalle | Recalcula ingresos, deducciones y neto en planilla_cabecera a partir de planilla_detalle por cabecera_id. No se encontró un disparador de borrado equivalente en esa pareja |
| S010:7,29,51,76,99 | Procedimientos del asistente | Resumen y consulta de attendance_alerts, agrupación y marcado de attendance_records, validación de attendance_detail con schedules |
| S019:276–290 y S071:43 | Limpieza de alertas | sp_cleanup_old_resolved_alerts elimina alertas resueltas por antigüedad. Su definición no acredita una ejecución programada |
| S023:172–190,197–215 | Declaraciones incompletas en esa fuente | sp_mark_records_processed tiene el cierre comentado. sp_detect_duplicates deja abierto un JOIN con consulta, asignación y cierre comentados. S010:76 ofrece otra definición de marcado. No se localizó una segunda declaración de sp_detect_duplicates |
| S187:12,61,90–93 | Inicialización del calendario | init_calendar_2025 inserta en business_calendar. El script incluye la llamada y luego DROP PROCEDURE. Puede no existir después de una ejecución exitosa |
| S050:161,201 y S154:161,201 | Funciones de jerarquía | GetFunctionPath y GetCargoPath consultan funciones y cargos respectivamente |

**Dependencias de vistas del instalador.** S009:2020–2110 declara 16 vistas. Las siguientes familias resumen las relaciones directas de sus consultas. El catálogo que sigue incluye también variantes de otras fuentes.

| Líneas de S009 | Dependencias observadas |
|---|---|
| 2020, 2038, 2050, 2062 | Alertas con attendance_alerts, employees y admin según la vista |
| 2026 | Mapeos de attendance_concepts_mapping con concepto, tipos_planilla y situaciones |
| 2032, 2110 | Acumulados anuales y XIII mes sobre acumulados_por_empleado, employees y concepto |
| 2044 | Detalle de almuerzo sobre attendance_detail, employees y schedules |
| 2056, 2074, 2098, 2104 | Duplicados, incompletos, estadísticas y pendientes sobre attendance_records, con employees y attendance_devices cuando corresponde |
| 2068, 2092 | Riesgo laboral y resumen de nómina sobre payroll_attendance_summary, con employees o planilla_cabecera |
| 2080, 2086 | Aprobaciones sobre attendance_calculations con admin o employees |

## Objetos de base

| Tipo | Nombre | Declaraciones |
|---|---|---|
| function | GetCargoPath | S050:201, S154:201 |
| function | GetFunctionPath | S050:161, S154:161 |
| procedure | init_calendar_2025 | S187:12 |
| procedure | sp_cleanup_old_resolved_alerts | S019:276, S071:43 |
| procedure | sp_daily_alerts_summary | S010:7, S019:294, S071:61 |
| procedure | sp_detect_duplicates | S023:197 |
| procedure | sp_get_employee_active_alerts | S010:29, S019:258, S071:25 |
| procedure | sp_get_grouped_records | S010:51, S023:221 |
| procedure | sp_mark_records_processed | S010:76, S023:172 |
| procedure | sp_validate_attendance_completeness | S010:99, S024:111, S025:211 |
| trigger | before_insert_attendance_records | S011:104, S023:250 |
| trigger | before_update_attendance_records | S011:131, S023:278 |
| trigger | tr_companies_updated_at | S131:118, S183:118 |
| trigger | tr_tenant_config_updated_at | S131:125, S183:125 |
| trigger | trg_alert_acknowledged | S011:8, S019:226 |
| trigger | trg_alert_resolved | S011:23, S019:238 |
| trigger | trg_calculate_lunch_duration | S011:74, S024:41, S025:139 |
| trigger | trg_overtime_rejection_reason | S011:53, S031:134, S035:87, S036:72 |
| trigger | trg_overtime_status_auto | S011:38, S031:154, S035:106, S036:91 |
| trigger | update_planilla_totales | S132:245, S184:245 |
| trigger | update_planilla_totales_update | S132:270, S184:270 |
| view | cargos_hierarchy | S050:116, S051:114, S052:123, S154:116, S155:114, S156:123 |
| view | funciones_hierarchy | S050:77, S051:75, S052:95, S154:77, S155:75, S156:95 |
| view | v_actions_by_module | S039:141 |
| view | v_active_alerts | S009:2020, S019:150, S072:27 |
| view | v_active_attendance_mappings | S009:2026, S020:334, S072:157 |
| view | v_acumulados_actuales_empleados | S060:118, S159:118 |
| view | v_acumulados_anuales_empleado | S009:2032, S144:264, S199:264 |
| view | v_alerts_by_type | S009:2038, S019:201, S072:84 |
| view | v_attendance_detail_with_lunch | S009:2044, S024:72, S025:172 |
| view | v_companies_overview | S131:139, S183:139 |
| view | v_consolidados_acumulados_periodo | S060:145, S159:145 |
| view | v_critical_alerts | S009:2050, S019:167, S072:46 |
| view | v_duplicate_records | S009:2056, S023:120 |
| view | v_employee_alert_stats | S009:2062, S019:182, S072:63 |
| view | v_employees_legal_risk | S009:2068, S020:306, S072:128 |
| view | v_incomplete_attendance_records | S009:2074, S023:148 |
| view | v_multitenancy_stats | S131:165, S183:165 |
| view | v_overtime_approval_stats | S009:2080, S031:112, S035:64, S036:49 |
| view | v_overtime_approvals_pending_by_approver | S042:249 |
| view | v_overtime_approvals_stats | S042:272 |
| view | v_overtime_approvals_with_employees | S042:176, S124:70 |
| view | v_overtime_pending_approval | S009:2086, S031:85, S035:40, S036:25 |
| view | v_payroll_attendance_overview | S009:2092, S020:288, S072:109 |
| view | v_records_stats_by_date | S009:2098, S023:133 |
| view | v_role_actions_summary | S039:124 |
| view | v_unprocessed_records | S009:2104, S023:106 |
| view | v_xiii_mes_empleados | S009:2110, S144:282, S199:282 |
| view | view_concepto_full | S005:696 |
| view | view_conceptos_relations | S006:749 |
| view | view_employees_complete | S006:712 |
| view | view_employees_full | S003:37, S005:659, S129:37 |
| view | view_payrolls_summary | S005:727, S006:783 |
| view | view_planilla_cabecera | S132:158, S184:158 |
| view | view_planilla_detalle | S132:180, S184:180 |
| view | vista_acumulados_anuales | S143:86, S198:86 |

Sin CREATE EVENT detectado. Verificar eventos activos o deshabilitados y su programador en B.

## Fuentes PHP

| ID | Archivo |
|---|---|
| P216 | `app/Config/WizardConfig.php` |
| P217 | `app/Controllers/ActivityLogController.php` |
| P218 | `app/Controllers/AcumuladoController.php` |
| P219 | `app/Controllers/Admin.php` |
| P220 | `app/Controllers/Admin/AccumulatedImportController.php` |
| P221 | `app/Controllers/Admin/EmployeeImportController.php` |
| P222 | `app/Controllers/Admin/PersonalScheduleController.php` |
| P223 | `app/Controllers/Admin_login_license.php` |
| P224 | `app/Controllers/AnnualPayrollEstimateController.php` |
| P225 | `app/Controllers/ApiController.php` |
| P226 | `app/Controllers/AsientosContablesPDFGenerator.php` |
| P227 | `app/Controllers/Attendance.php` |
| P228 | `app/Controllers/AttendanceApiConfigController.php` |
| P229 | `app/Controllers/AttendanceController.php` |
| P230 | `app/Controllers/AttendanceDeviceController.php` |
| P231 | `app/Controllers/BackofficeController.php` |
| P232 | `app/Controllers/BaseController.php` |
| P233 | `app/Controllers/BusinessCalendarController.php` |
| P234 | `app/Controllers/Cargo.php` |
| P235 | `app/Controllers/CompanyController.php` |
| P236 | `app/Controllers/ConceptController.php` |
| P237 | `app/Controllers/CreditorController.php` |
| P238 | `app/Controllers/CuentaContable.php` |
| P239 | `app/Controllers/DeductionController.php` |
| P240 | `app/Controllers/Employee.php` |
| P241 | `app/Controllers/EmployeeAdditionalFieldController.php` |
| P242 | `app/Controllers/EmployeeDocumentController.php` |
| P243 | `app/Controllers/EmployeeFileController.php` |
| P244 | `app/Controllers/EmployeeManualConceptController.php` |
| P245 | `app/Controllers/EstimateReportController.php` |
| P246 | `app/Controllers/ExcelReportController.php` |
| P247 | `app/Controllers/FrecuenciaController.php` |
| P248 | `app/Controllers/Funcion.php` |
| P249 | `app/Controllers/Home.php` |
| P250 | `app/Controllers/InnovaExportController.php` |
| P251 | `app/Controllers/LiquidationController.php` |
| P252 | `app/Controllers/LiquidationReportController.php` |
| P253 | `app/Controllers/LoanController.php` |
| P254 | `app/Controllers/OrganizationalController.php` |
| P255 | `app/Controllers/OvertimeApprovalController.php` |
| P256 | `app/Controllers/PDFReportController.php` |
| P257 | `app/Controllers/Partida.php` |
| P258 | `app/Controllers/PartidaPresupuestaria.php` |
| P259 | `app/Controllers/PayrollController.php` |
| P260 | `app/Controllers/PlanillaContableExcelGenerator.php` |
| P261 | `app/Controllers/Position.php` |
| P262 | `app/Controllers/ReportController.php` |
| P263 | `app/Controllers/RoleController.php` |
| P264 | `app/Controllers/Schedule.php` |
| P265 | `app/Controllers/SituacionController.php` |
| P266 | `app/Controllers/Timeclock.php` |
| P267 | `app/Controllers/TipoAcumuladoController.php` |
| P268 | `app/Controllers/TipoPlanillaController.php` |
| P269 | `app/Controllers/UserController.php` |
| P270 | `app/Controllers/VacationController.php` |
| P271 | `app/Controllers/Webhooks/ApiWebhookController.php` |
| P272 | `app/Controllers/WizardController.php` |
| P273 | `app/Core/ActivityLogger.php` |
| P274 | `app/Core/Adapters/DatabaseAdapter.php` |
| P275 | `app/Core/Adapters/MySQLAdapter.php` |
| P276 | `app/Core/Adapters/PostgreSQLAdapter.php` |
| P277 | `app/Core/App.php` |
| P278 | `app/Core/AuthMiddleware.php` |
| P279 | `app/Core/BackofficeAuth.php` |
| P280 | `app/Core/Bootstrap.php` |
| P281 | `app/Core/Config.php` |
| P282 | `app/Core/Controller.php` |
| P283 | `app/Core/Database.php` |
| P284 | `app/Core/Logger.php` |
| P285 | `app/Core/MasterDatabase.php` |
| P286 | `app/Core/Model.php` |
| P287 | `app/Core/PayrollValidationRules.php` |
| P288 | `app/Core/QueryBuilder.php` |
| P289 | `app/Core/ReferenceController.php` |
| P290 | `app/Core/ReferenceModel.php` |
| P291 | `app/Core/RouteHelper.php` |
| P292 | `app/Core/Security.php` |
| P293 | `app/Core/SqlImporter.php` |
| P294 | `app/Core/TenantMigrationSystem.php` |
| P295 | `app/Core/TenantResolver.php` |
| P296 | `app/Core/TenantStorage.php` |
| P297 | `app/Core/UrlHelper.php` |
| P298 | `app/Core/helpers.php` |
| P299 | `app/Helpers/JavaScriptHelper.php` |
| P300 | `app/Helpers/PermissionHelper.php` |
| P301 | `app/Helpers/VersionHelper.php` |
| P302 | `app/Libraries/PlanillaConceptCalculator.php` |
| P303 | `app/Middleware/AuthMiddleware.php` |
| P304 | `app/Middleware/BackofficeAuthMiddleware.php` |
| P305 | `app/Middleware/PermissionMiddleware.php` |
| P306 | `app/Models/Acumulado.php` |
| P307 | `app/Models/Admin.php` |
| P308 | `app/Models/Attendance.php` |
| P309 | `app/Models/AttendanceAbsenceLog.php` |
| P310 | `app/Models/AttendanceApiConfig.php` |
| P311 | `app/Models/AttendanceCalculation.php` |
| P312 | `app/Models/AttendanceDetail.php` |
| P313 | `app/Models/AttendanceDevice.php` |
| P314 | `app/Models/AttendanceHeader.php` |
| P315 | `app/Models/AttendanceRecord.php` |
| P316 | `app/Models/AttendanceSyncLog.php` |
| P317 | `app/Models/BusinessCalendar.php` |
| P318 | `app/Models/Cargo.php` |
| P319 | `app/Models/Company.php` |
| P320 | `app/Models/Concept.php` |
| P321 | `app/Models/Creditor.php` |
| P322 | `app/Models/CuentaContable.php` |
| P323 | `app/Models/Deduction.php` |
| P324 | `app/Models/Employee.php` |
| P325 | `app/Models/EmployeeAdditionalField.php` |
| P326 | `app/Models/EmployeeAdditionalFieldValue.php` |
| P327 | `app/Models/EmployeeDailySchedule.php` |
| P328 | `app/Models/EmployeeFile.php` |
| P329 | `app/Models/EmployeeFileAttachment.php` |
| P330 | `app/Models/EmployeeManualConcept.php` |
| P331 | `app/Models/EmployeePayrollSalary.php` |
| P332 | `app/Models/Frecuencia.php` |
| P333 | `app/Models/Funcion.php` |
| P334 | `app/Models/Loan.php` |
| P335 | `app/Models/LoanInstallment.php` |
| P336 | `app/Models/Organigrama.php` |
| P337 | `app/Models/Organizational.php` |
| P338 | `app/Models/OvertimeApproval.php` |
| P339 | `app/Models/OvertimeApprovalHistory.php` |
| P340 | `app/Models/Partida.php` |
| P341 | `app/Models/PartidaPresupuestaria.php` |
| P342 | `app/Models/Payroll.php` |
| P343 | `app/Models/PayrollAccumulationsProcessor.php` |
| P344 | `app/Models/PayrollConcept.php` |
| P345 | `app/Models/PayrollDetail.php` |
| P346 | `app/Models/Posicion.php` |
| P347 | `app/Models/Position.php` |
| P348 | `app/Models/Report.php` |
| P349 | `app/Models/Role.php` |
| P350 | `app/Models/Schedule.php` |
| P351 | `app/Models/Situacion.php` |
| P352 | `app/Models/TipoAcumulado.php` |
| P353 | `app/Models/TipoPlanilla.php` |
| P354 | `app/Models/User.php` |
| P355 | `app/Models/WizardModel.php` |
| P356 | `app/Services/Attendance/AbsenceDetector.php` |
| P357 | `app/Services/Attendance/AlertsSystem.php` |
| P358 | `app/Services/Attendance/ApiClient.php` |
| P359 | `app/Services/Attendance/AttendanceCalculator.php` |
| P360 | `app/Services/Attendance/AttendanceConceptMapper.php` |
| P361 | `app/Services/Attendance/AttendanceProcessor.php` |
| P362 | `app/Services/Attendance/AttendanceSyncService.php` |
| P363 | `app/Services/Attendance/Calculators/AbsenceDetector.php` |
| P364 | `app/Services/Attendance/Calculators/AttendanceCalculator.php` |
| P365 | `app/Services/Attendance/Calculators/LegalComplianceChecker.php` |
| P366 | `app/Services/Attendance/Calculators/OvertimeCalculator.php` |
| P367 | `app/Services/Attendance/Calculators/OvertimeRateCalculator.php` |
| P368 | `app/Services/Attendance/Calculators/WorkScheduleResolver.php` |
| P369 | `app/Services/Attendance/Calculators/WorkingDayClassifier.php` |
| P370 | `app/Services/Attendance/ExcelExporter.php` |
| P371 | `app/Services/Attendance/OvertimeApprovalService.php` |
| P372 | `app/Services/Attendance/PayrollAttendanceIntegrator.php` |
| P373 | `app/Services/Attendance/PeriodAttendanceSummary.php` |
| P374 | `app/Services/Attendance/RecordsProcessor.php` |
| P375 | `app/Services/Attendance/ReportsGenerator.php` |
| P376 | `app/Services/CalendarSyncService.php` |
| P377 | `app/Services/DocumentGenerators/WorkCertificatePdfGenerator.php` |
| P378 | `app/Services/DocumentGenerators/WorkCertificateWordGenerator.php` |
| P379 | `app/Services/DocumentGenerators/WorkContractPdfGenerator.php` |
| P380 | `app/Services/DocumentGenerators/WorkContractWordGenerator.php` |
| P381 | `app/Services/InnovaExportService.php` |
| P382 | `app/Services/LicenseGenerator.php` |
| P383 | `app/Services/LicenseValidator.php` |
| P384 | `app/Services/OvertimeApprovalService.php` |
| P385 | `app/Services/PlanillaConceptCalculator.php` |
| P386 | `app/Services/PlanillaConceptCalculatorSecure.php` |
| P387 | `app/Services/VacationBalanceService.php` |
| P388 | `app/Services/XIIIMesPeriodoTrimestralCalculator.php` |
| P389 | `app/Views/admin/access.php` |
| P390 | `app/Views/admin/accumulated/import.php` |
| P391 | `app/Views/admin/acumulados/all_employees.php` |
| P392 | `app/Views/admin/acumulados/by-type.php` |
| P393 | `app/Views/admin/acumulados/by_concept.php` |
| P394 | `app/Views/admin/acumulados/by_employee.php` |
| P395 | `app/Views/admin/acumulados/by_payroll.php` |
| P396 | `app/Views/admin/acumulados/by_type.php` |
| P397 | `app/Views/admin/acumulados/by_type_original.php` |
| P398 | `app/Views/admin/acumulados/employee.php` |
| P399 | `app/Views/admin/acumulados/index.php` |
| P400 | `app/Views/admin/additional_fields/create.php` |
| P401 | `app/Views/admin/additional_fields/edit.php` |
| P402 | `app/Views/admin/additional_fields/index.php` |
| P403 | `app/Views/admin/attendance/alerts/dashboard.php` |
| P404 | `app/Views/admin/attendance/api_config.php` |
| P405 | `app/Views/admin/attendance/detail.php` |
| P406 | `app/Views/admin/attendance/devices/form.php` |
| P407 | `app/Views/admin/attendance/devices/index.php` |
| P408 | `app/Views/admin/attendance/index.php` |
| P409 | `app/Views/admin/attendance/list.php` |
| P410 | `app/Views/admin/attendance/pending-absences.php` |
| P411 | `app/Views/admin/attendance/reports.php` |
| P412 | `app/Views/admin/attendance/reports/absences.php` |
| P413 | `app/Views/admin/attendance/reports/combined.php` |
| P414 | `app/Views/admin/attendance/reports/index.php` |
| P415 | `app/Views/admin/attendance/reports/punches.php` |
| P416 | `app/Views/admin/attendance/reports/tardiness.php` |
| P417 | `app/Views/admin/attendance/sync-history/index.php` |
| P418 | `app/Views/admin/attendance/sync.php` |
| P419 | `app/Views/admin/business_calendar/calendar.php` |
| P420 | `app/Views/admin/business_calendar/index.php` |
| P421 | `app/Views/admin/cargos/create.php` |
| P422 | `app/Views/admin/cargos/edit.php` |
| P423 | `app/Views/admin/cargos/index.php` |
| P424 | `app/Views/admin/company/index.php` |
| P425 | `app/Views/admin/concepts/create.php` |
| P426 | `app/Views/admin/concepts/edit.php` |
| P427 | `app/Views/admin/concepts/index.php` |
| P428 | `app/Views/admin/concepts/show.php` |
| P429 | `app/Views/admin/creditors/create.php` |
| P430 | `app/Views/admin/creditors/edit.php` |
| P431 | `app/Views/admin/creditors/index.php` |
| P432 | `app/Views/admin/cuentas_contables/create.php` |
| P433 | `app/Views/admin/cuentas_contables/edit.php` |
| P434 | `app/Views/admin/cuentas_contables/index.php` |
| P435 | `app/Views/admin/dashboard.php` |
| P436 | `app/Views/admin/deductions/create.php` |
| P437 | `app/Views/admin/deductions/edit.php` |
| P438 | `app/Views/admin/deductions/index.php` |
| P439 | `app/Views/admin/employee-documents/index.php` |
| P440 | `app/Views/admin/employee-manual-concepts/create.php` |
| P441 | `app/Views/admin/employee-manual-concepts/edit.php` |
| P442 | `app/Views/admin/employee-manual-concepts/index.php` |
| P443 | `app/Views/admin/employee_files/form.php` |
| P444 | `app/Views/admin/employee_files/show.php` |
| P445 | `app/Views/admin/employees/create.php` |
| P446 | `app/Views/admin/employees/edit.php` |
| P447 | `app/Views/admin/employees/expedientes.php` |
| P448 | `app/Views/admin/employees/import.php` |
| P449 | `app/Views/admin/employees/index.php` |
| P450 | `app/Views/admin/employees/personal_calendar.php` |
| P451 | `app/Views/admin/employees/show.php` |
| P452 | `app/Views/admin/employees/terminated.php` |
| P453 | `app/Views/admin/frecuencias/create.php` |
| P454 | `app/Views/admin/frecuencias/edit.php` |
| P455 | `app/Views/admin/frecuencias/index.php` |
| P456 | `app/Views/admin/funciones/create.php` |
| P457 | `app/Views/admin/funciones/edit.php` |
| P458 | `app/Views/admin/funciones/index.php` |
| P459 | `app/Views/admin/innova_export/index.php` |
| P460 | `app/Views/admin/liquidation/calculate.php` |
| P461 | `app/Views/admin/liquidation/cancel.php` |
| P462 | `app/Views/admin/liquidation/cancelled.php` |
| P463 | `app/Views/admin/liquidation/create.php` |
| P464 | `app/Views/admin/liquidation/index.php` |
| P465 | `app/Views/admin/liquidation/payroll_detail.php` |
| P466 | `app/Views/admin/liquidation/payrolls.php` |
| P467 | `app/Views/admin/liquidation/preview.php` |
| P468 | `app/Views/admin/loans/create.php` |
| P469 | `app/Views/admin/loans/edit.php` |
| P470 | `app/Views/admin/loans/index.php` |
| P471 | `app/Views/admin/loans/show.php` |
| P472 | `app/Views/admin/login.php` |
| P473 | `app/Views/admin/organizational/create.php` |
| P474 | `app/Views/admin/organizational/edit.php` |
| P475 | `app/Views/admin/organizational/index.php` |
| P476 | `app/Views/admin/overtime_approvals/index.php` |
| P477 | `app/Views/admin/partidas/create.php` |
| P478 | `app/Views/admin/partidas/edit.php` |
| P479 | `app/Views/admin/partidas/index.php` |
| P480 | `app/Views/admin/partidas_presupuestarias/create.php` |
| P481 | `app/Views/admin/partidas_presupuestarias/edit.php` |
| P482 | `app/Views/admin/partidas_presupuestarias/index.php` |
| P483 | `app/Views/admin/payroll/create.php` |
| P484 | `app/Views/admin/payroll/edit-details.php` |
| P485 | `app/Views/admin/payroll/edit.php` |
| P486 | `app/Views/admin/payroll/index.php` |
| P487 | `app/Views/admin/payroll/show.php` |
| P488 | `app/Views/admin/payroll/show_detail.php` |
| P489 | `app/Views/admin/positions/create.php` |
| P490 | `app/Views/admin/positions/edit.php` |
| P491 | `app/Views/admin/positions/index.php` |
| P492 | `app/Views/admin/reports/estimado_liquidaciones.php` |
| P493 | `app/Views/admin/reports/estimado_planillas.php` |
| P494 | `app/Views/admin/reports/exports.php` |
| P495 | `app/Views/admin/reports/payroll_selector.php` |
| P496 | `app/Views/admin/roles/create.php` |
| P497 | `app/Views/admin/roles/edit.php` |
| P498 | `app/Views/admin/roles/index.php` |
| P499 | `app/Views/admin/roles/show.php` |
| P500 | `app/Views/admin/schedules/create.php` |
| P501 | `app/Views/admin/schedules/edit.php` |
| P502 | `app/Views/admin/schedules/index.php` |
| P503 | `app/Views/admin/situaciones/create.php` |
| P504 | `app/Views/admin/situaciones/edit.php` |
| P505 | `app/Views/admin/situaciones/index.php` |
| P506 | `app/Views/admin/templates/reference_create.php` |
| P507 | `app/Views/admin/templates/reference_edit.php` |
| P508 | `app/Views/admin/templates/reference_index.php` |
| P509 | `app/Views/admin/templates/schedule_index.php` |
| P510 | `app/Views/admin/tipos-acumulados/create.php` |
| P511 | `app/Views/admin/tipos-acumulados/edit.php` |
| P512 | `app/Views/admin/tipos-acumulados/index.php` |
| P513 | `app/Views/admin/tipos-acumulados/show.php` |
| P514 | `app/Views/admin/tipos-planilla/create.php` |
| P515 | `app/Views/admin/tipos-planilla/edit.php` |
| P516 | `app/Views/admin/tipos-planilla/index.php` |
| P517 | `app/Views/admin/users/create.php` |
| P518 | `app/Views/admin/users/edit.php` |
| P519 | `app/Views/admin/users/index.php` |
| P520 | `app/Views/admin/users/show.php` |
| P521 | `app/Views/admin/vacation/balance.php` |
| P522 | `app/Views/admin/vacation/calendar.php` |
| P523 | `app/Views/admin/vacation/create.php` |
| P524 | `app/Views/admin/vacation/index.php` |
| P525 | `app/Views/admin/vacation/reports.php` |
| P526 | `app/Views/admin/vacation/show.php` |
| P527 | `app/Views/backoffice/dashboard.php` |
| P528 | `app/Views/backoffice/login.php` |
| P529 | `app/Views/components/navbar.php` |
| P530 | `app/Views/components/sidebar.php` |
| P531 | `app/Views/components/sidebar_anterior.php` |
| P532 | `app/Views/errors/404.php` |
| P533 | `app/Views/home/index.php` |
| P534 | `app/Views/layouts/admin.php` |
| P535 | `app/Views/layouts/main.php` |
| P536 | `app/Views/reports/index.php` |
| P537 | `app/Views/timeclock/index.php` |
| P538 | `app/Views/wizard/crear_empresa.php` |
| P539 | `app/Views/wizard/setup.php` |
| P540 | `app/Views/wizard/vuetify_setup.php` |
| P541 | `apply_migration_consolidation.php` |
| P542 | `bin/migrate-tenants.php` |
| P543 | `bin/test-migration-system.php` |
| P544 | `database/install.php` |
| P545 | `database/migrations/convert_to_idempotent.php` |
| P546 | `database/migrations/fix_select_statements.php` |
| P547 | `database/migrations/migrate_all_tenants.php` |
| P548 | `database/migrations/migrate_main_database.php` |
| P549 | `database/migrations/migration_runner.php` |
| P550 | `database/migrations/tenant/run_single_migration.php` |
| P551 | `database/scripts/fill_business_calendar_2025.php` |
| P552 | `database/scripts/migrate_attendance_to_new_structure.php` |
| P553 | `database/scripts/migrate_employee_salaries.php` |
| P554 | `database/scripts/migrate_justifications_to_tenant.php` |
| P555 | `database/scripts/reprocess_raw_attendance.php` |
| P556 | `database/scripts/run_overtime_migration.php` |
| P557 | `database/scripts/sync_attendance_now.php` |
| P558 | `database/scripts/test_initialize_year_2026.php` |
| P559 | `database/scripts/test_overtime_models.php` |
| P560 | `database/scripts/verify_patronal_enum.php` |
| P561 | `databases/create_simple_acumulados_table.php` |
| P562 | `databases/create_tipos_acumulados_table.php` |
| P563 | `deploy_xiii_mes_trimestral.php` |
| P564 | `run_migration_additional_fields.php` |
| P565 | `scripts/cron/end_of_day_processing.php` |
| P566 | `scripts/cron/manual_sync_range.php` |
| P567 | `scripts/cron/process_attendance_pipeline.php` |
| P568 | `scripts/cron/process_attendance_records.php` |
| P569 | `scripts/cron/sync_attendance.php` |
| P570 | `scripts/cron/test_cron_setup.php` |

## Cambios de columnas y restricciones

Resumen de verbos ALTER y su primer identificador. Para CHANGE se muestra el origen y en el diccionario figura el destino si se reconoció su tipo. Revisar cada condición antes de ordenar las variantes.

| Objeto | Operación | Elemento | Fuente |
|---|---|---|---|
| planilla_cabecera | MODIFY | estado | S001:11 |
| planilla_cabecera | ADD | fecha_reapertura | S001:19, S144:150, S199:150 |
| planilla_cabecera | ADD | usuario_reapertura | S001:19, S144:162, S199:162 |
| planilla_cabecera | ADD | motivo_reapertura | S001:19, S144:174, S199:174 |
| employees | ADD | situacion_id | S003:10, S129:10 |
| employees | ADD | tipo_planilla_id | S003:10, S129:10 |
| employees | ADD | KEY | S003:15, S129:15 |
| employees | ADD | CONSTRAINT | S003:20, S049:11, S083:23, S106:95, S107:57, S109:105, S128:106, S129:20, S162:11 |
| acumulados_por_planilla | ADD | frecuencia_id | S013:10 |
| acumulados_por_planilla | ADD | INDEX | S013:14 |
| acumulados_por_planilla | MODIFY | frecuencia_id | S013:35 |
| acumulados_por_planilla | DROP | frecuencia | S013:39 |
| acumulados_por_planilla | ADD | CONSTRAINT | S013:43 |
| acumulados_por_empleado | MODIFY | tipo_concepto | S014:25 |
| attendance_calculations | ADD | CONSTRAINT | S021:20, S022:33, S031:39, S070:100 |
| attendance_calculations | ADD | UNIQUE | S021:25, S022:38, S070:120 |
| attendance_calculations | DROP | FOREIGN | S022:8, S070:32 |
| attendance_calculations | DROP | INDEX | S022:12, S070:52 |
| attendance_calculations | CHANGE | attendance_id | S022:29, S070:80 |
| attendance_detail | ADD | lunch_out | S024:10, S025:108 |
| attendance_detail | ADD | lunch_in | S024:10, S025:108 |
| attendance_detail | ADD | scheduled_lunch_out | S024:10, S025:108 |
| attendance_detail | ADD | scheduled_lunch_in | S024:10, S025:108 |
| attendance_detail | ADD | lunch_duration_minutes | S024:10, S025:108 |
| attendance_detail | ADD | lunch_exceeded_minutes | S024:10, S025:108 |
| attendance_detail | DROP | lunch_out | S025:15 |
| attendance_detail | DROP | lunch_in | S025:27 |
| attendance_detail | DROP | scheduled_lunch_out | S025:39 |
| attendance_detail | DROP | scheduled_lunch_in | S025:51 |
| attendance_detail | DROP | lunch_duration_minutes | S025:63 |
| attendance_detail | DROP | lunch_exceeded_minutes | S025:75 |
| attendance_detail | DROP | INDEX | S025:88, S025:100 |
| schedules | ADD | salida_almuerzo | S026:10 |
| schedules | ADD | entrada_almuerzo | S026:10 |
| employees | ADD | marca_asistencia | S027:10 |
| business_calendar | ADD | is_paid_holiday | S029:9 |
| attendance_calculations | ADD | overtime_status | S031:12 |
| attendance_calculations | ADD | overtime_approved_by | S031:12 |
| attendance_calculations | ADD | overtime_approved_at | S031:12 |
| attendance_calculations | ADD | overtime_rejection_reason | S031:12 |
| attendance_calculations | ADD | overtime_notes | S031:12 |
| employees | ADD | permite_horas_extras | S032:12 |
| vacation_requests | ADD | payroll_id | S033:6 |
| vacation_requests | ADD | INDEX | S033:6 |
| vacation_requests | ADD | CONSTRAINT | S033:6 |
| vacation_requests | MODIFY | payroll_id | S033:16 |
| schedules | ADD | time_in_tolerance_before | S034:12 |
| schedules | ADD | time_in_tolerance_after | S034:12 |
| schedules | ADD | time_out_tolerance_before | S034:12 |
| schedules | ADD | time_out_tolerance_after | S034:12 |
| schedules | ADD | lunch_out_tolerance_before | S034:12 |
| schedules | ADD | lunch_out_tolerance_after | S034:12 |
| schedules | ADD | lunch_in_tolerance_before | S034:12 |
| schedules | ADD | lunch_in_tolerance_after | S034:12 |
| employees | DROP | INDEX | S037:4 |
| employees | DROP | migration_test_column | S037:6, P543:252 |
| employees | ADD | migration_test_column | S038:4 |
| employees | ADD | INDEX | S038:6, S083:20, S089:163, S089:181, S089:199 |
| menu_items | ADD | icon | S040:14 |
| menu_items | ADD | description | S040:23 |
| menu_items | ADD | status | S040:32 |
| menu_items | ADD | display_order | S040:41 |
| menu_items | ADD | created_at | S040:50 |
| menu_items | ADD | updated_at | S040:59 |
| menu_items | ADD | INDEX | S040:276, S040:288 |
| companies | ADD | mail_host | S041:12, S110:17 |
| companies | ADD | mail_port | S041:25, S110:35 |
| companies | ADD | mail_username | S041:38, S110:53 |
| companies | ADD | mail_password | S041:51, S110:71 |
| companies | ADD | mail_encryption | S041:64, S110:89 |
| companies | ADD | mail_from_address | S041:77, S110:107 |
| companies | ADD | mail_from_name | S041:90, S110:125 |
| employees | ADD | tipo_contrato | S044:7, S169:8 |
| employees | ADD | fecha_inicio_contrato | S044:7, S169:8 |
| employees | ADD | fecha_vencimiento_contrato | S044:7, S169:8 |
| employees | ADD | numero_contrato | S044:7, S169:8 |
| employees | ADD | forma_pago | S044:14, S169:15 |
| employees | ADD | banco | S044:14, S169:15 |
| employees | ADD | numero_cuenta | S044:14, S169:15 |
| employees | ADD | tipo_cuenta | S044:14, S169:15 |
| employees | MODIFY | tipo_contrato | S044:21, S169:22 |
| employees | MODIFY | fecha_inicio_contrato | S044:21, S169:22 |
| employees | MODIFY | fecha_vencimiento_contrato | S044:21, S169:22 |
| employees | MODIFY | numero_contrato | S044:21, S169:22 |
| employees | MODIFY | forma_pago | S044:21, S169:22 |
| employees | MODIFY | banco | S044:21, S169:22 |
| employees | MODIFY | numero_cuenta | S044:21, S169:22 |
| employees | MODIFY | tipo_cuenta | S044:21, S169:22 |
| employees | ADD | gastos_representacion | S045:5, S167:5 |
| employee_terminations | MODIFY | status | S046:12, S173:13 |
| employee_terminations | ADD | cancelled_at | S046:18, S173:19 |
| employee_terminations | ADD | cancelled_by | S046:18, S173:19 |
| employee_terminations | ADD | cancel_reason | S046:18, S173:19 |
| employee_terminations | ADD | previous_status | S046:18, S173:19 |
| employee_terminations | ADD | CONSTRAINT | S046:25, S059:9, S173:26, S174:10 |
| companies | ADD | logo_empresa | S047:6, S163:6 |
| companies | ADD | logo_izquierdo_reportes | S047:6, S163:6 |
| companies | ADD | logo_derecho_reportes | S047:6, S163:6 |
| employees | ADD | organigrama_id | S049:6, S107:18, S162:6 |
| funciones | ADD | parent_id | S050:8, S051:8, S052:8, S053:8, S154:8, S155:8, S156:8, S157:8 |
| funciones | ADD | nivel_jerarquico | S050:8, S051:8, S052:8, S053:8, S154:8, S155:8, S156:8, S157:8 |
| funciones | ADD | orden_organizacional | S050:8, S051:8, S052:8, S053:8, S154:8, S155:8, S156:8, S157:8 |
| funciones | ADD | nombre | S050:8, S154:8 |
| funciones | ADD | INDEX | S050:8, S051:8, S052:14, S053:14, S154:8, S155:8, S156:14, S157:14 |
| funciones | ADD | CONSTRAINT | S050:8, S051:8, S052:19, S053:19, S105:105, S154:8, S155:8, S156:19, S157:19 |
| cargos | ADD | parent_id | S050:18, S051:17, S052:26, S053:23, S154:18, S155:17, S156:26, S157:23 |
| cargos | ADD | nivel_jerarquico | S050:18, S051:17, S052:26, S053:23, S154:18, S155:17, S156:26, S157:23 |
| cargos | ADD | orden_organizacional | S050:18, S051:17, S052:26, S053:23, S154:18, S155:17, S156:26, S157:23 |
| cargos | ADD | nombre | S050:18, S154:18 |
| cargos | ADD | INDEX | S050:18, S051:17, S052:32, S053:29, S154:18, S155:17, S156:32, S157:29 |
| cargos | ADD | CONSTRAINT | S050:18, S051:17, S052:37, S053:34, S105:52, S106:157, S128:176, S154:18, S155:17, S156:37, S157:34 |
| companies | ADD | jefe_recursos_humanos | S054:8, S158:8 |
| companies | ADD | cargo_jefe_rrhh | S054:8, S158:8 |
| companies | ADD | elaborado_por | S054:8, S158:8 |
| companies | ADD | cargo_elaborador | S054:8, S158:8 |
| planilla_detalle | ADD | referencia_valor | S055:7, S161:7 |
| acumulados_por_empleado | ADD | tipo_acumulado | S056:6, S165:6 |
| acumulados_por_empleado | ADD | frecuencia_id | S057:6, S166:6 |
| acumulados_por_empleado | MODIFY | frecuencia_id | S057:24, S166:24 |
| acumulados_por_empleado | ADD | CONSTRAINT | S057:28, S067:16, S166:28 |
| acumulados_por_empleado | DROP | frecuencia | S057:38, S166:38 |
| acumulados_por_empleado | CHANGE | frecuencia_id | S057:42, S166:42 |
| planilla_detalle | ADD | organigrama_id | S058:6, S164:6 |
| planilla_detalle | ADD | CONSTRAINT | S058:11, S164:11 |
| concepto | MODIFY | categoria_reporte | S062:60, S168:60 |
| acumulados_por_empleado | DROP | frecuencia_id | S064:47 |
| planilla_cabecera | CHANGE | estado | S068:9, S160:9 |
| attendance_alerts | MODIFY | metadata | S070:136 |
| liquidation_calculations | ADD | concept_id | S073:12, S175:13 |
| liquidation_calculations | ADD | CONSTRAINT | S073:16, S175:17 |
| employee_terminations | ADD | needs_recalculation | S073:41, S175:42 |
| tenants | ADD | INDEX | S074:24 |
| tenants | ADD | company_name | S075:18 |
| tenants | ADD | ruc | S075:35 |
| tenants | ADD | admin_email | S075:52 |
| tenants | ADD | UNIQUE | S075:69 |
| tenants | ADD | license_sync_pending | S077:24 |
| tenants | ADD | license_sync_error | S077:41 |
| tenants | ADD | license_last_sync_attempt | S077:58 |
| tenants | DROP | INDEX | S078:21 |
| tenants | MODIFY | slug | S078:49 |
| migrations_history | ADD | batch | S079:22 |
| migrations_history | ADD | execution_time_ms | S079:39 |
| migrations_history | ADD | status | S079:56 |
| migrations_history | ADD | error_message | S079:73 |
| migrations_history | ADD | executed_by | S079:90 |
| migrations_history | ADD | migration_type | S079:107 |
| employees | DROP | estado_laboral | S080:18, S170:19 |
| conceptos_acumulados | DROP | incluir_en_acumulado | S081:34 |
| organigrama | ADD | cargo_id | S082:7 |
| organigrama | ADD | funcion_id | S082:7 |
| organigrama | ADD | INDEX | S082:12 |
| organigrama | ADD | CONSTRAINT | S082:17, S139:44, S146:68, S148:107, S150:137, S194:44, S201:68, S203:107, S205:137 |
| organigrama | MODIFY | cargo_id | S082:26 |
| organigrama | MODIFY | funcion_id | S082:26 |
| employees | ADD | partida_presupuestaria_id | S083:11 |
| posiciones | ADD | partida_presupuestaria_id | S083:34 |
| posiciones | ADD | INDEX | S083:43 |
| posiciones | ADD | CONSTRAINT | S083:46 |
| cuentas_contables | MODIFY | codigo | S085:15 |
| cuentas_contables | MODIFY | nombre | S085:15 |
| cuentas_contables | MODIFY | descripcion | S085:15 |
| cuentas_contables | MODIFY | activo | S085:15 |
| employees | ADD | tarifa_hora | S086:9 |
| employee_payroll_salaries | ADD | tarifa_hora | S086:14 |
| employees | DROP | FOREIGN | S089:58, S089:78, S106:34, S109:85, S128:41, S181:32 |
| employees | DROP | id_cargo | S089:99 |
| employees | DROP | id_funcion | S089:117 |
| employees | DROP | organigrama_path | S089:135 |
| organigrama | DROP | FOREIGN | S090:63, S090:85, S104:38, S104:56, S146:57, S201:57 |
| organigrama | CHANGE | nivel | S090:138, S104:19 |
| planilla_detalle | CHANGE | organigrama_id | S091:6 |
| planilla_detalle | DROP | INDEX | S091:23 |
| planilla_detalle | ADD | INDEX | S091:32 |
| planilla_detalle | MODIFY | departamento_id | S091:36 |
| employees | MODIFY | tarifa_hora | S092:6 |
| employee_payroll_salaries | MODIFY | tarifa_hora | S092:11 |
| acumulados_por_empleado | ADD | tipo_planilla_id | S094:11 |
| loans | ADD | creditor_id | S096:2 |
| loans | ADD | CONSTRAINT | S096:5 |
| loans | ADD | status | S097:2, S099:6, S115:18 |
| loan_installments | MODIFY | status | S097:5, S099:11, S115:44, S115:65 |
| loan_installments | ADD | planilla_id | S099:24, S115:138 |
| loan_installments | ADD | paid_date | S099:24, S115:158 |
| loan_installments | ADD | CONSTRAINT | S099:31, S115:179 |
| planilla_detalle | CHANGE | referencia_valor | S101:11 |
| concepto | ADD | creditor_id | S102:6 |
| concepto | ADD | KEY | S102:6 |
| concepto | ADD | CONSTRAINT | S102:11 |
| organigrama | DROP | cargo_id | S104:74 |
| organigrama | DROP | funcion_id | S104:91 |
| cargos | ADD | departamento_id | S105:17 |
| funciones | ADD | cargo_id | S105:70 |
| employees | CHANGE | organigrama_id | S106:60, S109:27, S128:69 |
| cargos | DROP | FOREIGN | S106:130, S128:147 |
| cargos | CHANGE | organigrama_id | S106:139, S128:157 |
| employee_files | ADD | document_year | S111:16 |
| employee_files | ADD | document_sequence | S111:33 |
| employee_manual_concepts | ADD | hora | S114:9 |
| employees | ADD | tiene_bono_asistencia | S117:9 |
| loans | MODIFY | status | S118:5 |
| admin | ADD | is_system_admin | S120:20 |
| attendance_records | MODIFY | id | S122:12 |
| schedules | ADD | lunch_flexible | S127:24 |
| schedules | ADD | lunch_flexible_minutes | S127:43 |
| position | ADD | sueldo | S132:10, S184:10 |
| companies | ADD | firma_director_planilla | S136:16, S145:39, S147:38, S149:15, S150:66, S191:16, S200:39, S202:38, S204:15, S205:66 |
| companies | ADD | cargo_director_planilla | S136:21, S145:48, S147:56, S149:15, S191:21, S200:48, S202:56, S204:15 |
| companies | ADD | firma_contador_planilla | S136:26, S145:57, S147:74, S149:15, S191:26, S200:57, S202:74, S204:15 |
| companies | ADD | cargo_contador_planilla | S136:31, S145:66, S147:92, S149:15, S191:31, S200:66, S202:92, S204:15 |
| tipos_acumulados | ADD | fecha_inicio_periodo | S140:43, S195:43 |
| tipos_acumulados | ADD | fecha_fin_periodo | S140:56, S195:56 |
| tipos_acumulados | ADD | periodicidad | S140:69, S195:69 |
| tipos_acumulados | ADD | reinicia_automaticamente | S140:82, S195:82 |
| planilla_cabecera | ADD | fecha_cierre | S141:8, S144:186, S196:8, S199:186 |
| planilla_cabecera | ADD | usuario_cierre | S141:8, S144:198, S196:8, S199:198 |
| planilla_cabecera | ADD | acumulados_generados | S141:8, S144:210, S196:8, S199:210 |
| employees | ADD | clave_seguro_social | S142:8, S197:8 |
| employees | MODIFY | clave_seguro_social | S142:16, S197:16 |
| employees | ADD | fecha_terminacion | S179:12 |
| employees | ADD | motivo_terminacion | S179:12 |
| vacation_requests | ADD | dias_vacaciones_anuales | S180:12 |
| vacation_requests | ADD | dias_solicitados_pagar | S180:16 |
| vacation_requests | ADD | dias_solicitados_disfrute | S180:20 |
| vacation_requests | ADD | ano_vacaciones | S180:24 |
| vacation_requests | ADD | periodo_vacaciones | S180:28 |
| vacation_requests | ADD | dias_calculados_fechas | S180:32 |
| employees | MODIFY | tipo_planilla_id | S181:43 |
| employees | ADD | overtime_eligible | P542:212 |
| employees | DROP | overtime_eligible | P542:217 |
