# Relaciones y mapas ER

[README](README.md) · [06-migraciones](06-migraciones.md) · [10-riesgos-bd](10-riesgos-bd.md)

La evidencia se agrupa por par de columnas. Una misma relación puede tener acciones distintas por versión. ? indica cláusula ausente o pendiente. La presencia de una FK en una variante no garantiza su instalación en otra. Las líneas remiten a [06-migraciones](06-migraciones.md).

## Relaciones mediante código e inferencias

| Clase | Origen | Destino | Evidencia y alcance |
|---|---|---|---|
| PHP | tenants.db_name | conexión de empresa | TenantResolver:26–51 y Database:13–54, selección de base |
| PHP | employees.tipo_planilla_id | tipos_planilla.id | Payroll:243, lista con FIND_IN_SET |
| PHP | planilla_detalle | loan_installments | Payroll:1807–1860 por acreedor y empleado, sin identidad de línea |
| PHP | planilla_cabecera.id | temp_planilla_detalle.planilla_cabecera_id | Payroll:137–158, copia por cabecera |
| Inferida | partidas | cuentas_contables | S085:8, confirmar alcance del cambio en cada empresa |
| Inferida | position.id | posiciones.id | Payroll:236 y calculadora:55. No se ha probado equivalencia de IDs |
| Inferida | schema_migrations.version | migrations_history.filename | TenantMigrationSystem:249 y P547:230, no hay correspondencia probada |

## FOREIGN KEY

| Origen | Destino | Al borrar | Al actualizar | Fuente |
|---|---|---|---|---|
| acumulados_por_empleado.concepto_id | concepto.id | CASCADE | ? | S141:42, S196:42 |
| acumulados_por_empleado.concepto_id | conceptos.id | CASCADE | ? | S143:8, S198:8 |
| acumulados_por_empleado.employee_id | employees.id | CASCADE | ? | S141:42, S143:8, S196:42, S198:8 |
| acumulados_por_empleado.frecuencia | frecuencias.id | RESTRICT | CASCADE | S009:24, S067:16 |
| acumulados_por_empleado.frecuencia_id | frecuencias.id | RESTRICT | CASCADE | S057:28, S166:28 |
| acumulados_por_empleado.planilla_id | planilla_cabecera.id | CASCADE | ? | S141:42, S143:8, S196:42, S198:8 |
| acumulados_por_empleado.tipo_acumulado_id | tipos_acumulados.id | CASCADE | ? | S141:42, S196:42 |
| acumulados_por_planilla.concepto_id | concepto.id | CASCADE | CASCADE | S002:10 |
| acumulados_por_planilla.empleado_id | employees.id | CASCADE | CASCADE | S002:10 |
| acumulados_por_planilla.employee_id | employees.id | CASCADE | ? | S143:39, S198:39 |
| acumulados_por_planilla.frecuencia_id | frecuencias.id | RESTRICT | CASCADE | S009:53, S013:43 |
| acumulados_por_planilla.planilla_id | planilla_cabecera.id | CASCADE | ? | S143:39, S198:39 |
| acumulados_por_planilla.planilla_id | planilla_cabecera.id | CASCADE | CASCADE | S002:10 |
| acumulados_por_planilla.tipo_acumulado_id | tipos_acumulados.id | CASCADE | CASCADE | S002:10 |
| attendance.employee_id | employees.id | CASCADE | ? | S005:452, S006:452, S133:428, S186:428 |
| attendance_absence_log.employee_id | employees.id | CASCADE | ? | S016:91 |
| attendance_absence_log.employee_id | employees.id | CASCADE | RESTRICT | S009:131 |
| attendance_alerts.acknowledged_by | admin.id | SET NULL | ? | S019:13 |
| attendance_alerts.acknowledged_by | admin.id | SET NULL | RESTRICT | S009:163 |
| attendance_alerts.attendance_id | attendance.id | SET NULL | ? | S019:13 |
| attendance_alerts.attendance_id | attendance.id | SET NULL | RESTRICT | S009:163 |
| attendance_alerts.calculation_id | attendance_calculations.id | SET NULL | ? | S019:13 |
| attendance_alerts.calculation_id | attendance_calculations.id | SET NULL | RESTRICT | S009:163 |
| attendance_alerts.employee_id | employees.id | CASCADE | ? | S019:13 |
| attendance_alerts.employee_id | employees.id | CASCADE | RESTRICT | S009:163 |
| attendance_calculations.attendance_detail_id | attendance_detail.id | CASCADE | ? | S021:20, S022:33, S070:100 |
| attendance_calculations.attendance_detail_id | attendance_detail.id | CASCADE | RESTRICT | S009:244 |
| attendance_calculations.attendance_id | attendance.id | CASCADE | ? | S016:11 |
| attendance_calculations.employee_id | employees.id | CASCADE | ? | S016:11 |
| attendance_calculations.employee_id | employees.id | CASCADE | RESTRICT | S009:244 |
| attendance_calculations.overtime_approved_by | admin.id | SET NULL | CASCADE | S009:244, S031:39 |
| attendance_calculations.schedule_id | schedules.id | SET NULL | ? | S016:11 |
| attendance_calculations.schedule_id | schedules.id | SET NULL | RESTRICT | S009:244 |
| attendance_concepts_mapping.concepto_id | concepto.id | RESTRICT | ? | S020:14 |
| attendance_concepts_mapping.concepto_id | concepto.id | RESTRICT | RESTRICT | S009:309 |
| attendance_concepts_mapping.situacion_id | situaciones.id | CASCADE | ? | S020:14 |
| attendance_concepts_mapping.situacion_id | situaciones.id | CASCADE | RESTRICT | S009:309 |
| attendance_concepts_mapping.tipo_planilla_id | tipos_planilla.id | CASCADE | ? | S020:14 |
| attendance_concepts_mapping.tipo_planilla_id | tipos_planilla.id | CASCADE | RESTRICT | S009:309 |
| attendance_detail.device_id | attendance_devices.id | SET NULL | ? | S018:90 |
| attendance_detail.device_id | attendance_devices.id | SET NULL | RESTRICT | S009:346 |
| attendance_detail.employee_id | employees.id | CASCADE | ? | S018:90 |
| attendance_detail.employee_id | employees.id | CASCADE | RESTRICT | S009:346 |
| attendance_detail.header_id | attendance_header.id | CASCADE | ? | S018:90 |
| attendance_detail.header_id | attendance_header.id | CASCADE | RESTRICT | S009:346 |
| attendance_detail.schedule_id | schedules.id | SET NULL | ? | S018:90 |
| attendance_detail.schedule_id | schedules.id | SET NULL | RESTRICT | S009:346 |
| attendance_devices.created_by | admin.id | SET NULL | ? | S018:13 |
| attendance_devices.created_by | admin.id | SET NULL | RESTRICT | S009:396 |
| attendance_file_imports.device_id | attendance_devices.id | CASCADE | ? | S018:144 |
| attendance_file_imports.device_id | attendance_devices.id | CASCADE | RESTRICT | S009:433 |
| attendance_file_imports.imported_by | admin.id | SET NULL | ? | S018:144 |
| attendance_file_imports.imported_by | admin.id | SET NULL | RESTRICT | S009:433 |
| attendance_header.device_id | attendance_devices.id | SET NULL | ? | S018:49 |
| attendance_header.device_id | attendance_devices.id | SET NULL | RESTRICT | S009:471 |
| attendance_header.processed_by | admin.id | SET NULL | ? | S018:49 |
| attendance_header.processed_by | admin.id | SET NULL | RESTRICT | S009:471 |
| attendance_records.detail_id | attendance_detail.id | SET NULL | ? | S023:16 |
| attendance_records.detail_id | attendance_detail.id | SET NULL | RESTRICT | S009:529 |
| attendance_records.device_id | attendance_devices.id | SET NULL | ? | S023:16 |
| attendance_records.device_id | attendance_devices.id | SET NULL | RESTRICT | S009:529 |
| attendance_records.duplicate_of | attendance_records.id | SET NULL | ? | S023:16 |
| attendance_records.duplicate_of | attendance_records.id | SET NULL | RESTRICT | S009:529 |
| attendance_records.employee_id | employees.id | CASCADE | ? | S023:16 |
| attendance_records.employee_id | employees.id | CASCADE | RESTRICT | S009:529 |
| attendance_records.raw_data_id | attendance_raw_data.id | SET NULL | ? | S023:16 |
| attendance_records.raw_data_id | attendance_raw_data.id | SET NULL | RESTRICT | S009:529 |
| cargos.departamento_id | organigrama.id | SET NULL | CASCADE | S105:52, S106:157, S128:176 |
| cargos.parent_id | cargos.id | SET NULL | ? | S050:18, S051:17, S052:37, S053:34, S154:18, S155:17, S156:37, S157:34 |
| concepto.creditor_id | creditors.id | SET NULL | CASCADE | S102:11 |
| concepto_frecuencias.concepto_id | concepto.id | CASCADE | ? | S005:260, S006:305, S007:133, S008:135, S133:281, S134:156, S144:122, S186:281, S190:156, S199:122 |
| concepto_frecuencias.concepto_id | concepto.id | CASCADE | RESTRICT | S009:804 |
| concepto_frecuencias.frecuencia_id | frecuencias.id | CASCADE | ? | S005:260, S006:305, S007:133, S008:135, S133:281, S134:156, S144:122, S186:281, S190:156, S199:122 |
| concepto_frecuencias.frecuencia_id | frecuencias.id | CASCADE | RESTRICT | S009:804 |
| concepto_situaciones.concepto_id | concepto.id | CASCADE | ? | S005:273, S006:318, S007:149, S008:151, S133:294, S134:176, S144:103, S186:294, S190:176, S199:103 |
| concepto_situaciones.concepto_id | concepto.id | CASCADE | RESTRICT | S009:821 |
| concepto_situaciones.situacion_id | situaciones.id | CASCADE | ? | S005:273, S006:318, S007:149, S008:151, S133:294, S134:176, S144:103, S186:294, S190:176, S199:103 |
| concepto_situaciones.situacion_id | situaciones.id | CASCADE | RESTRICT | S009:821 |
| concepto_tipos_planilla.concepto_id | concepto.id | CASCADE | ? | S005:247, S006:292, S007:165, S008:167, S133:268, S134:196, S144:84, S186:268, S190:196, S199:84 |
| concepto_tipos_planilla.concepto_id | concepto.id | CASCADE | RESTRICT | S009:838 |
| concepto_tipos_planilla.tipo_planilla_id | tipos_planilla.id | CASCADE | ? | S005:247, S006:292, S007:165, S008:167, S133:268, S134:196, S144:84, S186:268, S190:196, S199:84 |
| concepto_tipos_planilla.tipo_planilla_id | tipos_planilla.id | CASCADE | RESTRICT | S009:838 |
| conceptos_acumulados.concepto_id | concepto.id | CASCADE | ? | S140:106, S195:106 |
| conceptos_acumulados.concepto_id | concepto.id | CASCADE | RESTRICT | S009:855 |
| conceptos_acumulados.concepto_id | conceptos.id | CASCADE | ? | S060:28, S159:28 |
| conceptos_acumulados.concepto_id | concepts.id | CASCADE | ? | S207:48 |
| conceptos_acumulados.tipo_acumulado_id | tipos_acumulados.id | CASCADE | ? | S060:28, S140:106, S159:28, S195:106, S207:48 |
| conceptos_acumulados.tipo_acumulado_id | tipos_acumulados.id | CASCADE | RESTRICT | S009:855 |
| deductions.creditor_id | creditors.id | CASCADE | ? | S005:352, S006:352, S007:211, S008:213, S133:328, S134:254, S186:328, S190:254 |
| deductions.creditor_id | creditors.id | CASCADE | CASCADE | S132:46, S184:46 |
| deductions.creditor_id | creditors.id | CASCADE | RESTRICT | S009:916 |
| empleados_acumulados_historicos.concepto_id | conceptos.id | CASCADE | ? | S060:72, S159:72 |
| empleados_acumulados_historicos.empleado_id | empleados.id | CASCADE | ? | S060:72, S159:72 |
| empleados_acumulados_historicos.empleado_id | employees.id | CASCADE | ? | S141:14, S196:14, S207:7 |
| empleados_acumulados_historicos.empleado_id | employees.id | CASCADE | RESTRICT | S009:935 |
| empleados_acumulados_historicos.planilla_id | planillas.id | CASCADE | ? | S060:72, S159:72 |
| empleados_acumulados_historicos.tipo_acumulado_id | tipos_acumulados.id | CASCADE | ? | S060:72, S141:14, S159:72, S196:14, S207:7 |
| empleados_acumulados_historicos.tipo_acumulado_id | tipos_acumulados.id | CASCADE | RESTRICT | S009:935 |
| empleados_acumulados_historicos.ultima_planilla_id | planilla_cabecera.id | SET NULL | ? | S141:14, S196:14, S207:7 |
| empleados_acumulados_historicos.ultima_planilla_id | planilla_cabecera.id | SET NULL | RESTRICT | S009:935 |
| employee_additional_field_values.employee_id | employees.id | CASCADE | ? | S119:27, S182:27 |
| employee_additional_field_values.field_id | employee_additional_fields.id | CASCADE | ? | S119:27, S182:27 |
| employee_daily_schedules.employee_id | employees.id | CASCADE | CASCADE | S095:1 |
| employee_daily_schedules.schedule_id | schedules.id | CASCADE | CASCADE | S095:1 |
| employee_file_attachments.employee_file_id | employee_files.id | CASCADE | ? | S108:32 |
| employee_file_subtypes.type_id | employee_file_types.id | CASCADE | ? | S103:21 |
| employee_files.employee_id | employees.id | CASCADE | ? | S108:8 |
| employee_files.subtype_id | employee_file_subtypes.id | RESTRICT | ? | S108:8 |
| employee_files.type_id | employee_file_types.id | RESTRICT | ? | S108:8 |
| employee_manual_concepts.concepto_id | concepto.id | RESTRICT | ? | S113:10 |
| employee_manual_concepts.employee_id | employees.id | CASCADE | ? | S113:10 |
| employee_manual_concepts.frecuencia_id | frecuencias.id | SET NULL | ? | S113:10 |
| employee_manual_concepts.planilla_id | planilla_cabecera.id | SET NULL | ? | S113:10 |
| employee_manual_concepts.tipo_planilla_id | tipos_planilla.id | SET NULL | ? | S113:10 |
| employee_payroll_salaries.employee_id | employees.id | CASCADE | ? | S017:11 |
| employee_payroll_salaries.employee_id | employees.id | CASCADE | RESTRICT | S009:965 |
| employee_payroll_salaries.tipo_planilla_id | tipos_planilla.id | RESTRICT | ? | S017:11 |
| employee_payroll_salaries.tipo_planilla_id | tipos_planilla.id | RESTRICT | RESTRICT | S009:965 |
| employee_terminations.approved_by | admin.id | SET NULL | ? | S062:12, S168:12 |
| employee_terminations.approved_by | admin.id | SET NULL | RESTRICT | S009:994 |
| employee_terminations.cancelled_by | admin.id | SET NULL | CASCADE | S009:994, S046:25, S059:9, S173:26, S174:10 |
| employee_terminations.employee_id | employees.id | CASCADE | ? | S062:12, S168:12 |
| employee_terminations.employee_id | employees.id | CASCADE | RESTRICT | S009:994 |
| employees.cargo_id | cargos.id | ? | ? | S134:273, S190:273 |
| employees.cargo_id | cargos.id | RESTRICT | RESTRICT | S009:1033 |
| employees.cargo_id | cargos.id | SET NULL | CASCADE | S005:288, S006:215, S007:226, S008:228 |
| employees.departamento_id | organigrama.id | SET NULL | CASCADE | S106:95, S109:105, S128:106 |
| employees.funcion_id | funciones.id | ? | ? | S134:273, S190:273 |
| employees.funcion_id | funciones.id | RESTRICT | RESTRICT | S009:1033 |
| employees.funcion_id | funciones.id | SET NULL | CASCADE | S005:288, S006:215, S007:226, S008:228 |
| employees.id_cargo | cargos.id | ? | ? | S134:273, S190:273 |
| employees.id_cargo | cargos.id | RESTRICT | RESTRICT | S009:1033 |
| employees.id_cargo | cargos.id | SET NULL | CASCADE | S007:226, S008:228 |
| employees.id_funcion | funciones.id | ? | ? | S134:273, S190:273 |
| employees.id_funcion | funciones.id | RESTRICT | RESTRICT | S009:1033 |
| employees.id_funcion | funciones.id | SET NULL | CASCADE | S007:226, S008:228 |
| employees.id_partida | partidas.id | ? | ? | S134:273, S190:273 |
| employees.id_partida | partidas.id | RESTRICT | RESTRICT | S009:1033 |
| employees.id_partida | partidas.id | SET NULL | CASCADE | S007:226, S008:228 |
| employees.organigrama_id | organigrama.id | SET NULL | CASCADE | S009:1033, S049:11, S107:57, S162:11 |
| employees.partida_id | partidas.id | ? | ? | S134:273, S190:273 |
| employees.partida_id | partidas.id | RESTRICT | RESTRICT | S009:1033 |
| employees.partida_id | partidas.id | SET NULL | CASCADE | S005:288, S006:215, S007:226, S008:228 |
| employees.partida_presupuestaria_id | partidas_presupuestarias.id | SET NULL | CASCADE | S083:23 |
| employees.position_id | posiciones.id | ? | ? | S134:273, S190:273 |
| employees.position_id | posiciones.id | RESTRICT | RESTRICT | S009:1033 |
| employees.position_id | posiciones.id | SET NULL | ? | S133:166, S186:166 |
| employees.position_id | position.id | SET NULL | ? | S005:288, S006:215 |
| employees.position_id | position.id | SET NULL | CASCADE | S007:226, S008:228 |
| employees.schedule_id | schedules.id | SET NULL | ? | S005:288, S006:215, S133:166, S186:166 |
| employees.situacion_id | situaciones.id | ? | ? | S134:273, S190:273 |
| employees.situacion_id | situaciones.id | RESTRICT | RESTRICT | S009:1033 |
| employees.situacion_id | situaciones.id | SET NULL | CASCADE | S003:20, S005:288, S006:215, S007:226, S008:228, S129:20 |
| employees.tipo_planilla_id | tipos_planilla.id | ? | ? | S134:273, S190:273 |
| employees.tipo_planilla_id | tipos_planilla.id | SET NULL | CASCADE | S003:20, S005:288, S006:215, S007:226, S008:228, S129:20 |
| funciones.cargo_id | cargos.id | SET NULL | CASCADE | S105:105 |
| funciones.parent_id | funciones.id | SET NULL | ? | S050:8, S051:8, S052:19, S053:19, S154:8, S155:8, S156:19, S157:19 |
| liquidation_calculations.concept_id | concepto.id | RESTRICT | CASCADE | S009:1158, S073:16, S175:17 |
| liquidation_calculations.termination_id | employee_terminations.id | CASCADE | ? | S062:37, S168:37 |
| liquidation_calculations.termination_id | employee_terminations.id | CASCADE | RESTRICT | S009:1158 |
| liquidation_history.termination_id | employee_terminations.id | CASCADE | ? | S062:84, S168:84 |
| liquidation_history.termination_id | employee_terminations.id | CASCADE | RESTRICT | S009:1214 |
| liquidation_history.user_id | admin.id | CASCADE | ? | S062:84, S168:84 |
| liquidation_history.user_id | admin.id | CASCADE | RESTRICT | S009:1214 |
| loan_installments.loan_id | loans.id | CASCADE | ? | S093:16 |
| loan_installments.planilla_id | planilla_cabecera.id | SET NULL | CASCADE | S099:31, S115:179 |
| loans.creditor_id | creditors.id | SET NULL | CASCADE | S096:5 |
| loans.employee_id | employees.id | CASCADE | ? | S093:2 |
| menu_items.parent_id | menu_items.id | CASCADE | ? | S007:302, S008:304 |
| nomina_transacciones.concepto_id | concepto.id | CASCADE | CASCADE | S132:132, S184:132 |
| nomina_transacciones.employee_id | employees.id | CASCADE | CASCADE | S132:132, S184:132 |
| nomina_transacciones.usuario_creacion | admin.id | SET NULL | ? | S132:132, S184:132 |
| organigrama.cargo_id | cargos.id | SET NULL | CASCADE | S082:17 |
| organigrama.funcion_id | funciones.id | SET NULL | CASCADE | S082:17 |
| organigrama.id_cargo | cargos.id | SET NULL | CASCADE | S007:322, S008:324 |
| organigrama.id_funcion | funciones.id | SET NULL | CASCADE | S007:322, S008:324 |
| organigrama.id_padre | organigrama.id | SET NULL | ? | S134:382, S190:382 |
| organigrama.id_padre | organigrama.id | SET NULL | CASCADE | S009:1266, S139:44, S146:68, S148:107, S149:34, S150:137, S194:44, S201:68, S203:107, S204:34, S205:137 |
| organigrama.id_partida | partidas.id | SET NULL | CASCADE | S007:322, S008:324 |
| overtime_approval_history.approval_id | overtime_approvals.id | CASCADE | ? | S042:94 |
| overtime_approval_history.approval_id | overtime_approvals.id | CASCADE | CASCADE | S124:44 |
| overtime_approval_history.performed_by | admin.id | CASCADE | ? | S042:94 |
| overtime_approval_history.user_id | admin.id | CASCADE | CASCADE | S124:44 |
| overtime_approvals.approved_by_level_1 | admin.id | SET NULL | ? | S042:14 |
| overtime_approvals.approved_by_level_2 | admin.id | SET NULL | ? | S042:14 |
| overtime_approvals.approver_id | admin.id | SET NULL | CASCADE | S124:9 |
| overtime_approvals.current_approver_id | admin.id | SET NULL | ? | S042:14 |
| overtime_approvals.employee_id | employees.id | CASCADE | ? | S042:14 |
| overtime_approvals.employee_id | employees.id | CASCADE | CASCADE | S124:9 |
| overtime_approvals.rejected_by | admin.id | SET NULL | ? | S042:14 |
| payroll_attendance_details.attendance_id | attendance.id | SET NULL | ? | S020:178, S070:242 |
| payroll_attendance_details.attendance_id | attendance.id | SET NULL | RESTRICT | S009:1351 |
| payroll_attendance_details.calculation_id | attendance_calculations.id | SET NULL | ? | S020:178, S070:242 |
| payroll_attendance_details.calculation_id | attendance_calculations.id | SET NULL | RESTRICT | S009:1351 |
| payroll_attendance_details.summary_id | payroll_attendance_summary.id | CASCADE | ? | S020:178, S070:242 |
| payroll_attendance_details.summary_id | payroll_attendance_summary.id | CASCADE | RESTRICT | S009:1351 |
| payroll_attendance_summary.employee_id | employees.id | CASCADE | ? | S020:81, S070:145 |
| payroll_attendance_summary.employee_id | employees.id | CASCADE | RESTRICT | S009:1394 |
| payroll_attendance_summary.planilla_cabecera_id | planilla_cabecera.id | CASCADE | ? | S020:81, S070:145 |
| payroll_attendance_summary.planilla_cabecera_id | planilla_cabecera.id | CASCADE | RESTRICT | S009:1394 |
| payroll_details.concepto_id | concepto.id | CASCADE | ? | S005:422, S006:422, S133:400, S186:400 |
| payroll_details.employee_id | employees.id | CASCADE | ? | S005:422, S006:422, S133:400, S186:400 |
| payroll_details.payroll_employee_id | payroll_employees.id | CASCADE | ? | S005:422, S006:422, S133:400, S186:400 |
| payroll_details.payroll_id | payrolls.id | CASCADE | ? | S005:422, S006:422, S133:400, S186:400 |
| payroll_employees.employee_id | employees.id | CASCADE | ? | S005:400, S006:400, S133:376, S186:376 |
| payroll_employees.payroll_id | payrolls.id | CASCADE | ? | S005:400, S006:400, S133:376, S186:376 |
| payrolls.frecuencia_id | frecuencias.id | SET NULL | ? | S005:374, S006:374, S133:348, S186:348 |
| payrolls.situacion_id | situaciones.id | SET NULL | ? | S005:374, S006:374, S133:348, S186:348 |
| payrolls.tipo_planilla_id | tipos_planilla.id | SET NULL | ? | S005:374, S006:374, S133:348, S186:348 |
| planilla_auditoria.planilla_id | planilla_cabecera.id | CASCADE | ? | S001:25, S141:75, S196:75 |
| planilla_auditoria.planilla_id | planilla_cabecera.id | CASCADE | RESTRICT | S009:1460 |
| planilla_cabecera.situacion_id | situaciones.id | CASCADE | CASCADE | S007:373, S008:375 |
| planilla_cabecera.tipo_planilla_id | tipos_planilla.id | CASCADE | CASCADE | S007:373, S008:375 |
| planilla_cabecera.tipo_planilla_id | tipos_planilla.id | SET NULL | ? | S134:439, S190:439 |
| planilla_cabecera.tipo_planilla_id | tipos_planilla.id | SET NULL | RESTRICT | S009:1478 |
| planilla_cabecera.usuario_creacion | admin.id | SET NULL | ? | S132:67, S184:67 |
| planilla_conceptos.concepto_id | concepto.id | CASCADE | CASCADE | S132:114, S184:114 |
| planilla_conceptos.detalle_id | planilla_detalle.id | CASCADE | CASCADE | S132:114, S184:114 |
| planilla_detalle.cabecera_id | planilla_cabecera.id | CASCADE | CASCADE | S132:92, S184:92 |
| planilla_detalle.concepto_id | concepto.id | CASCADE | CASCADE | S007:395, S008:397 |
| planilla_detalle.employee_id | employees.id | CASCADE | CASCADE | S007:395, S008:397, S132:92, S184:92 |
| planilla_detalle.organigrama_id | organigrama.id | SET NULL | CASCADE | S009:1505, S058:11, S164:11 |
| planilla_detalle.planilla_id | planilla_cabecera.id | CASCADE | CASCADE | S007:395, S008:397 |
| planillas_acumulados_consolidados.concepto_id | concepto.id | CASCADE | RESTRICT | S009:1538 |
| planillas_acumulados_consolidados.concepto_id | conceptos.id | CASCADE | ? | S060:47, S159:47 |
| planillas_acumulados_consolidados.concepto_id | concepts.id | CASCADE | ? | S207:27 |
| planillas_acumulados_consolidados.empleado_id | employees.id | CASCADE | ? | S207:27 |
| planillas_acumulados_consolidados.empleado_id | employees.id | CASCADE | RESTRICT | S009:1538 |
| planillas_acumulados_consolidados.planilla_id | planilla_cabecera.id | CASCADE | ? | S207:27 |
| planillas_acumulados_consolidados.planilla_id | planilla_cabecera.id | CASCADE | RESTRICT | S009:1538 |
| planillas_acumulados_consolidados.planilla_id | planillas.id | CASCADE | ? | S060:47, S159:47 |
| planillas_acumulados_consolidados.tipo_acumulado_id | tipos_acumulados.id | CASCADE | ? | S060:47, S159:47, S207:27 |
| planillas_acumulados_consolidados.tipo_acumulado_id | tipos_acumulados.id | CASCADE | RESTRICT | S009:1538 |
| posiciones.department_id | departments.id | SET NULL | ? | S005:151, S006:151, S133:125, S186:125 |
| posiciones.id_cargo | cargos.id | SET NULL | ? | S005:151, S006:151, S133:125, S186:125 |
| posiciones.id_cargo | cargos.id | SET NULL | CASCADE | S007:419, S008:421 |
| posiciones.id_funcion | funciones.id | SET NULL | ? | S005:151, S006:151, S133:125, S186:125 |
| posiciones.id_funcion | funciones.id | SET NULL | CASCADE | S007:419, S008:421 |
| posiciones.id_partida | partidas.id | SET NULL | ? | S005:151, S006:151, S133:125, S186:125 |
| posiciones.id_partida | partidas.id | SET NULL | CASCADE | S007:419, S008:421 |
| posiciones.partida_presupuestaria_id | partidas_presupuestarias.id | SET NULL | CASCADE | S083:46 |
| role_actions.role_id | roles.id | CASCADE | CASCADE | S039:10 |
| role_permissions.menu_id | menu_items.id | CASCADE | ? | S134:529, S190:529 |
| role_permissions.menu_id | menu_items.id | CASCADE | RESTRICT | S009:1605 |
| role_permissions.role_id | roles.id | CASCADE | ? | S134:529, S190:529 |
| role_permissions.role_id | roles.id | CASCADE | CASCADE | S007:456, S008:458 |
| role_permissions.role_id | roles.id | CASCADE | RESTRICT | S009:1605 |
| route_permissions.menu_id | menu_items.id | CASCADE | ? | S134:566, S190:566 |
| route_permissions.menu_id | menu_items.id | CASCADE | RESTRICT | S009:1681 |
| system_logs.user_id | admin.id | SET NULL | ? | S005:470, S006:470 |
| system_logs.user_id | users.id | SET NULL | ? | S133:448, S186:448 |
| tenant_configurations.company_id | multitenancy_companies.id | CASCADE | CASCADE | S131:24, S183:24 |
| tenant_metrics.company_id | multitenancy_companies.id | CASCADE | CASCADE | S131:68, S183:68 |
| vacation_annual_balances.employee_id | employees.id | CASCADE | ? | S180:39 |
| vacation_annual_balances.employee_id | employees.id | CASCADE | RESTRICT | S009:1876 |
| vacation_balances.employee_id | employees.id | CASCADE | ? | S063:104, S171:104 |
| vacation_calculations.vacation_request_id | vacation_requests.id | CASCADE | ? | S063:48, S171:48 |
| vacation_calculations.vacation_request_id | vacation_requests.id | CASCADE | RESTRICT | S009:1899 |
| vacation_general_totals.employee_id | employees.id | CASCADE | ? | S180:60 |
| vacation_requests.approved_by | admin.id | SET NULL | ? | S063:11, S171:11 |
| vacation_requests.approved_by | admin.id | SET NULL | RESTRICT | S009:1970 |
| vacation_requests.employee_id | employees.id | CASCADE | ? | S063:11, S171:11 |
| vacation_requests.employee_id | employees.id | CASCADE | RESTRICT | S009:1970 |
| vacation_requests.payroll_id | planilla_cabecera.id | SET NULL | CASCADE | S009:1970, S033:6 |
| wizard_logs.company_id | multitenancy_companies.id | SET NULL | CASCADE | S131:47, S183:47 |

## Igualdades JOIN en PHP

Se resuelven alias locales y el nombre de tabla declarado por el modelo. Coincidencia significa que existe FK con esos extremos en alguna fuente. Una igualdad puede servir para agregar o filtrar y no prueba integridad.

| Igualdad | FK en el corpus | Fuente |
|---|---|---|
| action_definitions.action_code = role_actions.action_code | Solo JOIN | P305:539 |
| acumulados_por_empleado.concepto_id = concepto.id | Coincide | P218:216, P218:368, P218:561, P218:596, P218:719, P218:1045, P218:1113, P218:1158, P218:1328, P218:1443, P218:1571, P218:1658, P218:1785, P218:1879, P218:2102, P218:2194, P262:3471, P262:3520, P262:3566, P270:841, P306:56, P306:121, P306:259, P386:980, P386:1058, P560:135, P560:163 |
| acumulados_por_empleado.employee_id = employees.id | Coincide | P218:215, P218:367, P218:597, P218:718, P218:1114, P218:1157, P218:1233, P218:1327, P218:1442, P218:1878, P218:2101, P218:2193, P218:2260, P262:3519, P262:3565, P306:54, P306:120, P306:178, P560:134 |
| acumulados_por_empleado.planilla_id = planilla_cabecera.id | Coincide | P218:218, P218:370, P218:562, P218:1159, P218:1331, P218:1446, P218:1570, P218:1660, P218:2105, P226:1111, P251:1536, P252:993, P256:1099, P259:777, P262:3472, P306:321, P386:981, P386:1059 |
| acumulados_por_empleado.tipo_acumulado = tipos_acumulados.codigo | Solo JOIN | P218:221, P218:373, P218:1070, P218:1334, P218:1448, P218:1569, P218:1663, P218:1784, P218:1811, P218:2108, P218:2197, P306:55, P306:352 |
| acumulados_por_empleado.tipo_planilla_id = tipos_planilla.id | Solo JOIN | P218:219, P218:371, P218:1160, P218:1332, P218:1661, P218:2106 |
| acumulados_por_planilla.employee_id = employees.id | Coincide | P218:1984 |
| acumulados_por_planilla.planilla_id = planilla_cabecera.id | Coincide | P218:1940 |
| admin.id = attendance_calculations.overtime_approved_by | Coincide | P371:379 |
| admin.id = employee_manual_concepts.created_by | Solo JOIN | P330:59 |
| admin.id = employee_terminations.cancelled_by | Coincide | P251:1200 |
| admin.id = overtime_approval_history.user_id | Coincide | P339:96, P339:128, P339:217, P339:257, P339:286 |
| admin.id = system_logs.user_id | Coincide | P217:74, P217:251, P273:276 |
| admin.id = vacation_requests.approved_by | Coincide | P270:419 |
| admin.role_id = role_permissions.role_id | Solo JOIN | P354:375 |
| admin.role_id = roles.id | Solo JOIN | P307:17, P307:146, P349:433, P354:30, P354:51, P354:321 |
| attendance.employee_id = employees.id | Coincide | P227:146, P266:124, P308:136, P308:242 |
| attendance_absence_log.employee_id = employees.id | Coincide | P219:1577, P309:99, P309:127, P309:277, P363:607 |
| attendance_alerts.employee_id = employees.id | Coincide | P219:1251, P219:1337, P229:2614 |
| attendance_calculations.employee_id = employees.id | Coincide | P219:705, P219:883, P219:1445, P219:1681, P311:108, P311:183, P311:219, P311:256, P311:348, P371:71, P371:377, P371:445, P375:598, P375:906, P384:149 |
| attendance_calculations.schedule_id = schedules.id | Coincide | P371:378 |
| attendance_concepts_mapping.concepto_id = concepto.id | Coincide | P360:45 |
| attendance_detail.device_id = attendance_devices.id | Coincide | P312:32, P312:70 |
| attendance_detail.employee_id = employees.id | Coincide | P312:30, P312:108, P312:507, P375:450 |
| attendance_detail.header_id = attendance_header.id | Coincide | P312:69, P312:107, P312:124, P312:462, P312:506, P316:116, P375:449 |
| attendance_detail.schedule_id = schedules.id | Coincide | P312:31, P312:508 |
| attendance_devices.id = attendance_header.device_id | Coincide | P314:25, P314:90, P314:106, P314:130, P316:100 |
| attendance_records.duplicate_of = attendance_records.id | Coincide | P315:457 |
| attendance_records.employee_id = employees.id | Coincide | P315:158, P315:253, P315:456, P315:477 |
| cargos.departamento_id = organigrama.id | Coincide | P318:84, P318:96, P336:128, P336:144 |
| cargos.id = employees.cargo_id | Coincide | P226:128, P240:940, P240:986, P240:993, P240:1160, P242:197, P242:228, P246:649, P251:89, P251:138, P251:744, P252:467, P256:116, P259:2165, P259:2307, P260:123, P262:1051, P270:117, P270:197, P270:418, P270:696, P270:1144, P270:1331, P324:238, P324:363, P324:405, P336:173, P336:392, P336:409, P342:189, P342:237, P342:668, P345:697, P348:59, P375:454, P375:602, P375:910 |
| cargos.id = funciones.cargo_id | Coincide | P333:84, P333:96, P333:166 |
| cargos.id = posiciones.id_cargo | Coincide | P251:90, P251:139, P251:745, P251:1199, P252:107, P270:417, P270:695, P270:1143, P270:1330, P318:45, P324:59, P324:239, P345:698, P346:22, P346:43, P346:106 |
| concept_changes.user_id = users.id | Solo JOIN | P320:776 |
| concepto.id = concepto_frecuencias.concepto_id | Coincide | P251:332, P251:344, P251:489, P251:501 |
| concepto.id = concepto_tipos_planilla.concepto_id | Coincide | P251:333, P251:490, P320:1062 |
| concepto.id = conceptos_acumulados.concepto_id | Coincide | P218:1285, P218:1378, P218:1493, P218:1628, P218:1706, P218:2059, P218:2152, P343:35 |
| concepto.id = employee_manual_concepts.concepto_id | Coincide | P330:56, P330:127, P330:276, P330:412, P330:448 |
| concepto.id = liquidation_calculations.concept_id | Coincide | P251:631, P252:35 |
| concepto.id = planilla_conceptos.concepto_id | Coincide | P342:692, P344:34, P344:58, P344:82, P344:305, P344:336, P344:392, P345:107, P345:133 |
| concepto.id = planilla_detalle.concepto_id | Coincide | P226:126, P226:1095, P246:647, P250:64, P251:1032, P252:103, P252:463, P256:751, P256:1066, P260:121, P262:921, P262:1077, P275:153, P275:174, P276:161, P276:180, P276:245, P320:437, P342:1246, P342:1438, P342:1678, P342:1697, P342:1747, P342:1814, P343:165, P343:342, P345:723, P381:119, P385:772 |
| concepto.id = temp_planilla_detalle.concepto_id | Solo JOIN | P342:178 |
| concepto_frecuencias.frecuencia_id = frecuencias.id | Coincide | P320:189 |
| concepto_situaciones.situacion_id = situaciones.id | Coincide | P320:195 |
| concepto_tipos_planilla.tipo_planilla_id = tipos_planilla.id | Coincide | P320:183 |
| conceptos.partida_id = cuentas_contables.id | Solo JOIN | P322:63 |
| conceptos_acumulados.concepto_id = planilla_detalle.concepto_id | Solo JOIN | P342:1244 |
| conceptos_acumulados.tipo_acumulado_id = tipos_acumulados.id | Coincide | P236:521, P342:1245, P343:34, P352:399 |
| concepts.id = payroll_concepts.concept_id | Solo JOIN | P348:84, P348:108, P348:132 |
| creditors.id = deductions.creditor_id | Coincide | P262:1272, P262:1301, P321:78, P321:98, P321:263, P323:58, P323:81, P323:248, P323:305, P323:469 |
| cuentas_contables.id = employees.partida_id | Solo JOIN | P262:1053, P324:240, P342:191, P342:239, P345:699 |
| cuentas_contables.id = posiciones.id_partida | Solo JOIN | P324:60, P324:241, P340:46, P345:700, P346:23, P346:44, P346:107 |
| deductions.employee_id = employees.employee_id | Solo JOIN | P262:1273, P262:1302, P321:238, P321:427, P323:57, P323:105, P323:247, P323:304 |
| departments.id = employees.department_id | Solo JOIN | P229:2615 |
| empleados_acumulados_historicos.tipo_acumulado_id = tipos_acumulados.id | Coincide | P342:1406, P342:1496, P352:431 |
| employee_additional_field_values.employee_id = employees.id | Coincide | P326:288 |
| employee_additional_field_values.field_id = employee_additional_fields.id | Coincide | P326:42, P326:68, P386:1372 |
| employee_daily_schedules.schedule_id = schedules.id | Coincide | P327:33, P327:62 |
| employee_file_subtypes.id = employee_files.subtype_id | Coincide | P328:33, P328:49 |
| employee_file_subtypes.type_id = employee_file_types.id | Coincide | P240:1206 |
| employee_file_types.id = employee_files.type_id | Coincide | P328:32, P328:48 |
| employee_files.employee_id = employees.id | Coincide | P328:50 |
| employee_manual_concepts.employee_id = employees.id | Coincide | P330:55, P330:411 |
| employee_manual_concepts.frecuencia_id = frecuencias.id | Coincide | P330:58 |
| employee_manual_concepts.tipo_planilla_id = tipos_planilla.id | Coincide | P330:57 |
| employee_payroll_salaries.created_by = users.id | Solo JOIN | P331:285 |
| employee_payroll_salaries.employee_id = employees.id | Coincide | P386:436 |
| employee_payroll_salaries.tipo_planilla_id = tipos_planilla.id | Coincide | P331:39, P331:68, P331:284 |
| employee_payroll_salaries.updated_by = users.id | Solo JOIN | P331:286 |
| employee_terminations.employee_id = employees.id | Coincide | P240:987, P240:1161, P251:101, P251:742, P251:1197, P251:1324, P252:108, P252:468, P324:247, P385:607 |
| employee_terminations.employee_id = planilla_detalle.employee_id | Solo JOIN | P251:971, P251:976 |
| employees.departamento_id = organigrama.id | Coincide | P245:50, P245:276, P252:105, P252:465, P324:244, P324:393, P375:451, P375:599, P375:907, P381:120 |
| employees.funcion_id = funciones.id | Coincide | P226:129, P246:650, P260:124, P262:1052, P324:242, P324:417, P336:393, P342:190, P342:238, P345:701 |
| employees.id = overtime_approvals.employee_id | Coincide | P339:160 |
| employees.id = payroll_attendance_summary.employee_id | Coincide | P372:373 |
| employees.id = payroll_concepts.employee_id | Solo JOIN | P348:57 |
| employees.id = planilla_detalle.employee_id | Coincide | P226:125, P246:646, P246:749, P251:1033, P252:104, P252:464, P256:721, P259:1503, P259:2012, P259:2163, P259:2305, P260:120, P260:232, P262:920, P262:1173, P275:152, P276:160, P276:244, P342:665, P344:335, P345:47, P345:90, P345:269, P345:694, P345:926, P381:118 |
| employees.id = temp_planilla_detalle.employee_id | Solo JOIN | P342:187 |
| employees.id = vacation_requests.employee_id | Coincide | P256:115, P270:51, P270:157, P270:415, P270:647, P270:904, P270:1141, P270:1332, P270:1464, P270:1569 |
| employees.partida_presupuestaria_id = partidas_presupuestarias.id | Coincide | P341:65 |
| employees.position_id = organizational_positions.id | Solo JOIN | P371:662 |
| employees.position_id = posiciones.id | Coincide | P226:127, P239:486, P239:537, P240:939, P240:985, P240:992, P240:1159, P242:196, P242:227, P246:648, P251:88, P251:137, P251:743, P251:1198, P252:106, P252:466, P253:335, P259:2013, P259:2164, P259:2306, P260:122, P262:922, P262:1050, P262:1174, P270:416, P270:694, P270:1142, P270:1329, P287:110, P321:428, P323:59, P323:106, P324:34, P324:57, P324:236, P324:257, P324:272, P324:301, P342:667, P345:48, P345:92, P345:271, P345:696, P346:105, P347:16, P348:58, P360:556, P375:453, P375:601, P375:909, P385:55, P385:532, P385:991, P386:434 |
| employees.position_id = position.id | Coincide | P302:57, P342:188, P342:236 |
| employees.position_id = positions.id | Solo JOIN | P218:1880, P218:1985, P262:3521, P262:3567 |
| employees.schedule_id = schedules.id | Coincide | P240:941, P240:994, P266:164, P302:58, P308:243, P324:43, P324:58, P324:237, P342:192, P342:240, P350:111, P375:603, P375:911, P385:56, P386:435 |
| employees.situacion_id = situaciones.id | Coincide | P251:91, P251:140, P259:2059, P270:118, P270:198, P324:245, P324:258, P324:273, P324:289, P324:302, P324:364, P336:394, P342:193, P342:241, P362:1065, P375:452, P375:600, P375:908, P565:217 |
| employees.tipo_planilla_id = tipos_planilla.id | Coincide | P342:194, P342:242 |
| frecuencias.id = planilla_cabecera.frecuencia_id | Solo JOIN | P218:1447, P250:62, P251:982, P251:1014, P252:81, P252:440, P381:85 |
| funciones.id = posiciones.id_funcion | Coincide | P324:61, P324:243, P333:45, P345:702, P346:24, P346:45, P346:108 |
| loan_installments.loan_id = loans.id | Coincide | P259:3467, P342:1839, P386:833, P386:847 |
| menu_items.id = role_permissions.menu_id | Coincide | P305:253 |
| organigrama.id = organigrama.id_padre | Coincide | P336:25, P336:145, P337:27 |
| overtime_approval_history.approval_id = overtime_approvals.id | Coincide | P339:159 |
| partidas_presupuestarias.id = posiciones.partida_presupuestaria_id | Coincide | P341:66 |
| payroll_attendance_details.summary_id = payroll_attendance_summary.id | Coincide | P372:393 |
| planilla_cabecera.id = planilla_detalle.planilla_cabecera_id | Solo JOIN | P250:63, P251:983, P252:102, P252:462, P342:1437, P342:1677, P342:1696, P345:91, P345:171, P345:200, P345:270, P345:695, P348:29 |
| planilla_cabecera.id = planilla_detalle.planilla_id | Coincide | P385:771 |
| planilla_cabecera.tipo_planilla_id = tipos_planilla.id | Coincide | P218:220, P218:372, P218:1161, P218:1333, P218:1662, P218:2107, P226:82, P246:604, P246:1460, P250:61, P251:981, P251:1013, P252:80, P252:439, P260:75, P262:882, P262:1027, P262:1150, P262:1233, P287:168, P342:38, P342:1519, P342:1544, P342:1589, P343:137, P348:28, P348:172, P381:84 |
| planilla_conceptos.detalle_id = planilla_detalle.id | Coincide | P342:850, P344:306, P344:334 |
| planilla_detalle.position_id = position.id | Solo JOIN | P342:666 |
| system_logs.user_id = users.id | Coincide | P217:73, P217:250, P273:275 |
| vacation_annual_balances.employee_id = vacation_requests.employee_id | Solo JOIN | P387:195 |

## Diagramas ER por módulo

Subconjuntos de las matrices. Las líneas discontinuas expresan dependencias lógicas. Las cardinalidades son hipótesis de lectura, incluso si existe FK. Los esquemas alternativos pueden coexistir en el gráfico.

### Plataforma

```mermaid
erDiagram
    admin |o..o{ system_logs : "user_id"
    users |o..o{ system_logs : "user_id"
    multitenancy_companies |o..o{ tenant_configurations : "company_id"
    multitenancy_companies |o..o{ tenant_metrics : "company_id"
    multitenancy_companies |o..o{ wizard_logs : "company_id"
    tenants |o..o{ companies : "resolucion logica"
```

### Acceso

```mermaid
erDiagram
    menu_items |o..o{ menu_items : "parent_id"
    roles |o..o{ role_actions : "role_id"
    roles |o..o{ role_permissions : "role_id"
    menu_items |o..o{ role_permissions : "menu_id"
    menu_items |o..o{ route_permissions : "menu_id"
```

### Personal

```mermaid
erDiagram
    employees |o..o{ employee_additional_field_values : "employee_id"
    employee_additional_fields |o..o{ employee_additional_field_values : "field_id"
    employee_files |o..o{ employee_file_attachments : "employee_file_id"
    employee_file_types |o..o{ employee_file_subtypes : "type_id"
    employees |o..o{ employee_files : "employee_id"
    employee_file_types |o..o{ employee_files : "type_id"
    employee_file_subtypes |o..o{ employee_files : "subtype_id"
    employees |o..o{ employee_payroll_salaries : "employee_id"
    tipos_planilla |o..o{ employee_payroll_salaries : "tipo_planilla_id"
    situaciones |o..o{ employees : "situacion_id"
    tipos_planilla |o..o{ employees : "tipo_planilla_id"
    position |o..o{ employees : "position_id"
```

### Organización

```mermaid
erDiagram
    cargos |o..o{ cargos : "parent_id"
    organigrama |o..o{ cargos : "departamento_id"
    funciones |o..o{ funciones : "parent_id"
    cargos |o..o{ funciones : "cargo_id"
    cargos |o..o{ organigrama : "id_cargo"
    partidas |o..o{ organigrama : "id_partida"
    funciones |o..o{ organigrama : "id_funcion"
    organigrama |o..o{ organigrama : "id_padre"
    cargos |o..o{ organigrama : "cargo_id"
    funciones |o..o{ organigrama : "funcion_id"
    cargos |o..o{ posiciones : "id_cargo"
    departments |o..o{ posiciones : "department_id"
```

### Asistencia

```mermaid
erDiagram
    employees |o..o{ attendance : "employee_id"
    employees |o..o{ attendance_absence_log : "employee_id"
    employees |o..o{ attendance_alerts : "employee_id"
    attendance |o..o{ attendance_alerts : "attendance_id"
    attendance_calculations |o..o{ attendance_alerts : "calculation_id"
    admin |o..o{ attendance_alerts : "acknowledged_by"
    employees |o..o{ attendance_calculations : "employee_id"
    schedules |o..o{ attendance_calculations : "schedule_id"
    admin |o..o{ attendance_calculations : "overtime_approved_by"
    attendance_detail |o..o{ attendance_calculations : "attendance_detail_id"
    attendance |o..o{ attendance_calculations : "attendance_id"
    concepto |o..o{ attendance_concepts_mapping : "concepto_id"
```

### Conceptos

```mermaid
erDiagram
    creditors |o..o{ concepto : "creditor_id"
    concepto |o..o{ concepto_frecuencias : "concepto_id"
    frecuencias |o..o{ concepto_frecuencias : "frecuencia_id"
    concepto |o..o{ concepto_situaciones : "concepto_id"
    situaciones |o..o{ concepto_situaciones : "situacion_id"
    concepto |o..o{ concepto_tipos_planilla : "concepto_id"
    tipos_planilla |o..o{ concepto_tipos_planilla : "tipo_planilla_id"
    employees |o..o{ employee_manual_concepts : "employee_id"
    concepto |o..o{ employee_manual_concepts : "concepto_id"
    tipos_planilla |o..o{ employee_manual_concepts : "tipo_planilla_id"
    frecuencias |o..o{ employee_manual_concepts : "frecuencia_id"
    planilla_cabecera |o..o{ employee_manual_concepts : "planilla_id"
```

### Descuentos

```mermaid
erDiagram
    creditors |o..o{ deductions : "creditor_id"
    loans |o..o{ loan_installments : "loan_id"
    planilla_cabecera |o..o{ loan_installments : "planilla_id"
    employees |o..o{ loans : "employee_id"
    creditors |o..o{ loans : "creditor_id"
```

### Planillas

```mermaid
erDiagram
    employees |o..o{ nomina_transacciones : "employee_id"
    concepto |o..o{ nomina_transacciones : "concepto_id"
    admin |o..o{ nomina_transacciones : "usuario_creacion"
    concepto |o..o{ payroll_details : "concepto_id"
    employees |o..o{ payroll_details : "employee_id"
    payrolls |o..o{ payroll_details : "payroll_id"
    payroll_employees |o..o{ payroll_details : "payroll_employee_id"
    employees |o..o{ payroll_employees : "employee_id"
    payrolls |o..o{ payroll_employees : "payroll_id"
    frecuencias |o..o{ payrolls : "frecuencia_id"
    situaciones |o..o{ payrolls : "situacion_id"
    tipos_planilla |o..o{ payrolls : "tipo_planilla_id"
    planilla_cabecera |o..o{ planilla_detalle : "planilla_cabecera_id JOIN"
```

### Acumulados

```mermaid
erDiagram
    frecuencias |o..o{ acumulados_por_empleado : "frecuencia"
    frecuencias |o..o{ acumulados_por_empleado : "frecuencia_id"
    employees |o..o{ acumulados_por_empleado : "employee_id"
    concepto |o..o{ acumulados_por_empleado : "concepto_id"
    planilla_cabecera |o..o{ acumulados_por_empleado : "planilla_id"
    tipos_acumulados |o..o{ acumulados_por_empleado : "tipo_acumulado_id"
    conceptos |o..o{ acumulados_por_empleado : "concepto_id"
    planilla_cabecera |o..o{ acumulados_por_planilla : "planilla_id"
    employees |o..o{ acumulados_por_planilla : "empleado_id"
    concepto |o..o{ acumulados_por_planilla : "concepto_id"
    tipos_acumulados |o..o{ acumulados_por_planilla : "tipo_acumulado_id"
    frecuencias |o..o{ acumulados_por_planilla : "frecuencia_id"
```

### Liquidaciones

```mermaid
erDiagram
    admin |o..o{ employee_terminations : "approved_by"
    admin |o..o{ employee_terminations : "cancelled_by"
    employees |o..o{ employee_terminations : "employee_id"
    concepto |o..o{ liquidation_calculations : "concept_id"
    employee_terminations |o..o{ liquidation_calculations : "termination_id"
    employee_terminations |o..o{ liquidation_history : "termination_id"
    admin |o..o{ liquidation_history : "user_id"
```

### Vacaciones

```mermaid
erDiagram
    employees |o..o{ vacation_annual_balances : "employee_id"
    employees |o..o{ vacation_balances : "employee_id"
    vacation_requests |o..o{ vacation_calculations : "vacation_request_id"
    employees |o..o{ vacation_general_totals : "employee_id"
    planilla_cabecera |o..o{ vacation_requests : "payroll_id"
    employees |o..o{ vacation_requests : "employee_id"
    admin |o..o{ vacation_requests : "approved_by"
```
