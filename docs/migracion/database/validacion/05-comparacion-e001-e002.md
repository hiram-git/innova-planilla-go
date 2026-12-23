# Comparación normalizada de E001 y E002

[Índice B](README.md) · [Inventario A](../README.md) · [Fuentes S y P](../06-migraciones.md)

## Resultado

76 tablas comunes de 81 nombres distintos. De 921 pares tabla.columna compartidos, 910 coinciden en los atributos comparados. E001 tiene 19 columnas exclusivas y E002 74. El orden relativo de los campos comunes coincide. Los ordinales absolutos pueden variar por inserciones en employees y schedules. Ver líneas y perfiles de [E001](03-estructura-e001.md) y [E002](04-estructura-e002.md).

| Evidencia | E001 | E002 | Clasificación, impacto y recomendación |
|---|---|---|---|
| Solo en E001 | vacation_balances (11), vacation_general_totals (6), auxiliar de tipos de planilla (2) | Sin declaración | SCHEMA_DRIFT crítico para saldo y medio para copia. Verificar fuente oficial y retención por separado. |
| Solo en E002 | Sin declaración | payroll_attendance_details (23), payroll_attendance_summary (46) | SCHEMA_DRIFT crítico. Confirmar si E001 integra asistencia por otra vía antes de usar P372. |
| employees | Sin tres campos | id_cargo e id_funcion INT y organigrama_path VARCHAR(255), anulables | LEGACY alto. Contrastar ambos pares de cargo y función y su uso por posición. |
| schedules | Sin dos campos | lunch_flexible TINYINT(1) y lunch_flexible_minutes SMALLINT sin signo, obligatorios con cero inicial | ATTENDANCE_POLICY alta como hipótesis. Validar jornada con y sin flexibilidad y consulta P327:31. |
| attendance_calculations.overtime_approved_by | INT sin signo, sin FK a admin | INT con signo y FK a admin | SCHEMA_DRIFT alto. Conciliar aprobadores y rangos antes de mapear. |
| employees.marca_asistencia | DEFAULT 0 | DEFAULT 1 | TENANT_CONFIGURATION propuesta, alta. Comparar alta, importación y valores explícitos antes de aprobar la política. |
| Nueve campos de employees | latin1 sin collation resuelta en el DDL | latin1_swedish_ci explícita | UNKNOWN medio. Verificar intercalación efectiva y equivalencia de búsquedas. |

Los nueve campos son clave_seguro_social, tipo_planilla_id, tipo_contrato, numero_contrato, forma_pago, banco, numero_cuenta, tipo_cuenta, motivo_terminacion. No se observaron otras diferencias de longitud, precisión, escala, dominio, nulabilidad, generación, DEFAULT, AUTO_INCREMENT de columna, motor o intercalación de tabla en elementos comunes. No se deduce el valor almacenado a partir del predeterminado.

## Índices y restricciones

| Grupo | E001 | E002 | Impacto y comprobación |
|---|---|---|---|
| Tablas comunes | 75 PK y 34 UNIQUE adicionales | Mismas firmas PK y UNIQUE | CORE. role_permissions usa PK compuesta. Verificar permisos al cambiar de empresa. |
| Ordinarios diferenciales comunes | business_calendar(is_paid_holiday,day_type) y segunda copia de employees(cargo_id), employees(funcion_id) y planilla_detalle(departamento_id) | employees(id_cargo), employees(id_funcion) y schedules(salida_almuerzo,entrada_almuerzo) | SCHEMA_DRIFT medio. Medir planes antes de retirar redundancias o atribuir funciones. |
| FK en comunes | 96 | 99 | Las 96 coinciden tras normalizar, 46 de ellas con diferencias de declaración entre acción omitida y RESTRICT. Tres adicionales en E002, detalladas abajo. |
| Tablas exclusivas | 2 PK, 2 UNIQUE, 2 FK y auxiliar sin índices | 2 PK, 1 UNIQUE, 5 FK | Alta. En E001 unicidad por empleado/año y por empleado en totales. En E002 por cabecera/empleado en resumen. Verificar duplicados antes de consolidar. |

Las FK adicionales de E002 enlazan employees.id_cargo e id_funcion con cargos y funciones, ambas restrictivas. El aprobador referencia admin.id con borrado SET NULL y actualización CASCADE. En ambas, planilla_detalle solo declara FK al departamento. Los enlaces con cabecera, empleado y concepto requieren conciliación explícita. En ambas hay dos índices UNIQUE sobre cuentas_contables.codigo y dos ordinarios sobre acumulados_por_planilla(employee_id,ano). Se cuentan declaraciones, sin duplicar el efecto de unicidad. No hay CHECK visibles.

## Objetos programables

Las 12 vistas de E001 también aparecen en E002 con definiciones normalizadas iguales. E002 agrega v_active_alerts, v_alerts_by_type, v_employee_alert_stats, v_employees_legal_risk y v_payroll_attendance_overview. Las vistas conservan SQL SECURITY DEFINER, sin identificación de cuenta ni evidencia de permisos. Riesgo alto si se omite una dependencia de asistencia.

Procedimientos comunes con coincidencia normalizada en agrupación, marcado y validación de integridad de jornada. Solo E001 incluye sp_detect_duplicates. Solo E002 contiene sp_daily_alerts_summary y sp_get_employee_active_alerts. Validar detección y alertas por separado, sin suponer equivalencia.

Los siete triggers coinciden en nombre, momento y evento. Seis coinciden tras normalizar. En trg_overtime_rejection_reason solo varía el mensaje de error. La condición de rechazo y la asignación de fecha coinciden. Impacto bajo salvo consumidores que interpreten texto. No se verificó el orden efectivo de triggers concurrentes. Funciones almacenadas y eventos sin declaraciones en ambas.

### Efectos que deben preservarse

| Tabla de los triggers | Efecto visible en ambas extracciones | Riesgo y control |
|---|---|---|
| attendance_alerts | Dos BEFORE UPDATE asignan fechas de reconocimiento y resolución. | Alto. Verificar transición repetida y conservación de la fecha. |
| attendance_calculations | BEFORE INSERT fija estado de horas extra y BEFORE UPDATE valida motivo de rechazo y asigna fecha de aprobación. | Alto. Probar rechazo sin motivo y aprobación repetida. |
| attendance_detail | BEFORE UPDATE calcula duración de pausa y exceso. | Alto. Comparar con los minutos del servicio PHP antes de acumular. |
| attendance_records | BEFORE INSERT y BEFORE UPDATE derivan fecha, hora y huella de marca. | Crítico. Verificar igualdad de la huella al reintentar y al corregir fechas. |

La huella de marca participa en sp_detect_duplicates en E001. Los procedimientos comunes agrupan registros, actualizan el estado de procesamiento y validan marcas frente a horarios. Confirmar la secuencia efectiva con P374:65–81 y P567:217,290. No se presupone la ejecución de rutinas por su mera presencia.

## Cobertura común

| Tabla | Columnas comunes | FK E001 / E002 | Índices E001 / E002 con PK |
| --- | --- | --- | --- |
| acumulados_por_empleado | 11 | 1 / 1 | 10 / 10 |
| acumulados_por_planilla | 20 | 1 / 1 | 8 / 8 |
| admin | 10 | 0 / 0 | 2 / 2 |
| attendance | 7 | 0 / 0 | 1 / 1 |
| attendance_absence_log | 17 | 1 / 1 | 7 / 7 |
| attendance_alerts | 20 | 4 / 4 | 16 / 16 |
| attendance_api_config | 14 | 0 / 0 | 4 / 4 |
| attendance_calculations | 40 | 3 / 4 | 13 / 13 |
| attendance_concepts_mapping | 17 | 3 / 3 | 6 / 6 |
| attendance_detail | 27 | 4 / 4 | 12 / 12 |
| attendance_devices | 17 | 1 / 1 | 7 / 7 |
| attendance_file_imports | 19 | 2 / 2 | 6 / 6 |
| attendance_header | 17 | 2 / 2 | 8 / 8 |
| attendance_raw_data | 10 | 0 / 0 | 7 / 7 |
| attendance_records | 21 | 5 / 5 | 16 / 16 |
| attendance_sync_log | 17 | 0 / 0 | 6 / 6 |
| business_calendar | 12 | 0 / 0 | 7 / 6 |
| calendar_sync_log | 17 | 0 / 0 | 5 / 5 |
| cargos | 8 | 1 / 1 | 3 / 3 |
| cashadvance | 4 | 0 / 0 | 1 / 1 |
| companies | 29 | 0 / 0 | 1 / 1 |
| concepto | 21 | 1 / 1 | 2 / 2 |
| conceptos_acumulados | 7 | 2 / 2 | 3 / 3 |
| concepto_frecuencias | 4 | 2 / 2 | 3 / 3 |
| concepto_situaciones | 4 | 2 / 2 | 3 / 3 |
| concepto_tipos_planilla | 4 | 2 / 2 | 3 / 3 |
| creditors | 10 | 0 / 0 | 1 / 1 |
| creditors_table | 3 | 0 / 0 | 2 / 2 |
| cuentas_contables | 8 | 0 / 0 | 3 / 3 |
| deductions | 5 | 1 / 1 | 2 / 2 |
| empleados_acumulados_historicos | 11 | 3 / 3 | 5 / 5 |
| employees | 41 | 7 / 9 | 23 / 23 |
| employee_additional_fields | 10 | 0 / 0 | 5 / 5 |
| employee_additional_field_values | 6 | 2 / 2 | 4 / 4 |
| employee_daily_schedules | 6 | 2 / 2 | 4 / 4 |
| employee_files | 12 | 3 / 3 | 6 / 6 |
| employee_file_attachments | 8 | 1 / 1 | 2 / 2 |
| employee_file_subtypes | 6 | 1 / 1 | 4 / 4 |
| employee_file_types | 5 | 0 / 0 | 3 / 3 |
| employee_manual_concepts | 18 | 5 / 5 | 9 / 9 |
| employee_payroll_salaries | 14 | 2 / 2 | 8 / 8 |
| employee_terminations | 20 | 3 / 3 | 9 / 9 |
| frecuencias | 7 | 0 / 0 | 2 / 2 |
| funciones | 8 | 1 / 1 | 3 / 3 |
| liquidation_calculations | 14 | 2 / 2 | 5 / 5 |
| liquidation_config | 8 | 0 / 0 | 2 / 2 |
| liquidation_history | 8 | 2 / 2 | 3 / 3 |
| loans | 11 | 2 / 2 | 3 / 3 |
| loan_installments | 9 | 2 / 2 | 4 / 4 |
| menu_items | 3 | 0 / 0 | 1 / 1 |
| migrations_history | 11 | 0 / 0 | 2 / 2 |
| organigrama | 7 | 1 / 1 | 4 / 4 |
| overtime | 5 | 0 / 0 | 1 / 1 |
| overtime_approvals | 17 | 2 / 2 | 7 / 7 |
| overtime_approval_history | 10 | 2 / 2 | 5 / 5 |
| partidas_presupuestarias | 7 | 0 / 0 | 5 / 5 |
| planillas_acumulados_consolidados | 11 | 4 / 4 | 5 / 5 |
| planilla_auditoria | 8 | 1 / 1 | 2 / 2 |
| planilla_cabecera | 15 | 1 / 1 | 4 / 4 |
| planilla_detalle | 19 | 1 / 1 | 7 / 6 |
| posiciones | 6 | 0 / 0 | 1 / 1 |
| position | 3 | 0 / 0 | 1 / 1 |
| roles | 5 | 0 / 0 | 1 / 1 |
| role_permissions | 5 | 2 / 2 | 2 / 2 |
| route_permissions | 6 | 1 / 1 | 3 / 3 |
| schedules | 19 | 0 / 0 | 3 / 4 |
| situaciones | 7 | 0 / 0 | 2 / 2 |
| system_logs | 10 | 0 / 0 | 5 / 5 |
| temp_planilla_detalle | 19 | 0 / 0 | 0 / 0 |
| tipos_acumulados | 11 | 0 / 0 | 4 / 4 |
| tipos_planilla | 7 | 0 / 0 | 2 / 2 |
| vacation_annual_balances | 9 | 1 / 1 | 6 / 6 |
| vacation_calculations | 10 | 1 / 1 | 3 / 3 |
| vacation_calendar | 6 | 0 / 0 | 4 / 4 |
| vacation_policies | 14 | 0 / 0 | 3 / 3 |
| vacation_requests | 29 | 3 / 3 | 11 / 11 |
