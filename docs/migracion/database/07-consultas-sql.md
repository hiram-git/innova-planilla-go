# Consultas y precisión

[README](README.md) · [06-migraciones](06-migraciones.md) · [10-riesgos-bd](10-riesgos-bd.md)

## Precisión monetaria

| Tramo | Evidencia | Resultado de la inspección |
|---|---|---|
| Valor del empleado | P385:73–99,1217–1227 | La fuente puede ser posición, salario por tipo o salario individual. Hay conversiones a float y selección por fecha actual |
| Cálculo | P386:563–589,605–642 y P342:321,337,408 | El evaluador y las asignaciones intermedias usan float. floatval interpreta montos fijos. Existen retornos a cero al capturar errores |
| Detalle | P342:375,448 frente a S009:1510,1801 | Ambas inserciones redondean con round a cuatro posiciones. Tanto detalle como copia declaran DECIMAL(10,2). Es posible que dos resultados distintos a cuatro decimales terminen con el mismo valor persistido |
| Tarifas | S086 y S092:6–13 | La migración de precisión modifica tarifa_hora en employees y employee_payroll_salaries a DECIMAL(10,4). No demuestra una modificación de planilla_detalle.monto |
| Acumulación | S009:24,53,855,1538 y P343:220–232 | Se multiplica por factor DECIMAL(8,4) y existen destinos DECIMAL(10,2). Hay variantes DECIMAL(15,4) en históricos o consolidados. Comprobar redondeo individual antes de sumar |
| Cuotas | S093:8,20 y P259:1753 | Total y cuota DECIMAL(12,2). La regeneración convierte el importe mediante floatval |
| Aproximados | S009:688,875,1291,1588 | DOUBLE en anticipos, acreedores, horas o tarifas. No se identificó columna FLOAT explícita entre los tipos extraídos. PHP sí utiliza float |
| SQL agregado | P331:420–424 y S086:21,27 | ROUND en reportes salariales y en cálculo de tarifa. Separar presentación, cálculo intermedio y persistencia |

**Pendiente.** Conservar todas las precisiones observadas. En B verificar tipo y escala reales, modo SQL, expresiones generadas y triggers. Para futuras pruebas sintéticas considerar empates positivos y negativos, importes repetidos, límites de precisión y diferencia entre sumar líneas redondeadas y redondear el total. No se propone reducir precisión.

## Dependencias de consulta

P342:163–198,224–252,1080–1158 combina listas, JOIN y filtros de elegibilidad. P343:257–345 agrupa y clasifica por textos. P386:979–988 construye un período para historia sin cabecera, mientras que para planillas compara intervalos. P259:1474–1486 usa otro filtro para progreso. El [mapa de relaciones](05-relaciones.md) distingue las igualdades de los vínculos de negocio implementados en PHP.

Las tablas siguientes se generaron por patrones de nombres y expresiones. Las referencias de archivo y línea se resuelven en [fuentes](06-migraciones.md). Un patrón detectado puede pertenecer a un ejemplo, adaptador o ruta histórica.

## Campos monetarios y magnitudes relacionadas

Se conservan todos los DECIMAL y DOUBLE detectados, incluidos días, horas, factores y otras medidas para evitar omitir tarifas o bases. La clasificación se infiere del nombre. El diccionario incluye indicadores y otros tipos.

| Tabla | Campo | Tipo | Interpretación tentativa | Fuentes |
|---|---|---|---|---|
| acumulados_por_empleado | monto | DECIMAL(10,2) | Importe o tarifa candidata | S009:24, S143:8, S144:16, S198:8, S199:16 |
| acumulados_por_empleado | monto_concepto | DECIMAL(10,2) | Importe o tarifa candidata | S141:42, S196:42 |
| acumulados_por_empleado | factor_acumulacion | DECIMAL(5,4) | Medida o base por validar | S141:42, S196:42 |
| acumulados_por_empleado | monto_acumulado | DECIMAL(10,2) | Importe o tarifa candidata | S141:42, S196:42 |
| acumulados_por_planilla | monto_concepto | DECIMAL(10,2) | Importe o tarifa candidata | S002:10, S152:89, P561:89 |
| acumulados_por_planilla | factor_acumulacion | DECIMAL(8,4) | Medida o base por validar | S002:10, S152:89, P561:89 |
| acumulados_por_planilla | monto_acumulado | DECIMAL(10,2) | Importe o tarifa candidata | S002:10, S152:89, P561:89 |
| acumulados_por_planilla | sueldos | DECIMAL(10,2) | Importe o tarifa candidata | S009:53, S143:39, S144:39, S198:39, S199:39 |
| acumulados_por_planilla | gastos_representacion | DECIMAL(10,2) | Importe o tarifa candidata | S009:53, S143:39, S144:39, S198:39, S199:39 |
| acumulados_por_planilla | otras_asignaciones | DECIMAL(10,2) | Importe o tarifa candidata | S009:53, S143:39, S144:39, S198:39, S199:39 |
| acumulados_por_planilla | total_asignaciones | DECIMAL(10,2) | Importe o tarifa candidata | S009:53, S143:39, S144:39, S198:39, S199:39 |
| acumulados_por_planilla | seguro_social | DECIMAL(10,2) | Importe o tarifa candidata | S009:53, S143:39, S144:39, S198:39, S199:39 |
| acumulados_por_planilla | seguro_educativo | DECIMAL(10,2) | Importe o tarifa candidata | S009:53, S143:39, S144:39, S198:39, S199:39 |
| acumulados_por_planilla | impuesto_renta | DECIMAL(10,2) | Importe o tarifa candidata | S009:53, S143:39, S144:39, S198:39, S199:39 |
| acumulados_por_planilla | desc_gastos_ss | DECIMAL(10,2) | Importe o tarifa candidata | S009:53, S143:39, S144:39, S198:39, S199:39 |
| acumulados_por_planilla | desc_gastos_se | DECIMAL(10,2) | Importe o tarifa candidata | S009:53, S143:39, S144:39, S198:39, S199:39 |
| acumulados_por_planilla | desc_gastos_isr | DECIMAL(10,2) | Importe o tarifa candidata | S009:53, S143:39, S144:39, S198:39, S199:39 |
| acumulados_por_planilla | otras_deducciones | DECIMAL(10,2) | Importe o tarifa candidata | S009:53, S143:39, S144:39, S198:39, S199:39 |
| acumulados_por_planilla | total_deducciones | DECIMAL(10,2) | Importe o tarifa candidata | S009:53, S143:39, S144:39, S198:39, S199:39 |
| acumulados_por_planilla | total_neto | DECIMAL(10,2) | Importe o tarifa candidata | S009:53, S143:39, S144:39, S198:39, S199:39 |
| attendance | hours_worked | DECIMAL(4,2) | Medida o base por validar | S005:452, S006:452, S133:428, S186:428 |
| attendance | num_hr | DOUBLE | Medida o base por validar | S007:50, S008:52, S009:112, S134:46, S190:46 |
| attendance_calculations | total_hours | DECIMAL(5,2) | Medida o base por validar | S009:244, S016:11 |
| attendance_calculations | regular_hours | DECIMAL(5,2) | Medida o base por validar | S009:244, S016:11 |
| attendance_calculations | overtime_hours | DECIMAL(5,2) | Medida o base por validar | S009:244, S016:11 |
| attendance_calculations | overtime_25_hours | DECIMAL(5,2) | Medida o base por validar | S009:244, S016:11 |
| attendance_calculations | overtime_50_hours | DECIMAL(5,2) | Medida o base por validar | S009:244, S016:11 |
| attendance_calculations | night_hours | DECIMAL(5,2) | Medida o base por validar | S009:244, S016:11 |
| attendance_calculations | holiday_hours | DECIMAL(5,2) | Medida o base por validar | S009:244, S016:11 |
| attendance_calculations | punctuality_score | DECIMAL(5,2) | Medida o base por validar | S009:244, S016:11 |
| attendance_concepts_mapping | valor_fijo | DECIMAL(10,2) | Importe o tarifa candidata | S009:309, S020:14 |
| attendance_detail | hours_worked | DECIMAL(5,2) | Medida o base por validar | S009:346, S018:90 |
| cashadvance | amount | DOUBLE | Importe o tarifa candidata | S007:78, S008:80, S009:688, S134:85, S190:85 |
| concepto | valor_fijo | DECIMAL(10,2) | Importe o tarifa candidata | S005:216, S006:261, S007:108, S008:110, S009:739, S133:237, S134:124, S186:237, S190:124 |
| conceptos_acumulados | factor_acumulacion | DECIMAL(8,4) | Medida o base por validar | S009:855, S207:48 |
| conceptos_acumulados | factor_acumulacion | DECIMAL(10,4) | Medida o base por validar | S060:28, S159:28 |
| conceptos_acumulados | factor_acumulacion | DECIMAL(5,4) | Medida o base por validar | S140:106, S195:106 |
| creditors | amount | DECIMAL(10,2) | Importe o tarifa candidata | S005:335, S006:335, S133:309, S186:309 |
| creditors | amount | DOUBLE | Importe o tarifa candidata | S007:181, S008:183, S009:875, S134:216, S190:216 |
| deductions | amount | DECIMAL(10,2) | Importe o tarifa candidata | S005:352, S006:352, S007:211, S008:213, S009:916, S132:46, S133:328, S134:254, S184:46, S186:328, S190:254 |
| empleados_acumulados_historicos | total_acumulado | DECIMAL(10,2) | Importe o tarifa candidata | S009:935, S141:14, S196:14, S207:7 |
| empleados_acumulados_historicos | monto_planilla | DECIMAL(15,4) | Importe o tarifa candidata | S060:72, S159:72 |
| empleados_acumulados_historicos | monto_acumulado_anterior | DECIMAL(15,4) | Importe o tarifa candidata | S060:72, S159:72 |
| empleados_acumulados_historicos | monto_acumulado_actual | DECIMAL(15,4) | Importe o tarifa candidata | S060:72, S159:72 |
| employee_manual_concepts | unidad | DECIMAL(10,2) | Medida o base por validar | S113:10 |
| employee_manual_concepts | monto_fijo | DECIMAL(10,2) | Importe o tarifa candidata | S113:10 |
| employee_manual_concepts | hora | DECIMAL(10,2) | Medida o base por validar | S114:9 |
| employee_payroll_salaries | sueldo_base | DECIMAL(10,2) | Importe o tarifa candidata | S009:965, S017:11 |
| employee_payroll_salaries | gastos_representacion | DECIMAL(10,2) | Importe o tarifa candidata | S009:965, S017:11 |
| employee_payroll_salaries | tarifa_hora | DECIMAL(10,2) | Importe o tarifa candidata | S086:14 |
| employee_payroll_salaries | tarifa_hora | DECIMAL(10,4) | Importe o tarifa candidata | S092:11 |
| employee_terminations | years_worked | DECIMAL(6,2) | Medida o base por validar | S009:994, S062:12, S168:12 |
| employee_terminations | accumulated_vacations | DECIMAL(8,2) | Medida o base por validar | S009:994, S062:12, S168:12 |
| employees | sueldo_individual | DECIMAL(10,2) | Importe o tarifa candidata | S009:1033, S134:273, S190:273 |
| employees | gastos_representacion | DECIMAL(10,2) | Importe o tarifa candidata | S009:1033, S045:5, S167:5 |
| employees | tarifa_hora | DECIMAL(10,2) | Importe o tarifa candidata | S086:9 |
| employees | tarifa_hora | DECIMAL(10,4) | Importe o tarifa candidata | S092:6 |
| liquidation_calculations | calculation_base | DECIMAL(12,2) | Importe o tarifa candidata | S009:1158, S062:37, S168:37 |
| liquidation_calculations | years_worked | DECIMAL(6,2) | Medida o base por validar | S009:1158, S062:37, S168:37 |
| liquidation_calculations | weeks_entitled | DECIMAL(6,2) | Medida o base por validar | S009:1158, S062:37, S168:37 |
| liquidation_calculations | days_entitled | DECIMAL(6,2) | Medida o base por validar | S009:1158, S062:37, S168:37 |
| liquidation_calculations | calculated_amount | DECIMAL(12,2) | Importe o tarifa candidata | S009:1158, S062:37, S168:37 |
| loan_installments | amount | DECIMAL(12,2) | Importe o tarifa candidata | S093:16 |
| loans | total_amount | DECIMAL(12,2) | Importe o tarifa candidata | S093:2 |
| nomina_transacciones | monto | DECIMAL(10,2) | Importe o tarifa candidata | S132:132, S184:132 |
| organigrama | sueldo | DECIMAL(10,2) | Importe o tarifa candidata | S007:322, S008:324 |
| overtime | hours | DOUBLE | Medida o base por validar | S007:347, S008:349, S009:1291, S134:401, S190:401 |
| overtime | rate | DOUBLE | Importe o tarifa candidata | S007:347, S008:349, S009:1291, S134:401, S190:401 |
| overtime_approvals | total_overtime_25 | DECIMAL(10,2) | Importe o tarifa candidata | S042:14, S124:9 |
| overtime_approvals | total_overtime_50 | DECIMAL(10,2) | Importe o tarifa candidata | S042:14, S124:9 |
| overtime_approvals | total_hours | DECIMAL(10,2) | Medida o base por validar | S042:14, S124:9 |
| overtime_approvals | hourly_rate | DECIMAL(10,2) | Importe o tarifa candidata | S042:14, S124:9 |
| overtime_approvals | total_amount | DECIMAL(10,2) | Importe o tarifa candidata | S042:14, S124:9 |
| payroll_attendance_details | hours_worked | DECIMAL(5,2) | Medida o base por validar | S009:1351, S020:178, S070:242 |
| payroll_attendance_details | overtime_hours | DECIMAL(5,2) | Medida o base por validar | S009:1351, S020:178, S070:242 |
| payroll_attendance_details | night_hours | DECIMAL(5,2) | Medida o base por validar | S009:1351, S020:178, S070:242 |
| payroll_attendance_summary | total_hours_worked | DECIMAL(10,2) | Medida o base por validar | S009:1394, S020:81, S070:145 |
| payroll_attendance_summary | regular_hours | DECIMAL(10,2) | Medida o base por validar | S009:1394, S020:81, S070:145 |
| payroll_attendance_summary | overtime_hours_25 | DECIMAL(10,2) | Medida o base por validar | S009:1394, S020:81, S070:145 |
| payroll_attendance_summary | overtime_hours_50 | DECIMAL(10,2) | Medida o base por validar | S009:1394, S020:81, S070:145 |
| payroll_attendance_summary | night_hours | DECIMAL(10,2) | Medida o base por validar | S009:1394, S020:81, S070:145 |
| payroll_attendance_summary | holiday_hours | DECIMAL(10,2) | Medida o base por validar | S009:1394, S020:81, S070:145 |
| payroll_attendance_summary | sunday_hours | DECIMAL(10,2) | Medida o base por validar | S009:1394, S020:81, S070:145 |
| payroll_attendance_summary | punctuality_score | DECIMAL(5,2) | Medida o base por validar | S009:1394, S020:81, S070:145 |
| payroll_attendance_summary | total_regular_pay | DECIMAL(10,2) | Importe o tarifa candidata | S009:1394, S020:81, S070:145 |
| payroll_attendance_summary | total_overtime_pay | DECIMAL(10,2) | Importe o tarifa candidata | S009:1394, S020:81, S070:145 |
| payroll_attendance_summary | total_night_pay | DECIMAL(10,2) | Importe o tarifa candidata | S009:1394, S020:81, S070:145 |
| payroll_attendance_summary | total_holiday_pay | DECIMAL(10,2) | Importe o tarifa candidata | S009:1394, S020:81, S070:145 |
| payroll_attendance_summary | total_deductions | DECIMAL(10,2) | Importe o tarifa candidata | S009:1394, S020:81, S070:145 |
| payroll_attendance_summary | total_bonuses | DECIMAL(10,2) | Importe o tarifa candidata | S009:1394, S020:81, S070:145 |
| payroll_attendance_summary | net_attendance_pay | DECIMAL(10,2) | Importe o tarifa candidata | S009:1394, S020:81, S070:145 |
| payroll_details | amount | DECIMAL(10,2) | Importe o tarifa candidata | S005:422, S006:422, S133:400, S186:400 |
| payroll_employees | salario_base | DECIMAL(10,2) | Importe o tarifa candidata | S005:400, S006:400, S133:376, S186:376 |
| payroll_employees | total_ingresos | DECIMAL(10,2) | Importe o tarifa candidata | S005:400, S006:400, S133:376, S186:376 |
| payroll_employees | total_deducciones | DECIMAL(10,2) | Importe o tarifa candidata | S005:400, S006:400, S133:376, S186:376 |
| payroll_employees | neto_pagar | DECIMAL(10,2) | Importe o tarifa candidata | S005:400, S006:400, S133:376, S186:376 |
| payrolls | total_ingresos | DECIMAL(12,2) | Importe o tarifa candidata | S005:374, S006:374, S133:348, S186:348 |
| payrolls | total_deducciones | DECIMAL(12,2) | Importe o tarifa candidata | S005:374, S006:374, S133:348, S186:348 |
| payrolls | total_neto | DECIMAL(12,2) | Importe o tarifa candidata | S005:374, S006:374, S133:348, S186:348 |
| planilla_cabecera | total_ingresos | DECIMAL(12,2) | Importe o tarifa candidata | S132:67, S184:67 |
| planilla_cabecera | total_deducciones | DECIMAL(12,2) | Importe o tarifa candidata | S132:67, S184:67 |
| planilla_cabecera | total_neto | DECIMAL(12,2) | Importe o tarifa candidata | S132:67, S184:67 |
| planilla_conceptos | monto | DECIMAL(10,2) | Importe o tarifa candidata | S132:114, S184:114 |
| planilla_detalle | valor_calculado | DECIMAL(10,2) | Importe o tarifa candidata | S007:395, S008:397 |
| planilla_detalle | valor_manual | DECIMAL(10,2) | Importe o tarifa candidata | S007:395, S008:397 |
| planilla_detalle | monto | DECIMAL(10,2) | Importe o tarifa candidata | S009:1505, S134:464, S190:464 |
| planilla_detalle | referencia_valor | DECIMAL(10,2) | Medida o base por validar | S009:1505, S055:7, S161:7 |
| planilla_detalle | salario_base | DECIMAL(10,2) | Importe o tarifa candidata | S132:92, S184:92 |
| planilla_detalle | horas_trabajadas | DECIMAL(5,2) | Importe o tarifa candidata | S132:92, S184:92 |
| planilla_detalle | total_ingresos | DECIMAL(10,2) | Importe o tarifa candidata | S132:92, S184:92 |
| planilla_detalle | total_deducciones | DECIMAL(10,2) | Importe o tarifa candidata | S132:92, S184:92 |
| planilla_detalle | salario_neto | DECIMAL(10,2) | Importe o tarifa candidata | S132:92, S184:92 |
| planillas_acumulados_consolidados | monto_concepto | DECIMAL(10,2) | Importe o tarifa candidata | S009:1538, S207:27 |
| planillas_acumulados_consolidados | factor_acumulacion | DECIMAL(8,4) | Medida o base por validar | S009:1538, S207:27 |
| planillas_acumulados_consolidados | monto_acumulado | DECIMAL(10,2) | Importe o tarifa candidata | S009:1538, S207:27 |
| planillas_acumulados_consolidados | monto_total | DECIMAL(15,4) | Importe o tarifa candidata | S060:47, S159:47 |
| planillas_acumulados_consolidados | monto_promedio | DECIMAL(15,4) | Importe o tarifa candidata | S060:47, S159:47 |
| posiciones | sueldo | DECIMAL(10,2) | Importe o tarifa candidata | S005:151, S006:151, S007:419, S008:421, S009:1569, S133:125, S134:496, S186:125, S190:496 |
| position | sueldo | DECIMAL(10,2) | Importe o tarifa candidata | S005:142, S006:142, S132:10, S184:10 |
| position | rate | DOUBLE | Importe o tarifa candidata | S007:444, S008:446, S009:1588, S134:514, S190:514 |
| temp_employee_planillas | sueldo_individual | DECIMAL(10,2) | Importe o tarifa candidata | S017:58 |
| temp_employee_planillas | gastos_representacion | DECIMAL(10,2) | Importe o tarifa candidata | S017:58 |
| temp_planilla_detalle | monto | DECIMAL(10,2) | Importe o tarifa candidata | S009:1796 |
| temp_planilla_detalle | referencia_valor | DECIMAL(10,2) | Medida o base por validar | S009:1796 |
| tenant_metrics | storage_used_mb | DECIMAL(10,2) | Medida o base por validar | S131:68, S183:68 |
| tenant_metrics | database_size_mb | DECIMAL(10,2) | Medida o base por validar | S131:68, S183:68 |
| vacation_annual_balances | dias_pagados_year | DECIMAL(6,2) | Medida o base por validar | S009:1876, S180:39 |
| vacation_annual_balances | dias_disfrutados_year | DECIMAL(6,2) | Medida o base por validar | S009:1876, S180:39 |
| vacation_annual_balances | saldo_disponible_year | DECIMAL(6,2) | Medida o base por validar | S009:1876, S180:39 |
| vacation_balances | days_earned | DECIMAL(6,2) | Medida o base por validar | S063:104, S171:104 |
| vacation_balances | days_taken | DECIMAL(6,2) | Medida o base por validar | S063:104, S171:104 |
| vacation_balances | days_compensated | DECIMAL(6,2) | Medida o base por validar | S063:104, S171:104 |
| vacation_balances | days_accumulated_previous | DECIMAL(6,2) | Medida o base por validar | S063:104, S171:104 |
| vacation_balances | current_balance | DECIMAL(6,2) | Medida o base por validar | S063:104, S171:104 |
| vacation_calculations | calculation_base | DECIMAL(12,2) | Importe o tarifa candidata | S009:1899, S063:48, S171:48 |
| vacation_calculations | days_calculated | DECIMAL(6,2) | Medida o base por validar | S009:1899, S063:48, S171:48 |
| vacation_calculations | amount_calculated | DECIMAL(12,2) | Importe o tarifa candidata | S009:1899, S063:48, S171:48 |
| vacation_general_totals | total_dias_pagados | DECIMAL(8,2) | Medida o base por validar | S180:60 |
| vacation_general_totals | total_dias_disfrutados | DECIMAL(8,2) | Medida o base por validar | S180:60 |
| vacation_general_totals | total_saldo_acumulado | DECIMAL(8,2) | Importe o tarifa candidata | S180:60 |
| vacation_requests | years_worked | DECIMAL(6,2) | Medida o base por validar | S009:1970, S063:11, S171:11 |
| vacation_requests | accumulated_days | DECIMAL(8,2) | Medida o base por validar | S009:1970, S063:11, S171:11 |
| vacation_requests | available_days | DECIMAL(8,2) | Medida o base por validar | S009:1970, S063:11, S171:11 |
| vacation_requests | remaining_days | DECIMAL(8,2) | Medida o base por validar | S009:1970, S063:11, S171:11 |
| vacation_requests | daily_salary | DECIMAL(12,2) | Importe o tarifa candidata | S009:1970, S063:11, S171:11 |
| vacation_requests | compensation_amount | DECIMAL(12,2) | Importe o tarifa candidata | S009:1970, S063:11, S171:11 |

## Operaciones numéricas

Coincidencias léxicas por grafía. La mayúscula no basta para atribuir ejecución al motor. Se incluyen llamadas de informes y métricas.

| Expresión | Archivo y línea |
|---|---|
| CAST | S017:71, S050:89, S050:128, S051:87, S051:126, S154:89, S154:128, S155:87, S155:126, P218:1213, P218:1403, P342:1433, P342:1673, P342:1692, P346:126 |
| ROUND | S017:129, S017:130, S017:131, S086:21, S086:27, S189:38, S189:169, P276:261, P288:541, P288:642, P288:643, P314:159, P331:420, P331:421, P331:422, P331:423, P331:424, P560:88 |
| round | P219:621, P219:673, P219:747, P219:749, P219:765, P219:799, P219:801, P219:933, P219:935, P219:1485, P219:1487, P219:1489, P219:1491, P219:1493, P227:228, P229:1068, P229:1949, P251:553, P253:406, P253:417, P259:1524, P259:1935, P270:866, P293:420, P293:421, P294:153, P294:204, P308:129, P319:281, P342:375, P342:448, P342:1460, P342:1462, P342:1466, P342:1467, P342:1715, P342:1716, P342:1717, P361:355, P363:302, P364:125, P364:412, P366:56, P366:57, P366:58, P366:134, P366:135, P366:136, P366:172, P366:223, P366:270, P366:329, P366:330, P366:331, P366:333, P366:446, P366:475, P366:483, P366:534, P367:40, P367:59, P367:60, P367:61, P367:83, P367:84, P367:85, P367:107, P367:108, P367:109, P367:131, P367:132, P367:133, P367:156, P367:179, P367:180, P367:181, P367:271, P367:272, P367:273, P367:274, P368:244, P368:250, P368:281, P373:158, P375:68, P375:69, P375:70, P375:129, P375:148, P375:149, P375:152, P375:221, P375:222, P375:225, P375:261, P375:640, P375:641, P375:668, P375:849, P375:953, P375:954, P375:956, P384:244, P385:269, P385:323, P385:378, P385:499, P385:915, P385:916, P385:919, P388:200, P388:202, P388:203, P388:242, P411:94, P411:95, P418:235, P468:371, P468:372, P498:128, P499:327, P543:132, P543:133, P559:290, P565:460, P566:193, P567:359, P568:230, P569:233 |
| float | P219:765, P219:933, P219:935, P219:1485, P219:1487, P219:1489, P219:1491, P219:1493, P220:441, P221:733, P226:1139, P240:222, P240:223, P240:414, P240:415, P240:416, P245:115, P245:116, P245:117, P245:125, P245:126, P245:127, P245:336, P245:337, P245:338, P245:346, P245:347, P245:348, P251:1560, P251:1571, P252:1017, P252:1028, P253:101, P256:196, P256:208, P256:209, P256:210, P256:231, P256:232, P256:235, P256:236, P256:1128, P259:806, P270:851, P288:334, P288:352, P326:219, P338:234, P338:235, P338:236, P338:256, P338:257, P338:258, P338:432, P338:433, P342:321, P342:1448, P342:1713, P342:1714, P342:1761, P342:1775, P360:497, P360:511, P360:547, P360:565, P371:476, P371:477, P371:478, P373:121, P373:124, P373:125, P373:126, P373:127, P373:128, P373:129, P373:155, P373:212, P381:384, P385:73, P385:74, P385:88, P385:89, P385:93, P385:94, P385:99, P385:133, P385:151, P385:152, P385:153, P385:154, P385:174, P385:175, P385:176, P385:177, P385:459, P385:544, P385:546, P385:547, P385:551, P385:784, P385:961, P385:1002, P385:1003, P385:1138, P385:1162, P385:1183, P385:1234, P385:1235, P385:1242, P386:79, P386:450, P386:451, P386:468, P386:469, P386:480, P386:481, P386:568, P386:582, P386:627, P386:636, P386:732, P386:769, P386:862, P386:998, P386:1072, P386:1228, P386:1269, P386:1306, P386:1389, P469:139, P471:112, P525:135, P525:136, P525:150, P526:112, P526:113, P526:189, P526:190, P526:202, P526:214 |
| floatval | P236:89, P236:289, P236:491, P255:606, P255:607, P256:798, P259:1037, P259:1116, P259:1753, P259:1779, P259:1885, P302:67, P302:144, P302:171, P302:179, P302:341, P302:368, P302:389, P323:393, P323:395, P342:337, P342:408, P342:536, P342:2096, P344:403, P345:140, P345:141, P345:537, P345:549, P345:550, P345:847, P399:234, P399:300, P427:119, P427:120, P428:6, P428:7 |

## Usos SQL embebidos en PHP

Referencias literales por cláusula y declaraciones de tabla de modelos. Una consulta puede aportar varias referencias. Las interpolaciones no resueltas, subconsultas y alias requieren contraste manual. No se reproducen sentencias con datos.

| Objeto | Operación | Archivo y línea |
|---|---|---|
| action_definitions | FROM | P305:572 |
| action_definitions | JOIN | P305:539 |
| acumulados_por_empleado | DELETE FROM | P259:2713, P320:553, P343:153, P343:409 |
| acumulados_por_empleado | FROM | P218:214, P218:366, P218:560, P218:595, P218:618, P218:717, P218:1112, P218:1156, P218:1204, P218:1217, P218:1232, P218:1326, P218:1441, P218:1568, P218:1657, P218:1723, P218:1783, P218:1810, P218:1877, P218:2100, P218:2192, P218:2259, P220:49, P220:191, P226:1110, P251:1535, P252:992, P256:1098, P259:776, P262:3470, P262:3518, P262:3564, P270:840, P386:979, P386:1057, P560:88, P560:89, P560:110, P560:132 |
| acumulados_por_empleado | INSERT INTO | P220:185, P343:174, P560:204 |
| acumulados_por_empleado | JOIN | P218:1045, P218:1070, P560:163 |
| acumulados_por_empleado | MODELO | P306:16 |
| acumulados_por_planilla | DELETE FROM | P259:2727, P259:2894, P342:824, P342:1268, P343:261, P343:414 |
| acumulados_por_planilla | FROM | P218:1983, P218:2017, P561:49, P561:71, P561:74, P561:137 |
| acumulados_por_planilla | INSERT INTO | P342:1280, P343:352 |
| acumulados_por_planilla | JOIN | P218:1940 |
| admin | FROM | P307:16, P307:95, P307:145, P349:384 |
| admin | INSERT INTO | P355:628 |
| admin | JOIN | P217:74, P217:251, P251:1200, P270:419, P273:276, P330:59, P339:96, P339:128, P339:217, P339:257, P339:286, P349:433, P371:379 |
| admin | MODELO | P307:9, P354:16 |
| attendance | FROM | P227:145, P266:87, P266:123, P266:158, P308:102, P308:135, P308:176, P308:219, P308:241, P308:264, P308:276, P552:57, P552:110, P552:196 |
| attendance | INSERT INTO | P266:105 |
| attendance | MODELO | P308:10 |
| attendance | UPDATE | P266:139, P266:193 |
| attendance_absence_log | DELETE FROM | P363:651, P363:673 |
| attendance_absence_log | FROM | P219:1575, P363:431, P363:606, P363:625, P363:704, P373:186, P386:1290 |
| attendance_absence_log | INSERT INTO | P363:347 |
| attendance_absence_log | MODELO | P309:20 |
| attendance_absence_log | UPDATE | P229:923, P312:409, P363:393, P363:528, P363:570, P554:97 |
| attendance_alerts | DELETE FROM | P357:519 |
| attendance_alerts | FROM | P219:1249, P219:1335, P229:2613, P229:2657, P357:115, P357:347, P357:407, P357:503, P357:537, P373:279 |
| attendance_alerts | INSERT INTO | P357:67 |
| attendance_alerts | UPDATE | P357:435, P357:457, P357:478 |
| attendance_api_config | MODELO | P310:12 |
| attendance_calculations | DELETE FROM | P364:1057 |
| attendance_calculations | FROM | P219:703, P219:881, P219:1443, P219:1679, P338:220, P364:981, P371:70, P371:376, P371:444, P372:311, P373:76, P375:597, P375:905, P384:148, P386:1215, P386:1256 |
| attendance_calculations | INSERT INTO | P364:843 |
| attendance_calculations | MODELO | P311:20 |
| attendance_calculations | UPDATE | P364:919, P371:503, P371:532 |
| attendance_concepts_mapping | FROM | P360:44 |
| attendance_detail | FROM | P314:279, P316:115, P375:448, P552:300 |
| attendance_detail | INSERT INTO | P552:210 |
| attendance_detail | MODELO | P312:11 |
| attendance_detail | UPDATE | P554:88 |
| attendance_devices | FROM | P552:77 |
| attendance_devices | INSERT INTO | P552:82 |
| attendance_devices | JOIN | P312:32, P312:70, P314:25, P314:90, P314:106, P314:130, P316:100 |
| attendance_devices | MODELO | P313:11 |
| attendance_header | FROM | P316:99, P552:226, P552:297 |
| attendance_header | INSERT INTO | P552:136 |
| attendance_header | JOIN | P312:69, P312:107, P312:124, P312:462, P312:506, P316:116, P375:449 |
| attendance_header | MODELO | P314:11 |
| attendance_raw_data | FROM | P555:44 |
| attendance_raw_data | INSERT INTO | P271:154, P271:193, P362:587 |
| attendance_raw_data | UPDATE | P362:624 |
| attendance_records | FROM | P362:1112, P374:614, P567:203 |
| attendance_records | MODELO | P315:17 |
| attendance_records | UPDATE | P374:645 |
| attendance_sync_log | DELETE FROM | P228:528 |
| attendance_sync_log | FROM | P228:52, P228:492, P228:560, P228:567, P310:253 |
| attendance_sync_log | INSERT INTO | P362:641 |
| attendance_sync_log | MODELO | P316:11 |
| attendance_sync_log | UPDATE | P362:678 |
| business_calendar | DELETE FROM | P376:311 |
| business_calendar | FROM | P222:63, P233:29, P233:56, P270:659, P317:24, P317:50, P317:77, P317:123, P317:142, P317:289, P317:512, P317:536, P317:563, P551:49, P551:131, P551:145 |
| business_calendar | INSERT INTO | P317:210, P317:581, P317:732, P551:59 |
| business_calendar | MODELO | P317:11 |
| business_calendar | UPDATE | P317:268, P317:546 |
| calendar_sync_log | INSERT INTO | P376:330 |
| calendar_sync_log | UPDATE | P376:365 |
| cargos | FROM | P318:44, P318:65, P318:83, P318:95, P318:111, P318:134, P336:158, P336:195, P336:334, P336:408, P337:50 |
| cargos | JOIN | P226:128, P240:940, P240:986, P240:993, P240:1160, P242:197, P242:228, P246:649, P251:89, P251:90, P251:138, P251:139, P251:744, P251:745, P251:1199, P252:107, P252:467, P256:116, P259:2165, P259:2307, P260:123, P262:1051, P270:117, P270:197, P270:417, P270:418, P270:695, P270:696, P270:1143, P270:1144, P270:1330, P270:1331, P324:59, P324:238, P324:239, P324:363, P324:405, P333:84, P333:96, P333:166, P336:128, P336:144, P336:173, P336:392, P337:28, P342:189, P342:237, P342:668, P345:697, P345:698, P346:22, P346:43, P346:106, P348:59, P375:454, P375:602, P375:910 |
| cargos | MODELO | P318:13 |
| cargos | UPDATE | P318:159, P318:165 |
| cashadvance | FROM | P385:453 |
| companies | FROM | P226:96, P242:335, P246:618, P246:808, P252:118, P252:498, P254:1168, P256:859, P260:89, P262:893, P262:1036, P262:3965, P270:1176, P270:1349, P355:550, P355:584, P385:224 |
| companies | INSERT IGNORE INTO | P544:155 |
| companies | INSERT INTO | P355:595 |
| companies | JOIN | P324:246 |
| companies | MODELO | P319:14 |
| companies | UPDATE | P355:568 |
| concept_changes | FROM | P320:775 |
| concept_changes | INSERT INTO | P320:805 |
| concept_types | INSERT IGNORE INTO | P544:161 |
| concepto | DELETE FROM | P563:284 |
| concepto | FROM | P218:1044, P226:1094, P237:629, P245:131, P245:352, P251:331, P251:343, P251:488, P251:500, P251:1445, P252:1083, P253:519, P253:541, P256:1065, P259:728, P259:1682, P270:986, P270:1010, P270:1044, P270:1068, P287:32, P287:99, P287:179, P302:35, P342:267, P342:2062, P344:304, P345:826, P386:399, P560:161, P560:190, P563:55, P563:70, P563:102, P563:115, P563:206, P563:228, P563:280 |
| concepto | INSERT INTO | P563:127, P563:144 |
| concepto | JOIN | P218:216, P218:368, P218:561, P218:596, P218:719, P218:1113, P218:1158, P218:1284, P218:1328, P218:1377, P218:1443, P218:1492, P218:1571, P218:1627, P218:1658, P218:1705, P218:1785, P218:1879, P218:2058, P218:2102, P218:2151, P218:2194, P226:126, P246:647, P250:64, P251:631, P251:1032, P252:35, P252:103, P252:463, P256:751, P260:121, P262:921, P262:1077, P262:3471, P262:3520, P262:3566, P270:841, P275:153, P275:174, P276:161, P276:180, P276:245, P306:56, P306:121, P306:259, P330:56, P330:127, P330:276, P330:412, P330:448, P342:178, P342:692, P342:1246, P342:1438, P342:1678, P342:1697, P342:1747, P342:1814, P343:35, P343:165, P343:342, P344:34, P344:58, P344:82, P344:336, P344:392, P345:107, P345:133, P345:723, P360:45, P381:119, P385:772, P386:980, P386:1058, P560:135 |
| concepto | MODELO | P320:15 |
| concepto | UPDATE | P237:589, P237:593, P237:602, P237:646, P563:171, P563:280 |
| concepto_acumulado | FROM | P262:3493 |
| concepto_acumulados | INSERT IGNORE INTO | P253:660 |
| concepto_frecuencias | DELETE FROM | P320:142 |
| concepto_frecuencias | FROM | P320:434, P342:1133, P342:1141 |
| concepto_frecuencias | INSERT IGNORE INTO | P237:499, P253:642 |
| concepto_frecuencias | INSERT INTO | P320:147 |
| concepto_frecuencias | JOIN | P251:332, P251:344, P251:489, P251:501, P320:189 |
| concepto_situaciones | DELETE FROM | P320:159 |
| concepto_situaciones | FROM | P240:1117, P259:1479, P320:433, P342:1111, P342:1117 |
| concepto_situaciones | INSERT IGNORE INTO | P237:508, P253:651 |
| concepto_situaciones | INSERT INTO | P320:164 |
| concepto_situaciones | JOIN | P320:195 |
| concepto_tipos_planilla | DELETE FROM | P320:125 |
| concepto_tipos_planilla | FROM | P320:432, P342:1089, P342:1095 |
| concepto_tipos_planilla | INSERT IGNORE INTO | P237:490, P253:633 |
| concepto_tipos_planilla | INSERT INTO | P320:130 |
| concepto_tipos_planilla | JOIN | P218:191, P218:343, P218:1023, P218:1301, P218:1394, P218:2075, P218:2168, P251:333, P251:490, P306:104, P320:183, P320:1062 |
| conceptos | FROM | P322:41 |
| conceptos | JOIN | P322:63 |
| conceptos_acumulados | DELETE FROM | P236:479, P320:559 |
| conceptos_acumulados | FROM | P236:520, P320:435, P343:33, P352:42, P352:78, P352:105, P352:238, P352:376 |
| conceptos_acumulados | INSERT INTO | P236:483 |
| conceptos_acumulados | JOIN | P218:1285, P218:1378, P218:1493, P218:1628, P218:1706, P218:2059, P218:2152, P342:1244, P352:399 |
| concepts | INSERT IGNORE INTO | P544:170 |
| concepts | JOIN | P348:84, P348:108, P348:132 |
| creditors | FROM | P259:3451, P262:1271, P262:1300, P323:450, P386:898 |
| creditors | JOIN | P323:58, P323:81, P323:248, P323:305, P323:469 |
| creditors | MODELO | P321:16 |
| cuentas_contables | FROM | P322:62, P322:83, P322:101, P340:45, P340:67 |
| cuentas_contables | JOIN | P262:1053, P324:60, P324:240, P324:241, P342:191, P342:239, P345:699, P345:700, P346:23, P346:44, P346:107 |
| cuentas_contables | MODELO | P322:17, P340:14 |
| deductions | FROM | P239:600, P302:336, P321:237, P321:295, P321:301, P321:307, P321:382, P321:426, P386:764 |
| deductions | JOIN | P262:1272, P262:1301, P321:78, P321:98, P321:263 |
| deductions | MODELO | P323:16 |
| departments | JOIN | P229:2615 |
| empleados_acumulados_historicos | FROM | P342:1287, P342:1405, P342:1495, P352:430 |
| empleados_acumulados_historicos | INSERT INTO | P342:1304 |
| empleados_acumulados_historicos | UPDATE | P342:1295 |
| employee_additional_field_values | FROM | P325:291, P325:324, P386:1371 |
| employee_additional_field_values | MODELO | P326:17 |
| employee_additional_fields | FROM | P241:363, P241:407 |
| employee_additional_fields | JOIN | P326:42, P326:68, P386:1372 |
| employee_additional_fields | MODELO | P325:17 |
| employee_daily_schedules | FROM | P362:1037 |
| employee_daily_schedules | MODELO | P327:10 |
| employee_file_attachments | DELETE FROM | P329:51 |
| employee_file_attachments | FROM | P328:29, P329:23, P329:38 |
| employee_file_attachments | MODELO | P329:9 |
| employee_file_subtypes | FROM | P243:458, P243:468 |
| employee_file_subtypes | JOIN | P240:1206, P328:33, P328:49 |
| employee_file_types | FROM | P240:1205, P243:439, P243:448 |
| employee_file_types | JOIN | P328:32, P328:48 |
| employee_files | FROM | P328:31, P328:47, P328:148, P328:177 |
| employee_files | MODELO | P328:9 |
| employee_manual_concepts | MODELO | P330:21 |
| employee_payroll_salaries | FROM | P360:534, P385:1221, P553:104, P553:173 |
| employee_payroll_salaries | INSERT INTO | P553:120 |
| employee_payroll_salaries | JOIN | P386:436 |
| employee_payroll_salaries | MODELO | P331:20 |
| employee_terminations | FROM | P245:52, P245:278, P251:100, P251:154, P251:741, P251:970, P251:975, P251:1196, P251:1323, P385:606, P385:703, P385:857 |
| employee_terminations | INSERT INTO | P251:252 |
| employee_terminations | JOIN | P240:987, P240:1161, P252:108, P252:468, P324:247 |
| employee_terminations | UPDATE | P251:382, P251:460, P251:642, P251:709, P251:1151, P251:1348 |
| employees | FROM | P219:581, P222:352, P229:1789, P239:170, P239:485, P239:536, P239:545, P240:938, P240:984, P240:991, P240:1042, P240:1049, P240:1113, P240:1158, P240:1190, P242:195, P242:226, P244:399, P244:414, P245:49, P245:275, P251:87, P251:136, P251:227, P253:334, P253:349, P259:1475, P259:2058, P262:1049, P266:72, P266:164, P270:44, P270:116, P270:196, P270:693, P270:796, P270:999, P270:1215, P270:1328, P287:64, P287:109, P302:56, P318:123, P320:335, P323:434, P324:33, P324:42, P324:56, P324:166, P324:180, P324:194, P324:235, P324:256, P324:271, P324:288, P324:300, P324:315, P324:336, P324:362, P324:392, P324:404, P324:416, P324:428, P324:441, P333:129, P336:172, P336:205, P336:333, P336:391, P341:41, P342:235, P342:2042, P346:77, P350:98, P360:555, P362:487, P362:497, P362:510, P362:1064, P364:1293, P371:349, P371:661, P384:227, P384:235, P385:54, P385:293, P385:347, P385:454, P385:482, P385:531, P385:895, P385:990, P385:1045, P386:433, P386:930, P386:1339, P387:297, P543:165, P543:214, P553:61, P560:198, P565:216, P570:168 |
| employees | JOIN | P218:215, P218:367, P218:597, P218:718, P218:1114, P218:1157, P218:1233, P218:1327, P218:1442, P218:1878, P218:1984, P218:2101, P218:2193, P218:2260, P219:705, P219:883, P219:1251, P219:1337, P219:1445, P219:1577, P219:1681, P226:125, P227:146, P229:2614, P246:646, P246:749, P251:101, P251:742, P251:1033, P251:1197, P251:1324, P252:104, P252:464, P256:115, P256:721, P259:1503, P259:2012, P259:2163, P259:2305, P260:120, P260:232, P262:920, P262:1173, P262:1273, P262:1302, P262:3519, P262:3565, P266:124, P270:51, P270:157, P270:415, P270:647, P270:904, P270:1141, P270:1464, P270:1569, P275:152, P276:160, P276:244, P306:54, P306:120, P306:178, P308:136, P308:242, P309:99, P309:127, P309:277, P311:108, P311:183, P311:219, P311:256, P311:348, P312:30, P312:108, P312:507, P315:158, P315:253, P315:456, P315:477, P321:238, P321:427, P323:57, P323:105, P323:247, P323:304, P326:288, P328:50, P330:55, P330:411, P336:409, P339:160, P341:65, P342:187, P342:665, P344:335, P345:47, P345:90, P345:269, P345:694, P345:926, P346:105, P347:16, P348:57, P350:111, P363:607, P371:71, P371:377, P371:445, P372:373, P375:450, P375:598, P375:906, P381:118, P384:149, P385:607, P560:134 |
| employees | MODELO | P324:9 |
| employees | UPDATE | P251:271, P251:1245 |
| employment_situations | INSERT IGNORE INTO | P544:180 |
| frecuencias | FROM | P224:88, P226:973, P251:40, P251:52, P256:1019, P259:661, P270:955, P320:188 |
| frecuencias | JOIN | P218:1447, P250:62, P251:982, P251:1014, P252:81, P252:440, P330:58, P381:85 |
| frecuencias | MODELO | P332:13 |
| funciones | FROM | P333:44, P333:65, P333:83, P333:95, P333:110, P333:117, P333:139, P333:152, P333:165 |
| funciones | JOIN | P226:129, P246:650, P260:124, P262:1052, P324:61, P324:242, P324:243, P324:417, P336:393, P342:190, P342:238, P345:701, P345:702, P346:24, P346:45, P346:108 |
| funciones | MODELO | P333:13 |
| funciones | UPDATE | P333:191, P333:197 |
| liquidation_calculations | DELETE FROM | P251:771, P320:547 |
| liquidation_calculations | FROM | P251:630, P252:34 |
| liquidation_calculations | INSERT INTO | P251:776 |
| liquidation_history | INSERT INTO | P251:823 |
| loan_installments | FROM | P253:169, P253:206, P259:3466, P342:1838, P342:1899, P342:1958, P342:1992, P386:832, P386:846 |
| loan_installments | MODELO | P335:9 |
| loan_installments | UPDATE | P342:1853, P342:1917 |
| loans | JOIN | P259:3467, P342:1839, P386:833, P386:847 |
| loans | MODELO | P334:10 |
| loans | UPDATE | P342:1968, P342:2002 |
| menu_items | FROM | P219:1795, P305:161, P349:299 |
| menu_items | JOIN | P305:253 |
| migrations_history | FROM | P547:257, P547:505, P548:152, P548:403, P549:115, P549:122, P549:136, P549:609, P549:625 |
| migrations_history | INSERT INTO | P547:471, P547:489, P548:369, P548:387, P549:460, P549:478 |
| organigrama | DELETE FROM | P337:148 |
| organigrama | FROM | P336:23, P336:24, P336:36, P336:48, P336:61, P336:62, P336:75, P336:76, P336:127, P336:143, P336:185, P336:332, P336:335, P337:26, P337:74, P337:85, P337:157, P337:171, P337:197, P337:346, P337:347, P337:352, P337:367 |
| organigrama | INSERT INTO | P337:97 |
| organigrama | JOIN | P245:50, P245:276, P252:105, P252:465, P318:84, P318:96, P324:244, P324:393, P336:25, P336:145, P337:27, P375:451, P375:599, P375:907, P381:120 |
| organigrama | MODELO | P336:13, P337:12 |
| organigrama | UPDATE | P337:116, P337:271 |
| organizational_positions | JOIN | P371:662 |
| overtime_approval_history | FROM | P559:190 |
| overtime_approval_history | INSERT INTO | P384:267 |
| overtime_approval_history | MODELO | P339:20 |
| overtime_approvals | FROM | P371:709, P384:200, P559:186 |
| overtime_approvals | JOIN | P339:159 |
| overtime_approvals | MODELO | P338:20 |
| partidas_presupuestarias | FROM | P341:64, P341:87, P341:105 |
| partidas_presupuestarias | MODELO | P341:17 |
| payment_frequencies | INSERT IGNORE INTO | P544:190 |
| payroll_attendance_details | FROM | P372:392 |
| payroll_attendance_details | INSERT INTO | P372:324 |
| payroll_attendance_summary | DELETE FROM | P372:412 |
| payroll_attendance_summary | FROM | P372:259, P372:372 |
| payroll_attendance_summary | INSERT INTO | P372:190 |
| payroll_attendance_summary | JOIN | P372:393 |
| payroll_attendance_summary | UPDATE | P372:272 |
| payroll_concepts | FROM | P348:56, P348:83, P348:107, P348:131 |
| permissions | FROM | P544:237 |
| permissions | INSERT IGNORE INTO | P544:230 |
| planilla_auditoria | INSERT INTO | P259:2829 |
| planilla_cabecera | DELETE FROM | P251:699, P270:1512 |
| planilla_cabecera | FROM | P218:1939, P226:81, P246:603, P246:1459, P250:60, P251:680, P251:843, P251:980, P251:1012, P252:79, P252:101, P252:438, P252:461, P256:691, P256:700, P259:2804, P260:74, P262:881, P262:1026, P262:1149, P262:1232, P287:167, P287:238, P342:971, P342:1518, P342:1543, P342:1588, P343:136, P348:27, P348:150, P348:171, P372:165, P381:83 |
| planilla_cabecera | INSERT INTO | P251:862 |
| planilla_cabecera | JOIN | P218:218, P218:370, P218:562, P218:1159, P218:1331, P218:1446, P218:1570, P218:1660, P218:2105, P226:1111, P251:1536, P252:993, P256:1099, P259:777, P262:3472, P306:321, P342:1437, P342:1677, P342:1696, P345:91, P345:171, P345:200, P345:270, P345:695, P385:771, P386:981, P386:1059 |
| planilla_cabecera | MODELO | P342:15, P348:9 |
| planilla_cabecera | UPDATE | P259:2741, P270:1092, P342:1193, P342:1207, P343:420, P343:449 |
| planilla_conceptos | DELETE FROM | P345:656 |
| planilla_conceptos | FROM | P342:691, P342:849, P344:333, P345:106, P345:132, P345:306, P345:481 |
| planilla_conceptos | JOIN | P344:305 |
| planilla_conceptos | MODELO | P344:14 |
| planilla_detalle | DELETE FROM | P251:693, P259:1662, P259:2863, P270:1507, P342:156, P342:217, P342:853, P342:1184 |
| planilla_detalle | FROM | P226:123, P246:644, P246:748, P251:1031, P256:720, P256:734, P256:750, P259:1486, P259:1493, P259:1502, P259:2011, P259:2162, P259:2304, P260:118, P260:231, P262:918, P262:1076, P262:1172, P262:1275, P275:150, P275:172, P276:159, P276:179, P276:243, P320:516, P342:112, P342:138, P342:664, P342:884, P342:896, P342:1243, P342:1436, P342:1594, P342:1676, P342:1695, P342:1746, P342:1766, P342:1813, P343:164, P343:341, P345:46, P345:71, P345:89, P345:170, P345:199, P345:268, P345:693, P345:722, P345:925, P381:117, P385:770 |
| planilla_detalle | INSERT INTO | P251:895, P259:1807, P259:1915, P259:3519, P270:1020, P342:364, P342:437 |
| planilla_detalle | JOIN | P226:1095, P250:63, P251:971, P251:976, P251:983, P252:102, P252:462, P256:1066, P320:437, P342:850, P344:306, P344:334, P348:29 |
| planilla_detalle | MODELO | P345:14 |
| planillas_acumulados_consolidados | DELETE FROM | P259:2905, P342:818, P342:1264 |
| planillas_acumulados_consolidados | INSERT INTO | P342:1273 |
| posiciones | FROM | P318:33, P322:51, P333:33, P340:34, P341:51, P346:21, P346:42, P346:84, P346:104, P346:117, P346:126, P347:15, P347:34 |
| posiciones | JOIN | P226:127, P239:486, P239:537, P240:939, P240:985, P240:992, P240:1159, P242:196, P242:227, P246:648, P251:88, P251:137, P251:743, P251:1198, P252:106, P252:466, P253:335, P259:2013, P259:2164, P259:2306, P260:122, P262:922, P262:1050, P262:1174, P270:416, P270:694, P270:1142, P270:1329, P287:110, P318:45, P321:428, P323:59, P323:106, P324:34, P324:57, P324:236, P324:257, P324:272, P324:301, P333:45, P340:46, P341:66, P342:667, P345:48, P345:92, P345:271, P345:696, P348:58, P360:556, P375:453, P375:601, P375:909, P385:55, P385:532, P385:991, P386:434 |
| posiciones | MODELO | P346:9, P347:9 |
| position | JOIN | P302:57, P342:188, P342:236, P342:666 |
| positions | JOIN | P218:1880, P218:1985, P262:3521, P262:3567 |
| role_actions | FROM | P305:478, P305:538, P305:692 |
| role_permissions | DELETE FROM | P349:258 |
| role_permissions | FROM | P305:187, P305:252, P349:74, P349:411 |
| role_permissions | INSERT IGNORE INTO | P544:236 |
| role_permissions | INSERT INTO | P349:267 |
| role_permissions | JOIN | P354:375 |
| roles | FROM | P307:126, P307:135, P354:304 |
| roles | INSERT IGNORE INTO | P544:139 |
| roles | JOIN | P307:17, P307:146, P354:30, P354:51, P354:321 |
| roles | MODELO | P349:16 |
| schedules | FROM | P222:32, P222:316, P229:1041, P229:1798, P229:1901, P266:96, P350:110, P350:140, P374:471 |
| schedules | JOIN | P240:941, P240:994, P266:164, P302:58, P308:243, P312:31, P312:508, P324:43, P324:58, P324:237, P327:33, P327:62, P342:192, P342:240, P371:378, P375:603, P375:911, P385:56, P386:435 |
| schedules | MODELO | P350:13 |
| schema_migrations | DELETE FROM | P294:366, P543:200 |
| schema_migrations | FROM | P294:277, P294:336, P294:414, P294:445, P543:232 |
| schema_migrations | INSERT INTO | P294:188, P543:137 |
| situaciones | FROM | P320:194, P342:1039 |
| situaciones | JOIN | P251:91, P251:140, P259:2059, P270:118, P270:198, P324:245, P324:258, P324:273, P324:289, P324:302, P324:364, P336:394, P342:193, P342:241, P362:1065, P375:452, P375:600, P375:908, P565:217 |
| situaciones | MODELO | P351:13 |
| system_logs | DELETE FROM | P273:351 |
| system_logs | FROM | P217:72, P217:221, P217:234, P217:249, P273:274, P273:289, P273:327 |
| system_logs | INSERT INTO | P273:60 |
| temp_planilla_detalle | FROM | P342:149, P342:177, P342:186 |
| temp_planilla_detalle | INSERT INTO | P342:137 |
| temp_planilla_detalle | TRUNCATE TABLE | P342:121, P342:503, P342:520 |
| tenants | FROM | P231:161, P231:166, P231:174, P231:250, P231:256, P294:498, P295:74, P295:133, P355:30, P355:105, P355:114, P547:144, P565:110, P566:103, P567:131, P568:105, P569:107, P570:142 |
| tenants | INSERT INTO | P355:131 |
| tenants | UPDATE | P219:1181, P223:24, P355:679 |
| tipos_acumulados | FROM | P218:1069, P218:1831, P218:2256, P561:32, P562:33, P562:37, P562:120 |
| tipos_acumulados | INSERT INTO | P562:93 |
| tipos_acumulados | JOIN | P218:221, P218:373, P218:1334, P218:1448, P218:1569, P218:1663, P218:1784, P218:1811, P218:2108, P218:2197, P236:521, P306:55, P306:352, P342:1245, P342:1406, P342:1496, P343:34, P352:431 |
| tipos_acumulados | MODELO | P352:16 |
| tipos_planilla | FROM | P219:1067, P224:82, P224:119, P229:2250, P251:919, P251:928, P320:182, P331:345, P342:995 |
| tipos_planilla | INSERT INTO | P251:944 |
| tipos_planilla | JOIN | P218:219, P218:220, P218:371, P218:372, P218:1160, P218:1161, P218:1332, P218:1333, P218:1661, P218:1662, P218:2106, P218:2107, P226:82, P246:604, P246:1460, P250:61, P251:981, P251:1013, P252:80, P252:439, P260:75, P262:882, P262:1027, P262:1150, P262:1233, P287:168, P330:57, P331:39, P331:68, P331:284, P342:38, P342:194, P342:242, P342:1519, P342:1544, P342:1589, P343:137, P348:28, P348:172, P381:84 |
| tipos_planilla | MODELO | P353:13 |
| tipos_planilla | UPDATE | P251:935 |
| users | FROM | P544:273 |
| users | INSERT IGNORE INTO | P544:148 |
| users | JOIN | P217:73, P217:250, P273:275, P320:776, P331:285, P331:286 |
| vacation_annual_balances | FROM | P256:224, P270:1607, P387:24, P387:133, P387:194, P387:253, P387:273, P387:330 |
| vacation_annual_balances | INSERT INTO | P387:48, P387:373 |
| vacation_annual_balances | UPDATE | P270:1659, P387:99, P387:156 |
| vacation_balances | FROM | P385:954, P385:1177 |
| vacation_calculations | FROM | P270:432 |
| vacation_calculations | INSERT INTO | P270:809 |
| vacation_calendar | FROM | P385:1080 |
| vacation_requests | FROM | P256:114, P270:50, P270:156, P270:235, P270:413, P270:461, P270:529, P270:646, P270:744, P270:774, P270:903, P270:1140, P270:1463, P270:1568, P270:1625, P385:1130, P385:1153 |
| vacation_requests | INSERT INTO | P270:363 |
| vacation_requests | JOIN | P270:1332, P387:195 |
| vacation_requests | UPDATE | P270:491, P270:540, P270:1097, P270:1517, P270:1653 |

## Construcciones por localizar en pruebas

| Patrón | Referencias SQL o PHP |
|---|---|
| AUTO_INCREMENT | S001:26, S002:11, S005:30, S005:48, S005:63, S005:84, S005:97, S005:110, S005:121, S005:132, S005:143, S005:152, S005:181, S005:192, S005:204, S005:217, S005:248, S005:261, S005:274, S005:289, S005:336, S005:353, S005:375, S005:401, S005:423, S005:453, S005:471, S005:492, S006:30, S006:48, S006:63, S006:84, S006:97, S006:110, S006:121, S006:132, S006:143, S006:152, S006:180, S006:191, S006:203, S006:216, S006:262, S006:293, S006:306, S006:319, S006:336, S006:353, S006:375, S006:401, S006:423, S006:453, S006:471, S006:492, S007:34, S007:51, S007:66, S007:79, S007:91, S007:109, S007:134, S007:150, S007:166, S007:182, S007:200, S007:212, S007:227, S007:276, S007:290, S007:303, S007:323, S007:348, S007:361, S007:374, S007:396, S007:420, S007:445, S007:457, S007:474, S007:489, S007:504, S007:516, S007:529, S008:36, S008:53, S008:68, S008:81, S008:93, S008:111, S008:136, S008:152, S008:168, S008:184, S008:202, S008:214, S008:229, S008:278, S008:292, S008:305, S008:325, S008:350, S008:363, S008:376, S008:398, S008:422, S008:447, S008:459, S008:476, S008:491, S008:506, S008:518, S008:531, S009:25, S009:47, S009:54, S009:83, S009:90, S009:100, S009:113, S009:121, S009:132, S009:157, S009:164, S009:204, S009:215, S009:233, S009:245, S009:302, S009:310, S009:336, S009:347, S009:390, S009:397, S009:422, S009:434, S009:461, S009:472, S009:499, S009:506, S009:523, S009:530, S009:572, S009:579, S009:602, S009:609, S009:627, S009:634, S009:667, S009:676, S009:689, S009:694, S009:705, S009:728, S009:740, S009:761, S009:805, S009:814, S009:822, S009:831, S009:839, S009:848, S009:856, S009:868, S009:876, S009:887, S009:901, S009:917, S009:925, S009:936, S009:955, S009:966, S009:988, S009:995, S009:1027, S009:1034, S009:1103, S009:1110, S009:1119, S009:1136, S009:1145, S009:1159, S009:1180, S009:1187, S009:1197, S009:1215, S009:1228, S009:1235, S009:1239, S009:1267, S009:1279, S009:1292, S009:1298, S009:1309, S009:1319, S009:1352, S009:1384, S009:1395, S009:1450, S009:1461, S009:1472, S009:1479, S009:1499, S009:1506, S009:1532, S009:1539, S009:1559, S009:1570, S009:1577, S009:1589, S009:1593, S009:1662, S009:1668, S009:1682, S009:1692, S009:1734, S009:1757, S009:1770, S009:1779, S009:1827, S009:1842, S009:1856, S009:1865, S009:1877, S009:1893, S009:1900, S009:1914, S009:1921, S009:1942, S009:1959, S009:1971, S009:2014, S015:12, S015:47, S015:81, S016:12, S016:92, S017:12, S018:14, S018:50, S018:91, S018:145, S019:14, S020:15, S020:82, S020:179, S023:17, S030:9, S039:11, S039:31, S042:15, S042:95, S051:32, S051:33, S060:10, S060:29, S060:48, S060:73, S061:7, S062:13, S062:38, S062:85, S062:102, S063:12, S063:49, S063:68, S063:83, S063:105, S070:146, S070:243, S074:4, S084:8, S093:3, S093:17, S095:2, S103:10, S103:22, S108:9, S108:33, S113:11, S116:22, S116:33, S116:34, S119:11, S119:28, S122:13, S124:10, S124:45, S131:8, S131:25, S131:48, S131:69, S132:18, S132:33, S132:47, S132:68, S132:93, S132:115, S132:133, S133:21, S133:39, S133:53, S133:72, S133:87, S133:100, S133:113, S133:126, S133:152, S133:167, S133:198, S133:211, S133:225, S133:238, S133:269, S133:282, S133:295, S133:310, S133:329, S133:349, S133:377, S133:401, S133:429, S133:449, S133:470, S134:26, S134:36, S134:47, S134:55, S134:66, S134:75, S134:86, S134:91, S134:102, S134:114, S134:125, S134:146, S134:157, S134:166, S134:177, S134:186, S134:197, S134:206, S134:217, S134:228, S134:239, S134:255, S134:263, S134:274, S134:317, S134:328, S134:337, S134:348, S134:357, S134:368, S134:372, S134:402, S134:408, S134:419, S134:429, S134:440, S134:454, S134:465, S134:486, S134:497, S134:504, S134:515, S134:519, S134:550, S134:556, S134:567, S134:577, S134:588, S134:599, S134:610, S134:619, S134:630, S134:639, S139:15, S140:15, S140:107, S141:15, S141:43, S141:76, S143:9, S143:40, S144:17, S144:40, S144:85, S144:104, S144:123, S145:131, S146:26, S146:44, S146:65, S148:17, S148:57, S148:75, S148:79, S148:82, S148:87, S149:35, S149:50, S149:100, S150:39, S150:96, S150:111, S152:90, S153:64, S155:32, S155:33, S159:10, S159:29, S159:48, S159:73, S168:13, S168:38, S168:85, S168:102, S171:12, S171:49, S171:68, S171:83, S171:105, S172:7, S180:40, S180:61, S182:11, S182:28, S183:8, S183:25, S183:48, S183:69, S184:18, S184:33, S184:47, S184:68, S184:93, S184:115, S184:133, S186:21, S186:39, S186:53, S186:72, S186:87, S186:100, S186:113, S186:126, S186:152, S186:167, S186:198, S186:211, S186:225, S186:238, S186:269, S186:282, S186:295, S186:310, S186:329, S186:349, S186:377, S186:401, S186:429, S186:449, S186:470, S190:26, S190:36, S190:47, S190:55, S190:66, S190:75, S190:86, S190:91, S190:102, S190:114, S190:125, S190:146, S190:157, S190:166, S190:177, S190:186, S190:197, S190:206, S190:217, S190:228, S190:239, S190:255, S190:263, S190:274, S190:317, S190:328, S190:337, S190:348, S190:357, S190:368, S190:372, S190:402, S190:408, S190:419, S190:429, S190:440, S190:454, S190:465, S190:486, S190:497, S190:504, S190:515, S190:519, S190:550, S190:556, S190:567, S190:577, S190:588, S190:599, S190:610, S190:619, S190:630, S190:639, S194:15, S195:15, S195:107, S196:15, S196:43, S196:76, S198:9, S198:40, S199:17, S199:40, S199:85, S199:104, S199:123, S200:131, S201:26, S201:44, S201:65, S203:17, S203:57, S203:75, S203:79, S203:82, S203:87, S204:35, S204:50, S204:100, S205:39, S205:96, S205:111, S207:8, S207:28, S207:49, S212:14, S212:18, P273:113, P275:37, P294:305, P543:90, P547:231, P548:125, P549:96, P561:90, P562:64 |
| CURDATE | S006:686, S007:543, S007:582, S007:583, S007:584, S007:585, S007:586, S008:545, S008:584, S008:585, S008:586, S008:587, S008:588, S009:1973, S009:2038, S009:2050, S009:2062, S009:2086, S010:34, S017:74, S019:174, S019:195, S019:213, S019:265, S019:284, S031:103, S035:57, S036:42, S063:14, S071:32, S071:51, S072:53, S072:76, S072:96, S171:14, S180:95, S180:99, P229:2617, P229:2659, P245:48, P245:274, P251:85, P251:86, P270:114, P270:115, P270:369, P270:795, P275:47, P288:540, P288:541, P288:642, P288:643, P288:742, P288:743, P324:361, P324:367, P330:415, P331:43, P331:71, P331:331, P331:428, P357:409, P357:504, P357:521, P360:537, P385:1225 |
| DATE_ADD | S061:67, S061:71, S061:72, S061:75, S061:76, S061:78, S061:79, S061:86, S061:88, S061:89, S061:98, S061:101, S061:103, S061:104, S061:106, S061:107, S061:114, S061:115, S061:118, S172:67, S172:71, S172:72, S172:75, S172:76, S172:78, S172:79, S172:86, S172:88, S172:89, S172:98, S172:101, S172:103, S172:104, S172:106, S172:107, S172:114, S172:115, S172:118, S187:82, P324:367 |
| DATE_FORMAT | S189:187, P218:213, P218:365, P262:3464, P262:3465, P339:125, P339:126, P339:253, P339:254 |
| DATE_SUB | S019:195, S019:213, S019:284, S071:51, S072:76, S072:96, P228:529, P229:2617, P229:2659, P273:328, P273:351, P310:255, P316:262, P357:409, P357:504, P357:521 |
| DAYOFWEEK | S061:71, S061:72, S061:78, S061:79, S061:88, S061:89, S061:106, S061:107, S061:115, S172:71, S172:72, S172:78, S172:79, S172:88, S172:89, S172:106, S172:107, S172:115, S187:27, S188:52, P386:1165, P386:1166 |
| DELETE alias FROM | S021:15, S022:24, S065:7, S065:23, S070:66, S177:8, S177:24, S211:17, P342:849 |
| DELIMITER | S009:407, S010:6, S010:21, S010:28, S010:44, S010:50, S010:69, S010:75, S010:92, S010:98, S010:180, S011:7, S011:16, S011:22, S011:31, S011:37, S011:46, S011:52, S011:67, S011:73, S011:97, S011:103, S011:124, S011:130, S011:146, S018:30, S019:223, S019:249, S019:255, S019:310, S023:171, S023:196, S023:220, S023:240, S023:249, S023:272, S023:277, S023:295, S024:37, S024:67, S024:107, S024:194, S025:135, S025:165, S025:207, S025:294, S031:131, S031:168, S035:83, S035:117, S036:68, S036:102, S050:158, S050:240, S071:22, S071:77, S131:116, S131:132, S132:242, S132:294, S154:158, S154:240, S183:116, S183:132, S184:242, S184:294, S187:8, S187:87, P230:382, P293:218, P293:240, P313:69, P313:87, P313:131, P313:149, P406:155, P406:158, P406:159, P406:160, P418:363 |
| DESCRIBE | S001:39, S002:40, S013:49, S045:10, S046:51, S059:20, S073:52, S080:22, S081:37, S139:56, S140:146, S145:107, S146:116, S148:173, S149:66, S149:70, S152:57, S152:119, S153:25, S153:104, S167:10, S169:54, S170:23, S173:52, S174:21, S175:53, S194:56, S195:146, S200:107, S201:116, S203:173, S204:66, S204:70, P293:137, P496:193, P497:219, P561:57, P561:119, P562:25, P562:104 |
| ENUM | S001:12, S005:295, S005:382, S005:459, S006:222, S006:382, S006:459, S007:113, S007:114, S007:124, S007:380, S007:460, S007:491, S008:115, S008:116, S008:126, S008:382, S008:462, S008:493, S009:33, S009:169, S009:177, S009:259, S009:312, S009:367, S009:368, S009:400, S009:445, S009:484, S009:537, S009:540, S009:611, S009:612, S009:635, S009:639, S009:715, S009:758, S009:998, S009:1005, S009:1013, S009:1064, S009:1068, S009:1071, S009:1191, S009:1358, S009:1369, S009:1429, S009:1434, S009:1484, S009:1511, S009:1685, S009:1802, S009:1830, S009:1923, S009:1978, S009:1979, S014:26, S018:17, S018:68, S018:115, S018:118, S018:162, S019:23, S019:39, S020:19, S020:132, S020:142, S020:189, S020:207, S023:28, S023:35, S030:10, S030:14, S031:13, S039:36, S042:36, S042:101, S044:8, S044:15, S044:18, S044:22, S044:34, S044:43, S046:13, S046:22, S060:13, S061:9, S061:10, S062:16, S062:23, S062:61, S062:106, S063:19, S063:20, S063:70, S068:10, S070:196, S070:206, S070:253, S070:271, S074:8, S079:56, S079:107, S093:6, S093:22, S097:3, S097:6, S099:7, S099:12, S113:32, S115:18, S115:44, S115:65, S118:6, S119:15, S124:20, S124:48, S124:49, S124:50, S131:13, S131:33, S131:35, S131:55, S132:21, S132:36, S132:73, S132:137, S133:173, S133:356, S133:435, S134:112, S134:143, S134:445, S134:470, S134:570, S140:18, S140:69, S141:55, S143:16, S143:17, S143:45, S144:24, S144:25, S144:45, S148:22, S153:67, S159:13, S160:10, S168:16, S168:23, S168:61, S168:106, S169:9, S169:16, S169:19, S169:23, S169:35, S169:44, S171:19, S171:20, S171:70, S172:9, S172:10, S173:14, S173:23, S182:15, S183:13, S183:33, S183:35, S183:55, S184:21, S184:36, S184:73, S184:137, S186:173, S186:356, S186:435, S190:112, S190:143, S190:445, S190:470, S190:570, S195:18, S195:69, S196:55, S198:16, S198:17, S198:45, S199:24, S199:25, S199:45, S203:22, P275:76, P334:118, P547:238, P547:241, P548:132, P548:135, P562:67 |
| FIND_IN_SET | P218:181, P218:333, P218:1099, P218:1269, P218:1365, P218:2046, P218:2139, P218:2238, P219:575, P219:713, P219:891, P219:1259, P219:1345, P219:1453, P219:1585, P219:1691, P240:661, P240:833, P242:87, P253:344, P253:357, P270:124, P270:162, P306:39, P306:93, P306:160, P308:147, P324:336, P324:373, P342:243, P342:2043, P375:462, P375:612, P375:918 |
| GROUP_CONCAT | S005:713, S005:714, S005:715, S006:766, S006:767, S006:768, S010:60, S023:232, S209:32, P218:593, P218:594, P218:1781, P218:1782, P262:1270, P262:1299, P262:3461, P306:52, P315:251, P336:126, P342:148 |
| IFNULL | P245:47, P245:273, P288:540, P288:541 |
| INSERT IGNORE | S004:18, S046:36, S052:64, S052:77, S061:29, S061:65, S061:96, S065:12, S065:28, S065:31, S065:34, S065:37, S065:40, S065:43, S065:46, S066:64, S066:68, S066:72, S130:18, S131:92, S135:139, S135:148, S135:155, S135:161, S135:170, S135:180, S135:190, S135:230, S135:236, S137:14, S137:27, S137:57, S137:62, S137:67, S137:71, S140:94, S140:131, S144:304, S144:319, S144:322, S144:325, S144:329, S144:332, S144:335, S144:339, S144:342, S144:345, S148:129, S148:133, S148:140, S148:147, S148:154, S149:53, S156:64, S156:77, S172:29, S172:65, S172:96, S173:37, S177:13, S177:29, S177:32, S177:35, S177:38, S177:41, S177:44, S177:47, S178:65, S178:69, S178:73, S183:92, S187:61, S192:14, S192:27, S192:57, S192:62, S192:67, S192:71, S195:94, S195:131, S199:304, S199:319, S199:322, S199:325, S199:329, S199:332, S199:335, S199:339, S199:342, S199:345, S203:129, S203:133, S203:140, S203:147, S203:154, S204:53, S207:63, S207:71, P237:490, P237:499, P237:508, P253:633, P253:642, P253:651, P253:660, P544:139, P544:148, P544:155, P544:161, P544:170, P544:180, P544:190, P544:230, P544:236 |
| JSON_EXTRACT | S069:172, S137:154, S137:155, S192:154, S192:155 |
| LAST_INSERT_ID | S098:52, P275:29 |
| MONTH | S061:76, S061:104, S172:76, S172:104, S187:73, P288:416, P288:420, P314:38, P314:171, P314:330, P314:354, P342:972, P343:134 |
| NOW | S010:82, S011:11, S011:26, S011:63, S019:232, S019:244, S023:180, S028:13, S031:149, S035:100, S036:16, S036:85, S042:224, S042:225, S042:260, S042:382, S046:37, S064:85, S069:170, S069:337, S081:50, S131:93, S131:94, S131:95, S131:96, S131:97, S131:98, S131:99, S131:122, S131:129, S131:171, S135:140, S135:141, S135:142, S135:149, S135:156, S135:162, S135:163, S135:164, S135:165, S135:171, S135:172, S135:173, S135:174, S135:175, S135:181, S135:182, S135:183, S135:184, S135:185, S135:191, S135:192, S135:193, S135:230, S135:237, S137:161, S140:165, S144:391, S145:142, S146:154, S148:207, S149:93, S150:21, S150:154, S150:210, S173:38, S183:93, S183:94, S183:95, S183:96, S183:97, S183:98, S183:99, S183:122, S183:129, S183:171, S189:13, S189:26, S189:282, S192:161, S195:165, S199:391, S200:142, S201:154, S203:207, S204:93, S205:21, S205:154, S205:210, P220:187, P228:529, P229:927, P251:1154, P251:1351, P259:1819, P259:1927, P259:3531, P266:105, P266:139, P270:492, P270:541, P270:1661, P271:156, P271:195, P273:61, P273:328, P273:351, P275:46, P276:47, P310:68, P310:70, P310:255, P312:416, P312:417, P314:295, P315:319, P315:345, P316:154, P316:176, P316:177, P316:262, P320:807, P330:176, P330:511, P339:255, P342:1299, P343:450, P349:118, P357:438, P357:459, P362:589, P362:626, P362:643, P362:679, P362:680, P371:506, P371:535, P372:205, P372:283, P376:332, P376:366, P376:367, P387:103, P387:160, P387:376, P414:179, P544:140, P544:141, P544:142, P544:149, P544:156, P544:162, P544:163, P544:164, P544:165, P544:171, P544:172, P544:173, P544:174, P544:175, P544:181, P544:182, P544:183, P544:184, P544:185, P544:191, P544:192, P544:193, P544:230, P544:237, P552:195, P553:130, P563:128, P563:151, P563:172 |
| ON DUPLICATE KEY | S015:145, S017:103, S018:214, S039:110, S040:190, S050:43, S050:66, S062:73, S062:81, S062:123, S084:32, S103:52, S103:72, S103:82, S103:97, S103:104, S103:113, S103:122, S103:133, S103:140, S103:147, S103:154, S103:164, S103:173, S103:182, S103:187, S112:14, S112:25, S112:35, S112:45, S119:51, S123:11, S123:18, S125:11, S125:18, S145:143, S146:155, S148:208, S149:94, S150:155, S154:43, S154:66, S168:73, S168:81, S168:123, S182:51, S188:38, S200:143, S201:155, S203:208, S204:94, S205:155, P288:1027, P312:324, P315:91, P317:213, P327:75, P552:141, P552:230 |
| REGEXP | P320:477, P320:497, P346:126 |
| SET FOREIGN_KEY_CHECKS | S007:618, S008:620, S009:18, S009:2114, S012:60, S069:140, S069:143, S070:10, S070:309, S134:644, S190:644 |
| SHOW COLUMNS | S152:49, P259:2804, P334:82, P337:50, P371:349, P384:227, P543:165, P543:214, P561:49 |
| SHOW TABLES | S135:265, S141:102, S141:103, S152:18, S152:44, S153:17, S196:102, S196:103, P259:2782, P259:2787, P259:2820, P355:540, P543:69, P544:265, P550:192, P556:130, P561:18, P561:44, P562:17, P564:94 |
| TIMESTAMPDIFF | S011:79, S011:83, S024:49, S024:53, S025:147, S025:151, P270:115, P270:795, P288:617, P316:177, P339:255, P362:680, P376:367 |
| TINYINT | S005:35, S005:73, S005:89, S005:101, S005:113, S005:124, S005:135, S005:160, S005:184, S005:196, S005:207, S005:225, S005:226, S005:227, S005:228, S005:229, S005:230, S005:231, S005:234, S005:308, S005:343, S005:360, S005:497, S006:35, S006:73, S006:89, S006:101, S006:113, S006:124, S006:135, S006:160, S006:183, S006:195, S006:206, S006:235, S006:270, S006:271, S006:272, S006:273, S006:274, S006:275, S006:276, S006:279, S006:343, S006:360, S006:497, S007:42, S007:70, S007:123, S007:187, S007:280, S007:294, S007:309, S007:330, S007:365, S007:402, S007:427, S007:477, S007:519, S007:532, S008:44, S008:72, S008:125, S008:189, S008:282, S008:296, S008:311, S008:332, S008:367, S008:404, S008:429, S008:479, S008:521, S008:534, S009:98, S009:136, S009:140, S009:144, S009:220, S009:267, S009:269, S009:271, S009:272, S009:273, S009:276, S009:316, S009:319, S009:322, S009:364, S009:402, S009:480, S009:511, S009:541, S009:544, S009:613, S009:615, S009:671, S009:757, S009:881, S009:973, S009:1014, S009:1043, S009:1044, S009:1114, S009:1140, S009:1313, S009:1370, S009:1426, S009:1493, S009:1608, S009:1609, S009:1610, S009:1665, S009:1750, S009:1774, S009:1831, S009:1832, S009:1860, S009:1925, S009:1950, S009:1951, S009:1952, S009:1953, S015:19, S015:58, S016:39, S016:41, S016:45, S016:46, S016:47, S016:54, S016:102, S016:108, S016:116, S017:27, S018:19, S018:62, S018:110, S020:38, S020:43, S020:50, S020:129, S020:209, S023:36, S023:41, S027:11, S029:10, S032:13, S039:14, S039:37, S039:38, S040:32, S042:33, S060:16, S060:17, S060:33, S063:72, S063:91, S063:92, S063:93, S063:94, S070:193, S070:273, S073:42, S077:24, S084:12, S085:19, S093:7, S103:12, S103:25, S113:29, S117:10, S119:18, S120:20, S127:24, S132:22, S132:23, S132:37, S132:52, S133:26, S133:43, S133:63, S133:76, S133:90, S133:103, S133:116, S133:134, S133:157, S133:181, S133:201, S133:215, S133:228, S133:246, S133:247, S133:248, S133:249, S133:250, S133:251, S133:252, S133:255, S133:317, S133:336, S133:475, S134:34, S134:70, S134:142, S134:222, S134:332, S134:352, S134:423, S134:532, S134:533, S134:534, S134:553, S134:594, S134:614, S134:634, S140:21, S140:22, S140:82, S140:111, S141:11, S141:24, S144:210, S153:68, S153:69, S159:16, S159:17, S159:33, S171:72, S171:91, S171:92, S171:93, S171:94, S175:43, S182:18, S184:22, S184:23, S184:37, S184:52, S186:26, S186:43, S186:63, S186:76, S186:90, S186:103, S186:116, S186:134, S186:157, S186:181, S186:201, S186:215, S186:228, S186:246, S186:247, S186:248, S186:249, S186:250, S186:251, S186:252, S186:255, S186:317, S186:336, S186:475, S190:34, S190:70, S190:142, S190:222, S190:332, S190:352, S190:423, S190:532, S190:533, S190:534, S190:553, S190:594, S190:614, S190:634, S195:21, S195:22, S195:82, S195:111, S196:11, S196:24, S199:210, S207:53, P275:85, P542:212, P562:68, P562:69 |
| TRUNCATE TABLE | P342:121, P342:503, P342:520 |
| UNSIGNED | S009:634, S009:638, S009:642, S009:643, S009:644, S009:645, S009:646, S009:647, S009:1742, S009:1743, S009:1744, S009:1745, S009:1746, S009:1747, S009:1748, S009:1749, S017:71, S030:9, S030:13, S030:17, S030:18, S030:19, S030:20, S030:21, S030:22, S031:18, S034:13, S034:17, S034:21, S034:25, S034:29, S034:33, S034:37, S034:41, S074:4, S079:22, S079:39, S111:16, S111:33, S113:11, S113:37, S124:10, S124:21, S124:45, S124:46, S127:43, P346:126 |
| YEAR | S061:75, S061:103, S111:60, S172:75, S172:103, S180:95, S180:99, S187:72, P270:72, P270:649, P270:1165, P270:1332, P275:176, P288:415, P288:417, P288:477, P288:648, P288:743, P308:275, P314:32, P314:166, P314:317, P314:332, P314:349, P342:972, P342:1498, P343:135, P385:1132, P385:1155 |
