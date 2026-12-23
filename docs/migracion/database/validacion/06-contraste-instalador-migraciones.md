# Contraste con instalador e historial de cambios

[Índice B](README.md) · [Inventario A](../README.md) · [Fuentes S y P](../06-migraciones.md)

## Punto de partida reproducible

S009, en database/install/planilla_base.sql, aporta 63 tablas, 831 columnas, 62 PK, 27 UNIQUE adicionales, 212 índices ordinarios, 79 FK y 16 vistas en CREATE. Se contrastaron las definiciones originales antes de actualizaciones con los ALTER integrados en las extracciones. No se ejecutaron semillas ni migraciones.

| Medida frente a S009 | E001 | E002 |
| --- | --- | --- |
| Tablas comunes | 60 | 62 |
| Columnas comunes | 748 | 820 |
| Columnas de S009 sin correspondencia | 83 | 11 |
| Columnas adicionales, incluidas las de nuevas tablas | 192 | 175 |
| Firmas de índice perdidas / añadidas en tablas compartidas | 7 / 16 | 4 / 12 |
| FK perdidas / añadidas en tablas compartidas, acciones normalizadas | 7 / 7 | 4 / 7 |

### E001 frente al instalador

| Objeto | Solo en S009 | Solo en extracción |
| --- | --- | --- |
| Tablas sin coincidencia | partidas · payroll_attendance_details · payroll_attendance_summary | cuentas_contables · auxiliar de tipos de planilla · employee_additional_fields · employee_additional_field_values · employee_daily_schedules · employee_files · employee_file_attachments · employee_file_subtypes · employee_file_types · employee_manual_concepts · loans · loan_installments · migrations_history · overtime_approvals · overtime_approval_history · partidas_presupuestarias · system_logs · vacation_balances · vacation_general_totals |
| Campos de tablas comunes | employees.id_cargo · employees.id_funcion · employees.organigrama_path · organigrama.nivel · planilla_detalle.organigrama_id · planilla_detalle.referencia_valor | admin.is_system_admin · cargos.departamento_id · companies.mail_host · companies.mail_port · companies.mail_username · companies.mail_password · companies.mail_encryption · companies.mail_from_address · companies.mail_from_name · concepto.creditor_id · employees.tiene_bono_asistencia · employees.tarifa_hora · employees.partida_presupuestaria_id · employees.departamento_id · employee_payroll_salaries.tarifa_hora · funciones.cargo_id · organigrama.nivel_jerarquico · planilla_detalle.departamento_id · planilla_detalle.unidad |
| Vistas por nombre | v_active_alerts · v_alerts_by_type · v_employee_alert_stats · v_employees_legal_risk · v_payroll_attendance_overview | v_overtime_approvals_with_employees |
| Índices en comunes | employees(id_cargo) · employees(id_funcion) · employees(organigrama_id) · organigrama(nivel) · planilla_detalle(referencia_valor) · planilla_detalle(organigrama_id) · schedules(salida_almuerzo,entrada_almuerzo) | admin(is_system_admin) · business_calendar(is_paid_holiday,day_type) · cargos(departamento_id) · concepto(creditor_id) · employees(departamento_id) · employees(cargo_id) · employees(funcion_id) · employees(tarifa_hora) · employees(partida_presupuestaria_id) · employees(tiene_bono_asistencia) · employee_payroll_salaries(tarifa_hora) · funciones(cargo_id) · organigrama(nivel_jerarquico) · planilla_detalle(unidad) · planilla_detalle(departamento_id) · planilla_detalle(departamento_id) |
| FK en comunes | attendance_calculations.overtime_approved_by → admin.id · employees.id_partida → partidas.id · employees.id_cargo → cargos.id · employees.id_funcion → funciones.id · employees.organigrama_id → organigrama.id · employees.partida_id → partidas.id · planilla_detalle.organigrama_id → organigrama.id | cargos.departamento_id → organigrama.id · concepto.creditor_id → creditors.id · employees.id_partida → cuentas_contables.id · employees.departamento_id → organigrama.id · employees.partida_id → cuentas_contables.id · funciones.cargo_id → cargos.id · planilla_detalle.departamento_id → organigrama.id |

### E002 frente al instalador

| Objeto | Solo en S009 | Solo en extracción |
| --- | --- | --- |
| Tablas sin coincidencia | partidas | cuentas_contables · employee_additional_fields · employee_additional_field_values · employee_daily_schedules · employee_files · employee_file_attachments · employee_file_subtypes · employee_file_types · employee_manual_concepts · loans · loan_installments · migrations_history · overtime_approvals · overtime_approval_history · partidas_presupuestarias · system_logs |
| Campos de tablas comunes | organigrama.nivel · planilla_detalle.organigrama_id · planilla_detalle.referencia_valor | admin.is_system_admin · cargos.departamento_id · companies.mail_host · companies.mail_port · companies.mail_username · companies.mail_password · companies.mail_encryption · companies.mail_from_address · companies.mail_from_name · concepto.creditor_id · employees.tiene_bono_asistencia · employees.tarifa_hora · employees.partida_presupuestaria_id · employees.departamento_id · employee_payroll_salaries.tarifa_hora · funciones.cargo_id · organigrama.nivel_jerarquico · planilla_detalle.departamento_id · planilla_detalle.unidad · schedules.lunch_flexible · schedules.lunch_flexible_minutes |
| Vistas por nombre | — | v_overtime_approvals_with_employees |
| Índices en comunes | employees(organigrama_id) · organigrama(nivel) · planilla_detalle(referencia_valor) · planilla_detalle(organigrama_id) | admin(is_system_admin) · cargos(departamento_id) · concepto(creditor_id) · employees(partida_presupuestaria_id) · employees(tarifa_hora) · employees(departamento_id) · employees(tiene_bono_asistencia) · employee_payroll_salaries(tarifa_hora) · funciones(cargo_id) · organigrama(nivel_jerarquico) · planilla_detalle(unidad) · planilla_detalle(departamento_id) |
| FK en comunes | employees.id_partida → partidas.id · employees.organigrama_id → organigrama.id · employees.partida_id → partidas.id · planilla_detalle.organigrama_id → organigrama.id | cargos.departamento_id → organigrama.id · concepto.creditor_id → creditors.id · employees.id_partida → cuentas_contables.id · employees.departamento_id → organigrama.id · employees.partida_id → cuentas_contables.id · funciones.cargo_id → cargos.id · planilla_detalle.departamento_id → organigrama.id |

Al comparar DEFAULT numéricos se ignoran comillas equivalentes. En cinco campos JSON comunes aparece NULL explícito en vez de omisión, y en E002 también en dos campos de integración. La diferencia de valor relevante es marca_asistencia en E001 frente al 1 de S009. E001 también difiere de S009 en signo de overtime_approved_by y nueve intercalaciones de employees sin especificar. Sin otras diferencias de tipo o nulabilidad entre columnas emparejadas. Los nombres diferentes se mantienen separados aunque haya evidencia de renombre.

## Rutas de alta y actualización

P355 WizardModel:190–264 usa S009, S010, S011 y S012. Los cinco procedimientos de S010 aparecen por nombre en E002. E001 carece de los dos de alertas y aporta sp_detect_duplicates, relacionado con S023:197, cuyo texto en A quedó incompleto. Los siete triggers de S011 aparecen en ambas. S042:176 y S124:70 explican una vía para la vista adicional de aprobaciones. No se afirma igualdad de cuerpos con el instalador ni carga correcta de S012.

P355:336–508 considera 46 candidatos por nombre, puede incluir reversiones S121/S126, excluye HOTFIX y continúa tras ciertos fallos. P294:72–149,226–304 considera 45, excluye reversiones y usa schema_migrations, ausente aquí. La CLI puede crear el registro aun en su rama de simulación. No se invocó. Ver [catálogo y orden de A](../06-migraciones.md).

| Fuentes | Firma encontrada o brecha | Clasificación y decisión preliminar |
|---|---|---|
| S074–S079 | MASTER coincide en registro, índice ordinario de slug e historial ampliado. | CORE alto. Validar correspondencia de selectores y versiones por lote. |
| S083–S085 | Ambas presentan cuentas_contables en lugar de partidas, además de partidas_presupuestarias. | SCHEMA_DRIFT alto. Confirmar distinción presupuestaria y contable y correspondencia por clave. |
| S089:99,117,135, S090–S091, S104–S107, S109, S128 | E001 concuerda con retirar tres campos antiguos. E002 conserva esos tres. Ambas tienen departamento_id y cambios de nivel jerárquico. | LEGACY alto. Reconstruir orden de limpieza y renombres. No asumir que S089 falló. |
| S086, S092, S100–S102 | Tarifa horaria de empleado con cuatro decimales, unidad textual en detalle y acreedor en concepto. La copia conserva nomenclatura previa. | SCHEMA_DRIFT crítico. Validar conversión de la posición 19 con P342:137. |
| S093, S096–S099, S115, S118 | Préstamos y cuotas, estado pagado en préstamo y FK de cuota a cabecera con SET NULL. No aparece estado generada en cuota. | PAYROLL_POLICY crítica. Contrastar selecciones de cálculo y cierre. |
| S094:2–16 | Falta tipo_planilla_id en acumulados_por_empleado en ambas. El inicio de asignación está visible y la consulta y cierre aparecen comentados antes de la preparación dinámica. | UNKNOWN alto. Posible cambio no materializado. Solicitar resultado y versión efectiva sin reejecutar. |
| S116 | Ambas declaran id autoincremental en planilla_cabecera. | CORE alto. Confirmar la generación de identificadores sin deducir el contador actual. |
| S095, S103, S108, S110–S114, S117, S119–S120 | Turno diario, expedientes, configuración de correo, conceptos manuales, bono, campos adicionales y marca de administración presentes en ambas. | CORE alto. Validar permisos y reglas, sin inferir activación por existencia. |
| S019–S020, S023, S124 | E002 tiene integración de asistencia completa por nombres de S009. E001 conserva procedimiento de duplicados. Ambas exponen aprobaciones. | INTEGRATION crítica. Identificar qué consumidor utiliza cada instalación. |
| S126–S127 | Solo E002 tiene las dos columnas de almuerzo flexible previstas por S127:24,43. | ATTENDANCE_POLICY alta. Compatible con distintas rutas, reversión o edición manual. Verificar historial. |
| S063:104, S171:104 y S180:60 | Los saldos alternativos y totales generales de vacaciones solo aparecen en E001. | UNKNOWN crítico. Contrastar saldo anual, saldo anterior y uso efectivo del evaluador. |

## Consultas del inventario A

Se cruzaron los 92 nombres de las 274 filas de operaciones de [07-consultas-sql](../07-consultas-sql.md#usos-sql-embebidos-en-php) con tablas y objetos por etiqueta. MASTER cubre 2 nombres, E001 cubre 71 y E002 cubre 72. Hay solapamiento por migrations_history. Una coincidencia no verifica columnas, permisos ni ejecución. La matriz aísla los 18 nombres sin coincidencia en las tres y los 3 de cobertura operativa desigual. El guion expresa ausencia en el archivo.

| Nombre literal | MASTER | E001 | E002 | Operaciones de A | Ejemplo |
| --- | --- | --- | --- | --- | --- |
| action_definitions | — | — | — | FROM, JOIN | P305:572 |
| concept_changes | — | — | — | FROM, INSERT INTO | P320:775 |
| concept_types | — | — | — | INSERT IGNORE INTO | P544:161 |
| concepto_acumulado | — | — | — | FROM | P262:3493 |
| concepto_acumulados | — | — | — | INSERT IGNORE INTO | P253:660 |
| conceptos | — | — | — | FROM, JOIN | P322:41 |
| concepts | — | — | — | INSERT IGNORE INTO, JOIN | P544:170 |
| departments | — | — | — | JOIN | P229:2615 |
| employment_situations | — | — | — | INSERT IGNORE INTO | P544:180 |
| organizational_positions | — | — | — | JOIN | P371:662 |
| payment_frequencies | — | — | — | INSERT IGNORE INTO | P544:190 |
| payroll_attendance_details | — | — | Sí | FROM, INSERT INTO | P372:392 |
| payroll_attendance_summary | — | — | Sí | DELETE FROM, FROM, INSERT INTO, JOIN, UPDATE | P372:412 |
| payroll_concepts | — | — | — | FROM | P348:56 |
| permissions | — | — | — | FROM, INSERT IGNORE INTO | P544:237 |
| planilla_conceptos | — | — | — | DELETE FROM, FROM, JOIN, MODELO | P345:656 |
| positions | — | — | — | JOIN | P218:1880 |
| role_actions | — | — | — | FROM | P305:478 |
| schema_migrations | — | — | — | DELETE FROM, FROM, INSERT INTO | P294:366 |
| users | — | — | — | FROM, INSERT IGNORE INTO, JOIN | P544:273 |
| vacation_balances | — | Sí | — | FROM | P385:954 |

Este recuento no equivale a las 17 referencias sin definición de A. Incluye objetos que sí tenían DDL histórico, como users y planilla_conceptos, y excluye expectativas de configuración o FK sin consulta PHP. P294:304 puede crear su bitácora durante la ejecución. Los usos de users, role_actions y action_definitions requieren probar perfiles y auditoría con los catálogos realmente disponibles. No sustituir users por admin automáticamente.

## Cobertura del diccionario de A

De los 99 nombres con evidencia estructural previa, 81 tienen declaración en al menos una extracción. Una tabla auxiliar adicional de E001 quedó fuera del conteo de A por su carácter de copia. Los 18 nombres restantes son migration_log, multitenancy_companies, schema_migrations, system_settings, tenant_configurations, tenant_metrics, wizard_logs, action_definitions, role_actions, users, temp_employee_planillas, departments, partidas, nomina_transacciones, payroll_details, payroll_employees, payrolls, planilla_conceptos. Se distinguen de las [17 referencias sin definición](07-referencias-pendientes-m00-2-a.md).

S017:58 define temp_employee_planillas como temporal. Su ausencia es compatible con su alcance de sesión. temp_planilla_detalle sí tiene definición ordinaria. Las familias alternativas de acceso y planillas requieren prueba de uso antes de retirarse. El catálogo de scripts y migrations_history sin filas no acredita versiones aplicadas. Para distinguir cambio manual, omisión, reversión o actualización parcial se necesita historial técnico saneado por etiqueta y firma anterior y posterior. El resultado de una instalación nueva sigue sin medirse.
