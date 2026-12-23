# E002 · Estructura operativa principal

[Índice B](README.md) · [Inventario A](../README.md) · [Fuentes S y P](../06-migraciones.md)

Empresa principal. El resumen de asistencia tiene unicidad por cabecera y empleado. El detalle depende del resumen con borrado en cascada. La vista de integración y los objetos de alertas dan cobertura estructural adicional. Confirmar permisos de ejecución, consumo y reglas de aprobación antes de generalizar estas capacidades.

Coexisten dos pares de campos de cargo y función en employees. La presencia de ambos pares con referencias declaradas no garantiza que sus valores sean equivalentes. Verificar la vía de alta, importación y edición antes de elegir correspondencias.

## Catálogo por tabla

78 tablas InnoDB y 995 columnas, 426 NOT NULL y 569 anulables. De 378 índices con PK y UNIQUE, 309 son simples y 69 compuestos. El punto medio separa índices y la coma conserva el orden interno. En FK, un guion indica acción omitida. ND indica collation sin cláusula de tabla. Líneas del CREATE en la extracción, con los ALTER integrados según [el método](01-validacion-extracciones.md).

| Tabla · línea | Columnas | Charset / collation | PK | UNIQUE | Índices ordinarios | FK · borrado/actualización |
| --- | --- | --- | --- | --- | --- | --- |
| acumulados_por_empleado · 140 | 11 | utf8mb4 / utf8mb4_general_ci | id | — | employee_id · concepto_id · planilla_id · mes,ano · employee_id,concepto_id,ano · employee_id,concepto_id,ano,mes · planilla_id,tipo_concepto · tipo_acumulado · frecuencia | frecuencia → frecuencias.id RESTRICT/CASCADE |
| acumulados_por_planilla · 154 | 20 | utf8mb4 / utf8mb4_general_ci | id | employee_id,planilla_id | planilla_id · mes,ano · employee_id,ano · ano,mes · employee_id,ano · frecuencia_id | frecuencia_id → frecuencias.id RESTRICT/CASCADE |
| admin · 177 | 10 | latin1 / ND | id | — | is_system_admin | — |
| attendance · 190 | 7 | latin1 / ND | id | — | — | — |
| attendance_absence_log · 200 | 17 | utf8mb4 / utf8mb4_unicode_ci | id | employee_id,absence_date | absence_date · absence_type · justified · resolved · detected_at | employee_id → employees.id CASCADE/RESTRICT |
| attendance_alerts · 220 | 20 | utf8mb4 / utf8mb4_general_ci | id | — | employee_id · attendance_id · calculation_id · alert_type · severity · status · date · employee_id,status · severity,status · period_start,period_end · created_at · acknowledged_by · status,severity,date · employee_id,severity,status · alert_type,date | employee_id → employees.id CASCADE/RESTRICT · attendance_id → attendance.id SET NULL/RESTRICT · calculation_id → attendance_calculations.id SET NULL/RESTRICT · acknowledged_by → admin.id SET NULL/RESTRICT |
| attendance_api_config · 261 | 14 | utf8mb4 / utf8mb4_unicode_ci | id | — | api_provider · sync_enabled · last_sync_at | — |
| attendance_calculations · 278 | 40 | utf8mb4 / utf8mb4_unicode_ci | id | attendance_detail_id | schedule_id · employee_id,date · date · is_late · is_absent · is_holiday · overtime_hours · calculated_at · overtime_status,date,employee_id · overtime_approved_by,overtime_approved_at · overtime_status,date,overtime_hours | employee_id → employees.id CASCADE/RESTRICT · schedule_id → schedules.id SET NULL/RESTRICT · overtime_approved_by → admin.id SET NULL/CASCADE · attendance_detail_id → attendance_detail.id CASCADE/RESTRICT |
| attendance_concepts_mapping · 345 | 17 | utf8mb4 / utf8mb4_unicode_ci | id | — | mapping_type · concepto_id · tipo_planilla_id · is_active,priority · situacion_id | concepto_id → concepto.id RESTRICT/RESTRICT · situacion_id → situaciones.id CASCADE/RESTRICT · tipo_planilla_id → tipos_planilla.id CASCADE/RESTRICT |
| attendance_detail · 365 | 27 | utf8mb4 / utf8mb4_unicode_ci | id | header_id,employee_id | header_id · employee_id · device_id · status · is_late · schedule_id · header_id,employee_id,status · employee_id,header_id · lunch_out,lunch_in · lunch_duration_minutes | header_id → attendance_header.id CASCADE/RESTRICT · employee_id → employees.id CASCADE/RESTRICT · schedule_id → schedules.id SET NULL/RESTRICT · device_id → attendance_devices.id SET NULL/RESTRICT |
| attendance_devices · 419 | 17 | utf8mb4 / utf8mb4_unicode_ci | id | device_code | device_code · device_type · is_active · created_by · is_active,device_type | created_by → admin.id SET NULL/RESTRICT |
| attendance_file_imports · 439 | 19 | utf8mb4 / utf8mb4_unicode_ci | id | — | device_id · status · imported_at · date_from,date_to · imported_by | device_id → attendance_devices.id CASCADE/RESTRICT · imported_by → admin.id SET NULL/RESTRICT |
| attendance_header · 461 | 17 | utf8mb4 / utf8mb4_unicode_ci | id | attendance_date,device_id | attendance_date · is_processed · synced_from · sync_batch_id · device_id · processed_by | device_id → attendance_devices.id SET NULL/RESTRICT · processed_by → admin.id SET NULL/RESTRICT |
| attendance_raw_data · 481 | 10 | utf8mb4 / utf8mb4_unicode_ci | id | — | external_id · api_provider · entity_type · processed · received_at · sync_batch_id | — |
| attendance_records · 494 | 21 | utf8mb4 / utf8mb4_unicode_ci | id | record_hash | employee_id · punch_date · timestamp · is_processed · is_duplicate · external_id · source · device_id · detail_id · employee_id,punch_date · employee_id,punch_date,punch_type · punch_date,is_processed · raw_data_id · duplicate_of | detail_id → attendance_detail.id SET NULL/RESTRICT · device_id → attendance_devices.id SET NULL/RESTRICT · duplicate_of → attendance_records.id SET NULL/RESTRICT · employee_id → employees.id CASCADE/RESTRICT · raw_data_id → attendance_raw_data.id SET NULL/RESTRICT |
| attendance_sync_log · 555 | 17 | utf8mb4 / utf8mb4_unicode_ci | id | — | sync_type · status · start_time · api_provider · triggered_by | — |
| business_calendar · 575 | 12 | utf8mb4 / utf8mb4_unicode_ci | id | date_value | date_value · year_value,month_value · day_type · status | — |
| calendar_sync_log · 590 | 17 | utf8mb4 / utf8mb4_unicode_ci | id | — | sync_type · status · start_time · triggered_by | — |
| cargos · 610 | 8 | utf8mb4 / utf8mb4_general_ci | id | codigo | departamento_id | departamento_id → organigrama.id SET NULL/CASCADE |
| cashadvance · 621 | 4 | latin1 / ND | id | — | — | — |
| companies · 628 | 29 | utf8mb4 / utf8mb4_general_ci | id | — | — | — |
| concepto · 660 | 21 | utf8mb4 / utf8mb4_general_ci | id | — | creditor_id | creditor_id → creditors.id SET NULL/CASCADE |
| conceptos_acumulados · 684 | 7 | utf8mb4 / utf8mb4_unicode_ci | id | concepto_id,tipo_acumulado_id | tipo_acumulado_id | concepto_id → concepto.id CASCADE/RESTRICT · tipo_acumulado_id → tipos_acumulados.id CASCADE/RESTRICT |
| concepto_frecuencias · 694 | 4 | utf8mb4 / utf8mb4_general_ci | id | concepto_id,frecuencia_id | frecuencia_id | concepto_id → concepto.id CASCADE/RESTRICT · frecuencia_id → frecuencias.id CASCADE/RESTRICT |
| concepto_situaciones · 701 | 4 | utf8mb4 / utf8mb4_general_ci | id | concepto_id,situacion_id | situacion_id | concepto_id → concepto.id CASCADE/RESTRICT · situacion_id → situaciones.id CASCADE/RESTRICT |
| concepto_tipos_planilla · 708 | 4 | utf8mb4 / utf8mb4_general_ci | id | concepto_id,tipo_planilla_id | tipo_planilla_id | concepto_id → concepto.id CASCADE/RESTRICT · tipo_planilla_id → tipos_planilla.id CASCADE/RESTRICT |
| creditors · 715 | 10 | latin1 / ND | id | — | — | — |
| creditors_table · 728 | 3 | utf8mb4 / utf8mb4_general_ci | id | creditor_id | — | — |
| cuentas_contables · 734 | 8 | utf8mb4 / utf8mb4_general_ci | id | codigo · codigo | — | — |
| deductions · 745 | 5 | utf8mb4 / utf8mb4_general_ci | id | — | creditor_id | creditor_id → creditors.id CASCADE/RESTRICT |
| empleados_acumulados_historicos · 753 | 11 | utf8mb4 / utf8mb4_unicode_ci | id | — | empleado_id,tipo_acumulado_id · periodo_inicio,periodo_fin · tipo_acumulado_id · ultima_planilla_id | empleado_id → employees.id CASCADE/RESTRICT · tipo_acumulado_id → tipos_acumulados.id CASCADE/RESTRICT · ultima_planilla_id → planilla_cabecera.id SET NULL/RESTRICT |
| employees · 767 | 44 | latin1 / ND | id | — | id_partida · id_cargo · id_funcion · position_id · situacion_id · tipo_planilla_id · cargo_id · partida_id · funcion_id · fecha_ingreso · tipo_contrato · forma_pago · banco · fecha_vencimiento_contrato · fecha_terminacion · situacion_id,fecha_terminacion · marca_asistencia · permite_horas_extras · partida_presupuestaria_id · tarifa_hora · departamento_id · tiene_bono_asistencia | id_partida → cuentas_contables.id RESTRICT/RESTRICT · id_cargo → cargos.id RESTRICT/RESTRICT · id_funcion → funciones.id RESTRICT/RESTRICT · position_id → posiciones.id RESTRICT/RESTRICT · cargo_id → cargos.id RESTRICT/RESTRICT · departamento_id → organigrama.id SET NULL/CASCADE · funcion_id → funciones.id RESTRICT/RESTRICT · partida_id → cuentas_contables.id RESTRICT/RESTRICT · situacion_id → situaciones.id RESTRICT/RESTRICT |
| employee_additional_fields · 814 | 10 | utf8mb4 / utf8mb4_unicode_ci | id | codigo | codigo · activo · orden | — |
| employee_additional_field_values · 827 | 6 | utf8mb4 / utf8mb4_unicode_ci | id | employee_id,field_id | employee_id · field_id | employee_id → employees.id CASCADE/- · field_id → employee_additional_fields.id CASCADE/- |
| employee_daily_schedules · 836 | 6 | utf8mb4 / utf8mb4_unicode_ci | id | employee_id,date | employee_id · schedule_id | employee_id → employees.id CASCADE/CASCADE · schedule_id → schedules.id CASCADE/CASCADE |
| employee_files · 845 | 12 | utf8mb4 / utf8mb4_unicode_ci | id | — | employee_id · type_id · subtype_id · document_date · type_id,subtype_id,document_year,document_sequence | employee_id → employees.id CASCADE/- · subtype_id → employee_file_subtypes.id RESTRICT/- · type_id → employee_file_types.id RESTRICT/- |
| employee_file_attachments · 860 | 8 | utf8mb4 / utf8mb4_unicode_ci | id | — | employee_file_id | employee_file_id → employee_files.id CASCADE/- |
| employee_file_subtypes · 871 | 6 | utf8mb4 / utf8mb4_unicode_ci | id | type_id,name | status · type_id | type_id → employee_file_types.id CASCADE/- |
| employee_file_types · 880 | 5 | utf8mb4 / utf8mb4_unicode_ci | id | name | status | — |
| employee_manual_concepts · 888 | 18 | utf8mb4 / utf8mb4_unicode_ci | id | — | employee_id · concepto_id · estado · fecha_inicio · fecha_fin · tipo_planilla_id · frecuencia_id · planilla_id | employee_id → employees.id CASCADE/- · concepto_id → concepto.id RESTRICT/- · tipo_planilla_id → tipos_planilla.id SET NULL/- · frecuencia_id → frecuencias.id SET NULL/- · planilla_id → planilla_cabecera.id SET NULL/- |
| employee_payroll_salaries · 909 | 14 | utf8mb4 / utf8mb4_unicode_ci | id | employee_id,tipo_planilla_id,is_active,fecha_fin | employee_id · tipo_planilla_id · is_active · fecha_inicio,fecha_fin · employee_id,tipo_planilla_id · tarifa_hora | employee_id → employees.id CASCADE/RESTRICT · tipo_planilla_id → tipos_planilla.id RESTRICT/RESTRICT |
| employee_terminations · 926 | 20 | utf8mb4 / utf8mb4_general_ci | id | — | employee_id · liquidation_payroll_id · approved_by · termination_date · status · status,cancelled_at · cancelled_by,cancelled_at · needs_recalculation,status | approved_by → admin.id SET NULL/RESTRICT · cancelled_by → admin.id SET NULL/CASCADE · employee_id → employees.id CASCADE/RESTRICT |
| frecuencias · 949 | 7 | utf8mb4 / utf8mb4_general_ci | id | codigo | — | — |
| funciones · 959 | 8 | utf8mb4 / utf8mb4_general_ci | id | codigo | cargo_id | cargo_id → cargos.id SET NULL/CASCADE |
| liquidation_calculations · 970 | 14 | utf8mb4 / utf8mb4_general_ci | id | — | termination_id · concept_code · concept_id · termination_id,concept_id | concept_id → concepto.id RESTRICT/CASCADE · termination_id → employee_terminations.id CASCADE/RESTRICT |
| liquidation_config · 987 | 8 | utf8mb4 / utf8mb4_general_ci | id | parameter_name | — | — |
| liquidation_history · 998 | 8 | utf8mb4 / utf8mb4_general_ci | id | — | termination_id · user_id | termination_id → employee_terminations.id CASCADE/RESTRICT · user_id → admin.id CASCADE/RESTRICT |
| loans · 1009 | 11 | utf8mb4 / utf8mb4_unicode_ci | id | — | creditor_id · employee_id,creditor_id,status | creditor_id → creditors.id SET NULL/CASCADE · employee_id → employees.id CASCADE/- |
| loan_installments · 1023 | 9 | utf8mb4 / utf8mb4_unicode_ci | id | — | loan_id,installment_number · status,loan_id · planilla_id | planilla_id → planilla_cabecera.id SET NULL/CASCADE · loan_id → loans.id CASCADE/- |
| menu_items · 1035 | 3 | utf8mb4 / utf8mb4_general_ci | id | — | — | — |
| migrations_history · 1041 | 11 | utf8mb4 / utf8mb4_unicode_ci | id | filename | — | — |
| organigrama · 1055 | 7 | utf8mb4 / utf8mb4_unicode_ci | id | — | id_padre · path(191) · nivel_jerarquico | id_padre → organigrama.id SET NULL/CASCADE |
| overtime · 1065 | 5 | latin1 / ND | id | — | — | — |
| overtime_approvals · 1073 | 17 | utf8mb4 / utf8mb4_unicode_ci | id | — | employee_id · approver_id · status · period_start,period_end · created_at · employee_id,period_start,period_end | approver_id → admin.id SET NULL/CASCADE · employee_id → employees.id CASCADE/CASCADE |
| overtime_approval_history · 1093 | 10 | utf8mb4 / utf8mb4_unicode_ci | id | — | approval_id · user_id · action · created_at | approval_id → overtime_approvals.id CASCADE/CASCADE · user_id → admin.id CASCADE/CASCADE |
| partidas_presupuestarias · 1106 | 7 | utf8mb4 / utf8mb4_unicode_ci | id | codigo | codigo · activo · nombre | — |
| payroll_attendance_details · 1116 | 23 | utf8mb4 / utf8mb4_unicode_ci | id | — | summary_id · attendance_id · calculation_id · attendance_date · status | attendance_id → attendance.id SET NULL/RESTRICT · calculation_id → attendance_calculations.id SET NULL/RESTRICT · summary_id → payroll_attendance_summary.id CASCADE/RESTRICT |
| payroll_attendance_summary · 1142 | 46 | utf8mb4 / utf8mb4_unicode_ci | id | planilla_cabecera_id,employee_id | employee_id · period_start,period_end · processing_status · legal_risk_level · processed_at | employee_id → employees.id CASCADE/RESTRICT · planilla_cabecera_id → planilla_cabecera.id CASCADE/RESTRICT |
| planillas_acumulados_consolidados · 1191 | 11 | utf8mb4 / utf8mb4_unicode_ci | id | — | planilla_id · empleado_id,tipo_acumulado_id · tipo_acumulado_id · concepto_id | planilla_id → planilla_cabecera.id CASCADE/RESTRICT · tipo_acumulado_id → tipos_acumulados.id CASCADE/RESTRICT · empleado_id → employees.id CASCADE/RESTRICT · concepto_id → concepto.id CASCADE/RESTRICT |
| planilla_auditoria · 1205 | 8 | utf8mb4 / utf8mb4_unicode_ci | id | — | planilla_id,fecha_cambio | planilla_id → planilla_cabecera.id CASCADE/RESTRICT |
| planilla_cabecera · 1216 | 15 | utf8mb4 / utf8mb4_general_ci | id | — | fecha · tipo_planilla_id · frecuencia_id | tipo_planilla_id → tipos_planilla.id SET NULL/RESTRICT |
| planilla_detalle · 1234 | 19 | utf8mb4 / utf8mb4_general_ci | id | — | planilla_cabecera_id · employee_id · concepto_id · unidad · departamento_id | departamento_id → organigrama.id SET NULL/CASCADE |
| posiciones · 1256 | 6 | utf8mb4 / utf8mb4_general_ci | id | — | — | — |
| position · 1265 | 3 | latin1 / ND | id | — | — | — |
| roles · 1271 | 5 | utf8mb4 / utf8mb4_general_ci | id | — | — | — |
| role_permissions · 1279 | 5 | utf8mb4 / utf8mb4_general_ci | role_id,menu_id | — | menu_id | role_id → roles.id CASCADE/RESTRICT · menu_id → menu_items.id CASCADE/RESTRICT |
| route_permissions · 1287 | 6 | utf8mb4 / utf8mb4_general_ci | id | route | menu_id | menu_id → menu_items.id CASCADE/RESTRICT |
| schedules · 1296 | 21 | latin1 / ND | id | codigo | salida_almuerzo,entrada_almuerzo · activo,time_in_tolerance_after,time_out_tolerance_after | — |
| situaciones · 1320 | 7 | utf8mb4 / utf8mb4_general_ci | id | codigo | — | — |
| system_logs · 1330 | 10 | utf8mb4 / utf8mb4_unicode_ci | id | — | user_id · action · table_affected · created_at | — |
| temp_planilla_detalle · 1343 | 19 | utf8mb4 / utf8mb4_unicode_ci | — | — | — | — |
| tipos_acumulados · 1365 | 11 | utf8mb4 / utf8mb4_general_ci | id | codigo | codigo · activo | — |
| tipos_planilla · 1379 | 7 | utf8mb4 / utf8mb4_general_ci | id | codigo | — | — |
| vacation_annual_balances · 1389 | 9 | utf8mb4 / utf8mb4_unicode_ci | id | employee_id,year | employee_id · year · saldo_disponible_year · employee_id,year,saldo_disponible_year | employee_id → employees.id CASCADE/RESTRICT |
| vacation_calculations · 1401 | 10 | utf8mb4 / utf8mb4_unicode_ci | id | — | vacation_request_id · calculation_type | vacation_request_id → vacation_requests.id CASCADE/RESTRICT |
| vacation_calendar · 1414 | 6 | utf8mb4 / utf8mb4_unicode_ci | id | date | date · day_type | — |
| vacation_policies · 1423 | 14 | utf8mb4 / utf8mb4_unicode_ci | id | — | is_default · active | — |
| vacation_requests · 1440 | 29 | utf8mb4 / utf8mb4_unicode_ci | id | — | employee_id · approved_by · start_date,end_date · status · employee_id,status · start_date,end_date,status · ano_vacaciones,periodo_vacaciones · employee_id,ano_vacaciones,status · dias_calculados_fechas · payroll_id | payroll_id → planilla_cabecera.id SET NULL/CASCADE · employee_id → employees.id CASCADE/RESTRICT · approved_by → admin.id SET NULL/RESTRICT |

## Vistas y automatismos

| Objeto | Clase | Línea | Dependencias directas visibles o momento |
| --- | --- | --- | --- |
| sp_daily_alerts_summary | PROCEDURE | 3 | attendance_alerts |
| sp_get_employee_active_alerts | PROCEDURE | 17 | attendance_alerts |
| sp_get_grouped_records | PROCEDURE | 31 | attendance_records |
| sp_mark_records_processed | PROCEDURE | 48 | attendance_records |
| sp_validate_attendance_completeness | PROCEDURE | 62 | attendance_detail, schedules |
| trg_alert_acknowledged | TRIGGER | 244 | BEFORE UPDATE ON attendance_alerts |
| trg_alert_resolved | TRIGGER | 253 | BEFORE UPDATE ON attendance_alerts |
| trg_overtime_rejection_reason | TRIGGER | 322 | BEFORE UPDATE ON attendance_calculations |
| trg_overtime_status_auto | TRIGGER | 337 | BEFORE INSERT ON attendance_calculations |
| trg_calculate_lunch_duration | TRIGGER | 396 | BEFORE UPDATE ON attendance_detail |
| before_insert_attendance_records | TRIGGER | 519 | BEFORE INSERT ON attendance_records |
| before_update_attendance_records | TRIGGER | 540 | BEFORE UPDATE ON attendance_records |
| v_active_alerts | VIEW | 1472 | attendance_alerts, employees, admin |
| v_active_attendance_mappings | VIEW | 1474 | attendance_concepts_mapping, concepto, tipos_planilla, situaciones |
| v_acumulados_anuales_empleado | VIEW | 1476 | acumulados_por_empleado, employees, concepto |
| v_alerts_by_type | VIEW | 1478 | attendance_alerts |
| v_attendance_detail_with_lunch | VIEW | 1480 | attendance_detail, employees, schedules |
| v_critical_alerts | VIEW | 1482 | attendance_alerts, employees |
| v_duplicate_records | VIEW | 1484 | attendance_records, employees |
| v_employees_legal_risk | VIEW | 1486 | employees, payroll_attendance_summary |
| v_employee_alert_stats | VIEW | 1488 | employees, attendance_alerts |
| v_incomplete_attendance_records | VIEW | 1490 | attendance_records, employees |
| v_overtime_approvals_with_employees | VIEW | 1492 | overtime_approvals, employees, admin |
| v_overtime_approval_stats | VIEW | 1494 | attendance_calculations, admin |
| v_overtime_pending_approval | VIEW | 1496 | attendance_calculations, employees |
| v_payroll_attendance_overview | VIEW | 1498 | planilla_cabecera, payroll_attendance_summary |
| v_records_stats_by_date | VIEW | 1500 | attendance_records |
| v_unprocessed_records | VIEW | 1502 | attendance_records, employees, attendance_devices |
| v_xiii_mes_empleados | VIEW | 1504 | acumulados_por_empleado, employees, concepto |

Sin funciones almacenadas, eventos, CHECK ni particiones visibles. El catálogo del servidor queda por verificar.

## Perfiles de columnas

Orden declarado, ! obligatorio, ? anulable, AI autoincremento. Sin signo igual significa sin DEFAULT explícito. L reserva un literal, NULL conserva el predeterminado explícito, enum[n] cuenta opciones. Se omiten valores privados, cuerpos, comentarios, contadores y nombres físicos. Los cambios relevantes se explican en la [comparación](05-comparacion-e001-e002.md).

### acumulados_por_empleado

`id int! AI` · `employee_id int!` · `concepto_id int!` · `planilla_id int!` · `monto decimal(10,2)!` · `mes int!` · `ano int!` · `frecuencia int!` · `tipo_concepto enum[3]!` · `tipo_acumulado varchar(50)?=NULL` · `created_at timestamp!=CURRENT_TIMESTAMP`

### acumulados_por_planilla

`id int! AI` · `employee_id int!` · `planilla_id int!` · `mes int!` · `ano int!` · `frecuencia_id int!` · `sueldos decimal(10,2)?=L` · `gastos_representacion decimal(10,2)?=L` · `otras_asignaciones decimal(10,2)?=L` · `total_asignaciones decimal(10,2)?=L` · `seguro_social decimal(10,2)?=L` · `seguro_educativo decimal(10,2)?=L` · `impuesto_renta decimal(10,2)?=L` · `desc_gastos_ss decimal(10,2)?=L` · `desc_gastos_se decimal(10,2)?=L` · `desc_gastos_isr decimal(10,2)?=L` · `otras_deducciones decimal(10,2)?=L` · `total_deducciones decimal(10,2)?=L` · `total_neto decimal(10,2)?=L` · `created_at timestamp!=CURRENT_TIMESTAMP`

### admin

`id int! AI` · `username varchar(30)!` · `password varchar(60)!` · `firstname varchar(50)!` · `lastname varchar(50)!` · `photo varchar(200)!` · `created_on date!` · `role_id int!` · `is_system_admin tinyint(1)!=L` · `status tinyint(1)?=L`

### attendance

`id int! AI` · `employee_id int!` · `date date!` · `time_in time!` · `status int!` · `time_out time!` · `num_hr double!`

### attendance_absence_log

`id int! AI` · `employee_id int!` · `absence_date date!` · `absence_type varchar(50)!=L` · `justified tinyint(1)?=L` · `justification_type varchar(50)?=NULL` · `justification_document varchar(255)?=NULL` · `justification_notes text?` · `is_working_day tinyint(1)?=L` · `day_type varchar(50)?=NULL` · `detected_at timestamp?=CURRENT_TIMESTAMP` · `detection_method varchar(50)?=L` · `resolved tinyint(1)?=L` · `resolved_at timestamp?=NULL` · `resolved_by int?=NULL` · `created_at timestamp?=CURRENT_TIMESTAMP` · `updated_at timestamp?=CURRENT_TIMESTAMP actualizable`

### attendance_alerts

`id int! AI` · `employee_id int!` · `attendance_id int?=NULL` · `calculation_id int?=NULL` · `alert_type varchar(100)!` · `severity enum[3]!=L` · `title varchar(255)!` · `message text!` · `article_reference varchar(100)?=NULL` · `metadata json?=NULL` · `date date!` · `period_start date?=NULL` · `period_end date?=NULL` · `status enum[4]!=L` · `acknowledged_by int?=NULL` · `acknowledged_at datetime?=NULL` · `resolved_at datetime?=NULL` · `notes text?` · `created_at timestamp!=CURRENT_TIMESTAMP` · `updated_at timestamp!=CURRENT_TIMESTAMP actualizable`

### attendance_api_config

`id int! AI` · `api_provider varchar(50)!=L` · `api_key varchar(255)!` · `app_id varchar(255)!` · `api_url varchar(500)!=L` · `sync_enabled tinyint(1)!=L` · `sync_interval_minutes int!=L` · `last_sync_at timestamp?=NULL` · `last_sync_status varchar(20)?=L` · `webhook_url varchar(500)?=NULL` · `webhook_secret varchar(255)?=NULL` · `config_json text?` · `created_at timestamp?=CURRENT_TIMESTAMP` · `updated_at timestamp?=CURRENT_TIMESTAMP actualizable`

### attendance_calculations

`id int! AI` · `attendance_detail_id int!` · `employee_id int!` · `date date!` · `schedule_id int?=NULL` · `time_in time?=NULL` · `time_out time?=NULL` · `scheduled_time_in time?=NULL` · `scheduled_time_out time?=NULL` · `total_hours decimal(5,2)?=L` · `regular_hours decimal(5,2)?=L` · `overtime_hours decimal(5,2)?=L` · `overtime_25_hours decimal(5,2)?=L` · `overtime_50_hours decimal(5,2)?=L` · `overtime_status enum[4]!=L` · `overtime_approved_by int?=NULL` · `overtime_approved_at timestamp?=NULL` · `overtime_rejection_reason varchar(500)?=NULL` · `overtime_notes text?` · `night_hours decimal(5,2)?=L` · `holiday_hours decimal(5,2)?=L` · `tardiness_minutes int?=L` · `is_late tinyint(1)?=L` · `early_departure_minutes int?=L` · `is_absent tinyint(1)?=L` · `absence_type varchar(50)?=NULL` · `is_working_day tinyint(1)?=L` · `is_holiday tinyint(1)?=L` · `is_weekend tinyint(1)?=L` · `day_type varchar(50)?=NULL` · `lunch_time_minutes int?=L` · `is_perfect_attendance tinyint(1)?=L` · `punctuality_score decimal(5,2)?=NULL` · `notes text?` · `calculation_details json?=NULL` · `calculation_version varchar(20)?=L` · `calculated_at timestamp?=CURRENT_TIMESTAMP` · `recalculated_at timestamp?=NULL` · `created_at timestamp?=CURRENT_TIMESTAMP` · `updated_at timestamp?=CURRENT_TIMESTAMP actualizable`

### attendance_concepts_mapping

`id int! AI` · `mapping_name varchar(100)!` · `mapping_type enum[10]!` · `concepto_id int!` · `formula_multiplicador varchar(255)?=NULL` · `valor_fijo decimal(10,2)?=NULL` · `usar_referencia_valor tinyint(1)?=L` · `tipo_planilla_id int?=NULL` · `situacion_id int?=NULL` · `requiere_aprobacion tinyint(1)?=L` · `descripcion text?` · `notas text?` · `is_active tinyint(1)?=L` · `priority int?=L` · `created_by int?=NULL` · `created_at timestamp!=CURRENT_TIMESTAMP` · `updated_at timestamp!=CURRENT_TIMESTAMP actualizable`

### attendance_detail

`id int! AI` · `header_id int!` · `employee_id int!` · `schedule_id int?=NULL` · `time_in time?=NULL` · `time_out time?=NULL` · `lunch_out datetime?=NULL` · `lunch_in datetime?=NULL` · `scheduled_lunch_out time?=NULL` · `scheduled_lunch_in time?=NULL` · `lunch_duration_minutes int?=L` · `lunch_exceeded_minutes int?=L` · `scheduled_time_in time?=NULL` · `scheduled_time_out time?=NULL` · `device_id int?=NULL` · `external_id varchar(100)?=NULL` · `tardiness_minutes int?=L` · `is_late tinyint(1)?=L` · `early_departure_minutes int?=L` · `hours_worked decimal(5,2)?=L` · `status enum[5]?=L` · `justification_type enum[4]?=NULL` · `justification_notes text?` · `justification_document varchar(255)?=NULL` · `notes text?` · `created_at timestamp?=CURRENT_TIMESTAMP` · `updated_at timestamp?=CURRENT_TIMESTAMP actualizable`

### attendance_devices

`id int! AI` · `device_code varchar(50)!` · `device_name varchar(100)!` · `device_type enum[4]?=L` · `location varchar(100)?=NULL` · `is_active tinyint(1)?=L` · `config_json text?` · `api_url varchar(255)?=NULL` · `api_key varchar(255)?=NULL` · `file_format varchar(50)?=NULL` · `delimiter varchar(10)?=L` · `date_format varchar(20)?=L` · `time_format varchar(20)?=L` · `column_mapping text?` · `created_at timestamp?=CURRENT_TIMESTAMP` · `updated_at timestamp?=CURRENT_TIMESTAMP actualizable` · `created_by int?=NULL`

### attendance_file_imports

`id int! AI` · `device_id int!` · `filename varchar(255)!` · `file_path varchar(500)?=NULL` · `file_size int?=NULL` · `total_lines int?=L` · `successful_imports int?=L` · `failed_imports int?=L` · `skipped_lines int?=L` · `date_from date?=NULL` · `date_to date?=NULL` · `status enum[5]?=L` · `error_log text?` · `success_log text?` · `processing_started_at timestamp?=NULL` · `processing_completed_at timestamp?=NULL` · `processing_duration int?=NULL` · `imported_at timestamp?=CURRENT_TIMESTAMP` · `imported_by int?=NULL`

### attendance_header

`id int! AI` · `attendance_date date!` · `device_id int?=NULL` · `total_records int?=L` · `total_employees int?=L` · `total_on_time int?=L` · `total_late int?=L` · `total_absent int?=L` · `is_processed tinyint(1)?=L` · `processed_at timestamp?=NULL` · `processed_by int?=NULL` · `sync_batch_id varchar(100)?=NULL` · `synced_from enum[3]?=L` · `file_import_id int?=NULL` · `notes text?` · `created_at timestamp?=CURRENT_TIMESTAMP` · `updated_at timestamp?=CURRENT_TIMESTAMP actualizable`

### attendance_raw_data

`id int! AI` · `external_id varchar(100)?=NULL` · `api_provider varchar(50)!=L` · `entity_type varchar(50)!` · `raw_json text!` · `processed tinyint(1)!=L` · `processed_at timestamp?=NULL` · `processing_error text?` · `received_at timestamp?=CURRENT_TIMESTAMP` · `sync_batch_id int?=NULL`

### attendance_records

`id int! AI` · `raw_data_id int?=NULL` · `external_id varchar(100)?=NULL` · `employee_id int!` · `timestamp datetime!` · `punch_date date!` · `punch_time time!` · `punch_type enum[2]!` · `device_id int?=NULL` · `device_serial varchar(100)?=NULL` · `source enum[3]?=L` · `is_processed tinyint(1)?=L` · `processed_at timestamp?=NULL` · `detail_id int?=NULL` · `is_duplicate tinyint(1)?=L` · `duplicate_of int?=NULL` · `record_hash varchar(64)?=NULL` · `metadata json?=NULL` · `notes text?` · `created_at timestamp?=CURRENT_TIMESTAMP` · `updated_at timestamp?=CURRENT_TIMESTAMP actualizable`

### attendance_sync_log

`id int! AI` · `sync_type varchar(50)!` · `start_time timestamp!` · `end_time timestamp?=NULL` · `duration_seconds int?=NULL` · `records_fetched int?=L` · `records_inserted int?=L` · `records_updated int?=L` · `records_skipped int?=L` · `errors_count int?=L` · `error_details text?` · `status varchar(20)!=L` · `status_message text?` · `triggered_by varchar(100)?=NULL` · `api_provider varchar(50)?=L` · `filters_json text?` · `created_at timestamp?=CURRENT_TIMESTAMP`

### business_calendar

`id int! AI` · `date_value date!` · `day_type enum[5]!=L` · `status enum[4]!=L` · `is_paid_holiday tinyint(1)!=L` · `description varchar(255)?=NULL` · `is_weekend tinyint(1)?=L` · `year_value year!` · `month_value tinyint!` · `day_of_week tinyint!` · `created_at timestamp?=CURRENT_TIMESTAMP` · `updated_at timestamp?=CURRENT_TIMESTAMP actualizable`

### calendar_sync_log

`id bigint UNSIGNED! AI` · `sync_type enum[3]!=L` · `start_time datetime!` · `end_time datetime?=NULL` · `duration_seconds int UNSIGNED?=NULL` · `status enum[4]!=L` · `status_message text?` · `triggered_by varchar(100)?=NULL` · `records_fetched int UNSIGNED!=L` · `records_inserted int UNSIGNED!=L` · `records_updated int UNSIGNED!=L` · `records_skipped int UNSIGNED!=L` · `records_deleted int UNSIGNED!=L` · `errors_count int UNSIGNED!=L` · `error_details json?=NULL` · `options_json json?=NULL` · `created_at timestamp!=CURRENT_TIMESTAMP`

### cargos

`id int! AI` · `codigo varchar(20)!` · `nombre varchar(100)!` · `descripcion varchar(500)?=NULL` · `departamento_id int?=NULL` · `activo tinyint(1)!=L` · `created_at timestamp!=CURRENT_TIMESTAMP` · `updated_at timestamp!=CURRENT_TIMESTAMP actualizable`

### cashadvance

`id int! AI` · `date_advance date!` · `employee_id varchar(15)!` · `amount double!`

### companies

`id int! AI` · `company_name varchar(255)!` · `ruc varchar(50)!` · `legal_representative varchar(255)!` · `address varchar(255)!` · `phone varchar(20)!` · `email varchar(100)!` · `mail_host varchar(255)?=NULL` · `mail_port int?=L` · `mail_username varchar(255)?=NULL` · `mail_password varchar(255)?=NULL` · `mail_encryption varchar(10)?=L` · `mail_from_address varchar(255)?=NULL` · `mail_from_name varchar(255)?=NULL` · `currency_symbol varchar(10)?=L` · `currency_code varchar(3)?=L` · `logo_path varchar(255)?=NULL` · `tipo_institucion enum[2]?=L` · `jefe_recursos_humanos varchar(255)?=NULL` · `cargo_jefe_rrhh varchar(255)?=L` · `elaborado_por varchar(255)?=NULL` · `cargo_elaborador varchar(255)?=L` · `firma_director_planilla varchar(255)?=NULL` · `cargo_director_planilla varchar(255)?=L` · `firma_contador_planilla varchar(255)?=NULL` · `cargo_contador_planilla varchar(255)?=L` · `logo_empresa varchar(255)?=NULL` · `logo_izquierdo_reportes varchar(255)?=NULL` · `logo_derecho_reportes varchar(255)?=NULL`

### concepto

`id int! AI` · `concepto varchar(255)?=NULL` · `descripcion varchar(255)?=NULL` · `cuenta_contable varchar(255)?=NULL` · `tipo_concepto varchar(255)?=NULL` · `unidad varchar(255)?=NULL` · `tipos_planilla varchar(255)?=NULL` · `frecuencias varchar(255)?=NULL` · `situaciones varchar(255)?=NULL` · `formula text?` · `creditor_id int?=NULL` · `valor_fijo decimal(10,2)?=NULL` · `imprime_detalles int?=NULL` · `prorratea int?=NULL` · `modifica_valor int?=NULL` · `valor_referencia int?=NULL` · `monto_calculo int?=NULL` · `monto_cero int?=NULL` · `incluir_reporte tinyint(1)?=L` · `categoria_reporte enum[6]?=L` · `orden_reporte int?=L`

### conceptos_acumulados

`id int! AI` · `concepto_id int!` · `tipo_acumulado_id int!` · `factor_acumulacion decimal(8,4)?=L` · `observaciones text?` · `created_at timestamp?=CURRENT_TIMESTAMP` · `updated_at timestamp?=CURRENT_TIMESTAMP actualizable`

### concepto_frecuencias

`id int! AI` · `concepto_id int!` · `frecuencia_id int!` · `created_at timestamp!=CURRENT_TIMESTAMP`

### concepto_situaciones

`id int! AI` · `concepto_id int!` · `situacion_id int!` · `created_at timestamp!=CURRENT_TIMESTAMP`

### concepto_tipos_planilla

`id int! AI` · `concepto_id int!` · `tipo_planilla_id int!` · `created_at timestamp!=CURRENT_TIMESTAMP`

### creditors

`id int! AI` · `description varchar(100)!` · `amount double!` · `creditor_id varchar(11)!` · `tipo varchar(20)?=L` · `activo tinyint(1)?=L` · `observaciones text?` · `created_at timestamp!=CURRENT_TIMESTAMP` · `updated_at timestamp!=CURRENT_TIMESTAMP actualizable` · `employee_id varchar(11)!`

### creditors_table

`id int! AI` · `creditor_id varchar(12)!` · `description text?`

### cuentas_contables

`id int! AI` · `codigo varchar(20)!` · `nombre varchar(100)!` · `descripcion varchar(500)?=NULL` · `activo tinyint(1)!=L` · `created_at timestamp!=CURRENT_TIMESTAMP` · `updated_at timestamp!=CURRENT_TIMESTAMP actualizable` · `partida varchar(255)?=NULL`

### deductions

`id int! AI` · `employee_id varchar(12)!` · `creditor_id int!` · `description varchar(255)!` · `amount decimal(10,2)!`

### empleados_acumulados_historicos

`id int! AI` · `empleado_id int!` · `tipo_acumulado_id int!` · `periodo_inicio date!` · `periodo_fin date!` · `total_acumulado decimal(10,2)?=L` · `total_conceptos_incluidos int?=L` · `ultima_planilla_id int?=NULL` · `fecha_actualizacion timestamp?=CURRENT_TIMESTAMP actualizable` · `created_at timestamp?=CURRENT_TIMESTAMP` · `updated_at timestamp?=CURRENT_TIMESTAMP actualizable`

### employees

`id int! AI` · `employee_id varchar(15)!` · `firstname varchar(50)!` · `lastname varchar(50)!` · `address text!` · `birthdate date!` · `fecha_ingreso date?=NULL` · `contact_info varchar(100)!` · `email varchar(255)!=L` · `marca_asistencia tinyint(1)!=L` · `permite_horas_extras tinyint(1)!=L` · `tiene_bono_asistencia tinyint(1)?=L` · `gender varchar(10)!` · `schedule_id int!` · `photo varchar(200)!` · `created_on date!` · `id_partida int?=NULL` · `id_cargo int?=NULL` · `id_funcion int?=NULL` · `position_id int?=NULL` · `organigrama_path varchar(255)?=NULL` · `document_id varchar(31)?=NULL` · `clave_seguro_social varchar(20)?=NULL` · `situacion_id int?=NULL` · `tipo_planilla_id varchar(255)?=NULL` · `sueldo_individual decimal(10,2)?=NULL` · `tarifa_hora decimal(10,4)?=L` · `cargo_id int?=NULL` · `partida_id int?=NULL` · `partida_presupuestaria_id int?=NULL` · `funcion_id int?=NULL` · `departamento_id int?=NULL` · `gastos_representacion decimal(10,2)?=L` · `tipo_contrato enum[4]?=L` · `fecha_inicio_contrato date?=NULL` · `fecha_vencimiento_contrato date?=NULL` · `numero_contrato varchar(50)?=NULL` · `forma_pago enum[3]?=L` · `banco varchar(100)?=NULL` · `numero_cuenta varchar(50)?=NULL` · `tipo_cuenta enum[2]?=NULL` · `fecha_terminacion date?=NULL` · `motivo_terminacion varchar(255)?=NULL` · `organigrama_id int?=NULL`

### employee_additional_fields

`id int! AI` · `codigo varchar(50)!` · `etiqueta varchar(100)!` · `descripcion varchar(255)?=NULL` · `tipo_dato enum[4]!=L` · `valor_defecto varchar(255)?=NULL` · `orden int?=L` · `activo tinyint(1)?=L` · `created_at timestamp?=CURRENT_TIMESTAMP` · `updated_at timestamp?=CURRENT_TIMESTAMP actualizable`

### employee_additional_field_values

`id int! AI` · `employee_id int!` · `field_id int!` · `valor text?` · `created_at timestamp?=CURRENT_TIMESTAMP` · `updated_at timestamp?=CURRENT_TIMESTAMP actualizable`

### employee_daily_schedules

`id int! AI` · `employee_id int!` · `date date!` · `schedule_id int!` · `created_at timestamp?=CURRENT_TIMESTAMP` · `updated_at timestamp?=CURRENT_TIMESTAMP actualizable`

### employee_files

`id int! AI` · `employee_id int!` · `type_id int!` · `subtype_id int!` · `document_date date!` · `document_year smallint UNSIGNED?=NULL` · `document_sequence int UNSIGNED?=NULL` · `document_number varchar(120)?=NULL` · `observations text?` · `extra_fields json?=NULL` · `created_at timestamp?=CURRENT_TIMESTAMP` · `updated_at timestamp?=CURRENT_TIMESTAMP actualizable`

### employee_file_attachments

`id int! AI` · `employee_file_id int!` · `label varchar(120)?=NULL` · `file_path varchar(255)!` · `original_name varchar(255)!` · `mime_type varchar(120)!` · `file_size int!=L` · `created_at timestamp?=CURRENT_TIMESTAMP`

### employee_file_subtypes

`id int! AI` · `type_id int!` · `name varchar(120)!` · `status tinyint(1)!=L` · `created_at timestamp?=CURRENT_TIMESTAMP` · `updated_at timestamp?=CURRENT_TIMESTAMP actualizable`

### employee_file_types

`id int! AI` · `name varchar(120)!` · `status tinyint(1)!=L` · `created_at timestamp?=CURRENT_TIMESTAMP` · `updated_at timestamp?=CURRENT_TIMESTAMP actualizable`

### employee_manual_concepts

`id int UNSIGNED! AI` · `employee_id int!` · `concepto_id int!` · `tipo_planilla_id int?=NULL` · `frecuencia_id int?=NULL` · `unidad decimal(10,2)?=L` · `hora decimal(10,2)?=NULL` · `monto_fijo decimal(10,2)?=NULL` · `observaciones text?` · `fecha_inicio date!` · `fecha_fin date?=NULL` · `aplica_una_vez tinyint(1)?=L` · `estado enum[3]?=L` · `planilla_id int?=NULL` · `fecha_aplicacion datetime?=NULL` · `created_by int UNSIGNED?=NULL` · `created_at timestamp?=CURRENT_TIMESTAMP` · `updated_at timestamp?=CURRENT_TIMESTAMP actualizable`

### employee_payroll_salaries

`id int! AI` · `employee_id int!` · `tipo_planilla_id int!` · `sueldo_base decimal(10,2)!=L` · `gastos_representacion decimal(10,2)?=L` · `tarifa_hora decimal(10,4)?=L` · `fecha_inicio date!` · `fecha_fin date?=NULL` · `is_active tinyint(1)!=L` · `created_at timestamp?=CURRENT_TIMESTAMP` · `updated_at timestamp?=CURRENT_TIMESTAMP actualizable` · `created_by int?=NULL` · `updated_by int?=NULL` · `notes text?`

### employee_terminations

`id int! AI` · `employee_id int!` · `termination_date date!` · `termination_type enum[4]!` · `notice_period_days int?=L` · `reason text?` · `liquidation_payroll_id int?=NULL` · `years_worked decimal(6,2)!=L` · `months_worked_current_year int?=L` · `accumulated_vacations decimal(8,2)?=L` · `status enum[5]?=L` · `approved_by int?=NULL` · `approved_at timestamp?=NULL` · `created_at timestamp?=CURRENT_TIMESTAMP` · `updated_at timestamp?=CURRENT_TIMESTAMP actualizable` · `cancelled_at timestamp?=NULL` · `cancelled_by int?=NULL` · `cancel_reason text?` · `previous_status enum[4]?=NULL` · `needs_recalculation tinyint(1)?=L`

### frecuencias

`id int! AI` · `codigo varchar(20)!` · `nombre varchar(100)!` · `descripcion text?` · `activo tinyint(1)?=L` · `created_at timestamp!=CURRENT_TIMESTAMP` · `updated_at timestamp!=CURRENT_TIMESTAMP actualizable`

### funciones

`id int! AI` · `codigo varchar(20)!` · `nombre varchar(100)!` · `descripcion varchar(500)?=NULL` · `cargo_id int?=NULL` · `activo tinyint(1)!=L` · `created_at timestamp!=CURRENT_TIMESTAMP` · `updated_at timestamp!=CURRENT_TIMESTAMP actualizable`

### liquidation_calculations

`id int! AI` · `termination_id int!` · `concept_id int?=NULL` · `concept_code varchar(50)!` · `concept_description varchar(200)!` · `calculation_base decimal(12,2)!=L` · `years_worked decimal(6,2)!=L` · `weeks_entitled decimal(6,2)!=L` · `days_entitled decimal(6,2)!=L` · `calculated_amount decimal(12,2)!=L` · `formula_used text?` · `notes text?` · `created_at timestamp?=CURRENT_TIMESTAMP` · `updated_at timestamp?=CURRENT_TIMESTAMP actualizable`

### liquidation_config

`id int! AI` · `parameter_name varchar(100)!` · `parameter_value text!` · `description text?` · `data_type enum[4]?=L` · `category varchar(50)?=L` · `created_at timestamp?=CURRENT_TIMESTAMP` · `updated_at timestamp?=CURRENT_TIMESTAMP actualizable`

### liquidation_history

`id int! AI` · `termination_id int!` · `action varchar(50)!` · `description text!` · `user_id int!` · `ip_address varchar(45)?=NULL` · `user_agent text?` · `created_at timestamp?=CURRENT_TIMESTAMP`

### loans

`id int! AI` · `employee_id int!` · `creditor_id int?=NULL` · `loan_type varchar(100)!` · `frequency enum[3]!` · `allow_december tinyint(1)!=L` · `total_amount decimal(12,2)!` · `installments_count int!` · `start_date date!` · `status enum[3]!=L` · `created_at timestamp?=CURRENT_TIMESTAMP`

### loan_installments

`id int! AI` · `loan_id int!` · `installment_number int!` · `amount decimal(12,2)!` · `due_date date!` · `status enum[3]!=L` · `planilla_id int?=NULL` · `paid_date date?=NULL` · `created_at timestamp?=CURRENT_TIMESTAMP`

### menu_items

`id int! AI` · `name varchar(100)!` · `url varchar(255)!`

### migrations_history

`id int! AI` · `filename varchar(255)!` · `executed_at timestamp?=CURRENT_TIMESTAMP` · `version varchar(20)?=NULL` · `checksum varchar(32)?=NULL` · `batch int?=NULL` · `execution_time_ms int?=NULL` · `status enum[4]?=L` · `error_message text?` · `executed_by varchar(100)?=NULL` · `migration_type enum[4]?=L`

### organigrama

`id int! AI` · `descripcion varchar(255)!` · `id_padre int?=NULL` · `path varchar(500)?=NULL` · `nivel_jerarquico int?=L` · `created_at timestamp?=CURRENT_TIMESTAMP` · `updated_at timestamp?=CURRENT_TIMESTAMP actualizable`

### overtime

`id int! AI` · `employee_id varchar(15)!` · `hours double!` · `rate double!` · `date_overtime date!`

### overtime_approvals

`id bigint UNSIGNED! AI` · `employee_id int!` · `approver_id int?=NULL` · `period_start date!` · `period_end date!` · `total_overtime_25 decimal(10,2)!=L` · `total_overtime_50 decimal(10,2)!=L` · `total_hours decimal(10,2)!=L` · `hourly_rate decimal(10,2)!=L` · `total_amount decimal(10,2)!=L` · `status enum[5]!=L` · `approval_level tinyint UNSIGNED!=L` · `rejection_reason text?` · `comments text?` · `approved_at datetime?=NULL` · `created_at timestamp!=CURRENT_TIMESTAMP` · `updated_at timestamp!=CURRENT_TIMESTAMP actualizable`

### overtime_approval_history

`id bigint UNSIGNED! AI` · `approval_id bigint UNSIGNED!` · `user_id int!` · `action enum[8]!` · `previous_status enum[5]?=NULL` · `new_status enum[5]!` · `comments text?` · `ip_address varchar(45)?=NULL` · `user_agent varchar(255)?=NULL` · `created_at timestamp!=CURRENT_TIMESTAMP`

### partidas_presupuestarias

`id int! AI` · `codigo varchar(20)!` · `nombre varchar(100)!` · `descripcion varchar(500)?=NULL` · `activo tinyint(1)!=L` · `created_at timestamp!=CURRENT_TIMESTAMP` · `updated_at timestamp!=CURRENT_TIMESTAMP actualizable`

### payroll_attendance_details

`id int! AI` · `summary_id int!` · `attendance_id int?=NULL` · `calculation_id int?=NULL` · `attendance_date date!` · `day_of_week varchar(20)?=NULL` · `day_type enum[5]?=L` · `time_in time?=NULL` · `time_out time?=NULL` · `scheduled_in time?=NULL` · `scheduled_out time?=NULL` · `hours_worked decimal(5,2)?=L` · `overtime_hours decimal(5,2)?=L` · `night_hours decimal(5,2)?=L` · `tardiness_minutes int?=L` · `early_departure_minutes int?=L` · `lunch_time_minutes int?=L` · `status enum[6]?=L` · `is_perfect_attendance tinyint(1)?=L` · `concepts_applied json?=NULL` · `notes text?` · `created_at timestamp?=CURRENT_TIMESTAMP` · `updated_at timestamp?=CURRENT_TIMESTAMP actualizable`

### payroll_attendance_summary

`id int! AI` · `planilla_cabecera_id int!` · `employee_id int!` · `period_start date!` · `period_end date!` · `total_hours_worked decimal(10,2)?=L` · `regular_hours decimal(10,2)?=L` · `overtime_hours_25 decimal(10,2)?=L` · `overtime_hours_50 decimal(10,2)?=L` · `night_hours decimal(10,2)?=L` · `holiday_hours decimal(10,2)?=L` · `sunday_hours decimal(10,2)?=L` · `total_days_worked int?=L` · `total_absences int?=L` · `justified_absences int?=L` · `unjustified_absences int?=L` · `pending_absences int?=L` · `perfect_attendance_days int?=L` · `total_tardiness_minutes int?=L` · `tardiness_count int?=L` · `early_departures_count int?=L` · `punctuality_score decimal(5,2)?=L` · `total_lunch_time_minutes int?=L` · `lunch_violations int?=L` · `total_regular_pay decimal(10,2)?=L` · `total_overtime_pay decimal(10,2)?=L` · `total_night_pay decimal(10,2)?=L` · `total_holiday_pay decimal(10,2)?=L` · `total_deductions decimal(10,2)?=L` · `total_bonuses decimal(10,2)?=L` · `net_attendance_pay decimal(10,2)?=L` · `legal_compliant tinyint(1)?=L` · `legal_violations_count int?=L` · `legal_warnings_count int?=L` · `legal_risk_level enum[5]?=L` · `legal_compliance_notes text?` · `alerts_generated int?=L` · `critical_alerts int?=L` · `pending_alerts int?=L` · `processing_status enum[4]?=L` · `error_message text?` · `metadata json?=NULL` · `processed_by int?=NULL` · `processed_at timestamp?=NULL` · `created_at timestamp?=CURRENT_TIMESTAMP` · `updated_at timestamp?=CURRENT_TIMESTAMP actualizable`

### planillas_acumulados_consolidados

`id int! AI` · `planilla_id int!` · `tipo_acumulado_id int!` · `empleado_id int!` · `concepto_id int!` · `monto_concepto decimal(10,2)!` · `factor_acumulacion decimal(8,4)?=L` · `monto_acumulado decimal(10,2)!` · `periodo_inicio date!` · `periodo_fin date!` · `created_at timestamp?=CURRENT_TIMESTAMP`

### planilla_auditoria

`id int! AI` · `planilla_id int!` · `estado_anterior varchar(20)!` · `estado_nuevo varchar(20)!` · `usuario varchar(100)!` · `fecha_cambio timestamp?=CURRENT_TIMESTAMP` · `motivo text?` · `acumulados_afectados int?=L`

### planilla_cabecera

`id int! AI` · `descripcion varchar(100)!` · `tipo_planilla_id int?=NULL` · `frecuencia_id int?=NULL` · `fecha date!` · `estado enum[3]?=L` · `created_at timestamp!=CURRENT_TIMESTAMP` · `fecha_desde date?=NULL` · `fecha_hasta date?=NULL` · `fecha_reapertura timestamp?=NULL` · `usuario_reapertura varchar(100)?=NULL` · `motivo_reapertura text?` · `fecha_cierre timestamp?=NULL` · `usuario_cierre varchar(100)?=NULL` · `acumulados_generados tinyint(1)?=L`

### planilla_detalle

`id int! AI` · `planilla_cabecera_id int!` · `employee_id int!` · `concepto_id int!` · `monto decimal(10,2)!` · `tipo enum[3]!` · `departamento_id int?=NULL` · `organigrama_path varchar(255)?=NULL` · `position_id int?=NULL` · `schedule_id int?=NULL` · `firstname varchar(50)!` · `lastname varchar(50)!` · `fecha_transaccion timestamp!=CURRENT_TIMESTAMP` · `valores_editados_manual text?` · `conceptos_editados_manual text?` · `cargo_id int?=NULL` · `funcion_id int?=NULL` · `partida_id int?=NULL` · `unidad varchar(50)?=NULL`

### posiciones

`id int! AI` · `codigo varchar(255)!` · `id_cargo int?=NULL` · `id_funcion int?=NULL` · `id_partida int?=NULL` · `sueldo decimal(10,2)?=NULL`

### position

`id int! AI` · `description varchar(150)!` · `rate double!`

### roles

`id int! AI` · `name varchar(50)!` · `description text?` · `status tinyint(1)?=L` · `created_at timestamp!=CURRENT_TIMESTAMP`

### role_permissions

`role_id int!` · `menu_id int!` · `read_perm tinyint(1)?=L` · `write_perm tinyint(1)?=L` · `delete_perm tinyint(1)?=L`

### route_permissions

`id int! AI` · `route varchar(255)!` · `menu_id int!` · `permission_type enum[3]?=L` · `description varchar(255)?=NULL` · `created_at timestamp!=CURRENT_TIMESTAMP`

### schedules

`id int! AI` · `codigo varchar(20)!` · `nombre varchar(100)!` · `descripcion varchar(500)?=NULL` · `time_in time!` · `time_out time!` · `salida_almuerzo time?=NULL` · `entrada_almuerzo time?=NULL` · `lunch_flexible tinyint(1)!=L` · `lunch_flexible_minutes smallint UNSIGNED!=L` · `time_in_tolerance_before smallint UNSIGNED!=L` · `time_in_tolerance_after smallint UNSIGNED!=L` · `time_out_tolerance_before smallint UNSIGNED!=L` · `time_out_tolerance_after smallint UNSIGNED!=L` · `lunch_out_tolerance_before smallint UNSIGNED!=L` · `lunch_out_tolerance_after smallint UNSIGNED!=L` · `lunch_in_tolerance_before smallint UNSIGNED!=L` · `lunch_in_tolerance_after smallint UNSIGNED!=L` · `activo tinyint(1)!=L` · `created_at timestamp!=CURRENT_TIMESTAMP` · `updated_at timestamp!=CURRENT_TIMESTAMP actualizable`

### situaciones

`id int! AI` · `codigo varchar(20)!` · `nombre varchar(100)!` · `descripcion text?` · `activo tinyint(1)?=L` · `created_at timestamp!=CURRENT_TIMESTAMP` · `updated_at timestamp!=CURRENT_TIMESTAMP actualizable`

### system_logs

`id int! AI` · `user_id int?=NULL` · `action varchar(100)!` · `table_affected varchar(100)?=NULL` · `record_id int?=NULL` · `description text?` · `additional_data json?=NULL` · `ip_address varchar(45)?=NULL` · `user_agent text?` · `created_at timestamp?=CURRENT_TIMESTAMP`

### temp_planilla_detalle

`id int!=L` · `planilla_cabecera_id int!` · `employee_id int!` · `concepto_id int!` · `monto decimal(10,2)!` · `tipo enum[3]!` · `organigrama_id int?=NULL` · `organigrama_path varchar(255)?=NULL` · `position_id int?=NULL` · `schedule_id int?=NULL` · `firstname varchar(50)!` · `lastname varchar(50)!` · `fecha_transaccion timestamp!=CURRENT_TIMESTAMP` · `valores_editados_manual text?` · `conceptos_editados_manual text?` · `cargo_id int?=NULL` · `funcion_id int?=NULL` · `partida_id int?=NULL` · `referencia_valor decimal(10,2)?=NULL`

### tipos_acumulados

`id int! AI` · `codigo varchar(50)!` · `descripcion varchar(200)!` · `periodicidad enum[3]!=L` · `reinicia_automaticamente tinyint(1)!=L` · `activo tinyint(1)!=L` · `observaciones text?` · `created_at timestamp?=CURRENT_TIMESTAMP` · `updated_at timestamp?=CURRENT_TIMESTAMP actualizable` · `fecha_inicio_periodo date?=NULL` · `fecha_fin_periodo date?=NULL`

### tipos_planilla

`id int! AI` · `codigo varchar(20)!` · `nombre varchar(100)!` · `descripcion text?` · `activo tinyint(1)?=L` · `created_at timestamp!=CURRENT_TIMESTAMP` · `updated_at timestamp!=CURRENT_TIMESTAMP actualizable`

### vacation_annual_balances

`id int! AI` · `employee_id int!` · `year int!` · `dias_vacaciones_anuales int?=L` · `dias_pagados_year decimal(6,2)?=L` · `dias_disfrutados_year decimal(6,2)?=L` · `saldo_disponible_year decimal(6,2)?=L` · `created_at timestamp?=CURRENT_TIMESTAMP` · `updated_at timestamp?=CURRENT_TIMESTAMP actualizable`

### vacation_calculations

`id int! AI` · `vacation_request_id int!` · `calculation_type varchar(50)!` · `calculation_base decimal(12,2)!` · `days_calculated decimal(6,2)!` · `amount_calculated decimal(12,2)!=L` · `formula_used text?` · `period_start date?=NULL` · `period_end date?=NULL` · `created_at timestamp?=CURRENT_TIMESTAMP`

### vacation_calendar

`id int! AI` · `date date!` · `day_type enum[3]!` · `description varchar(255)!` · `is_recurring tinyint(1)?=L` · `created_at timestamp?=CURRENT_TIMESTAMP`

### vacation_policies

`id int! AI` · `policy_name varchar(100)!` · `description text?` · `days_per_year int!=L` · `minimum_months int!=L` · `max_accumulated_days int?=L` · `advance_notice_days int?=L` · `min_consecutive_days int?=L` · `allow_fractional_days tinyint(1)?=L` · `compensation_allowed tinyint(1)?=L` · `is_default tinyint(1)?=L` · `active tinyint(1)?=L` · `created_at timestamp?=CURRENT_TIMESTAMP` · `updated_at timestamp?=CURRENT_TIMESTAMP actualizable`

### vacation_requests

`id int! AI` · `employee_id int!` · `request_date date!=(curdate())` · `start_date date!` · `end_date date!` · `total_days int!` · `business_days int!` · `vacation_type enum[4]!=L` · `status enum[5]?=L` · `approved_by int?=NULL` · `approved_at timestamp?=NULL` · `rejection_reason text?` · `comments text?` · `years_worked decimal(6,2)!=L` · `months_worked_current_year int?=L` · `accumulated_days decimal(8,2)?=L` · `available_days decimal(8,2)?=L` · `remaining_days decimal(8,2)?=L` · `daily_salary decimal(12,2)?=L` · `compensation_amount decimal(12,2)?=L` · `payroll_id int?=NULL` · `dias_vacaciones_anuales int?=L` · `dias_solicitados_pagar int?=L` · `dias_solicitados_disfrute int?=L` · `ano_vacaciones int?=NULL` · `periodo_vacaciones varchar(50)?=NULL` · `dias_calculados_fechas int?=L` · `created_at timestamp?=CURRENT_TIMESTAMP` · `updated_at timestamp?=CURRENT_TIMESTAMP actualizable`
