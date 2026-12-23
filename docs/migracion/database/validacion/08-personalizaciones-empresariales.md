# Personalizaciones y dependencias del PHP

[Índice B](README.md) · [Inventario A](../README.md) · [Fuentes S y P](../06-migraciones.md)

## Evidencia de código

Revisión estática del árbol PHP local con HEAD 9dd3f3e. Se mantiene la reserva de [M00.1](../../inventario.md) sobre cambios locales. Se buscaron variantes de empresa, nombres de tablas y columnas, comparaciones literales, consultas alternativas y rutas de integración en controladores, modelos, servicios, vistas y tareas programadas. Los IDs P y S remiten a rutas relativas del catálogo A. Las líneas corresponden al árbol leído, sin afirmar qué revisión está desplegada.

Las ramas acreditadas dependen del tipo institucional, capacidades, IDs de catálogos y textos. La búsqueda dirigida no demostró una condición que asigne inequívocamente una rama a E001 o E002 por identidad. La ausencia de esa prueba no excluye código dinámico o configuración externa. Ambas significa que se debe contrastar el consumidor compartido en las dos, sin atribuir uso efectivo.

| Caso | Módulo | Alcance | Evidencia | Comportamiento estático e inferencia |
| --- | --- | --- | --- | --- |
| B01 | Organización | Ambas | P319:290–312, P324:71–120, P342:632–637, vista P488:46–52 | El tipo institucional cambia validación y campo de cargo. Ambos esquemas contienen position y posiciones. P342:236 usa el primero aunque la FK de employees apunta al segundo. |
| B02 | Remuneración | Ambas | P385:71–99,221–224,543 y P342:243–244 | Selección por tipo institucional, posición, tipo de planilla o ficha individual. Elegibilidad por lista y situación 1, descripción o nulo. |
| B03 | Marcación y bono | Ambas | employees.marca_asistencia y tiene_bono_asistencia, P240:212–214,404–406, P221:538, P385:122–129, P445:168–205 | DEFAULT 0 en E001 y 1 en E002. El alta PHP usa 0 al faltar marca. El motor expone marca y bono como variables distintas. |
| B04 | Jornada | E002 y brecha en E001 | S127, P327:31, P364:116–117, P366:437–442, P368:65–66,100–101, P506:207–219 | Solo E002 declara almuerzo flexible y minutos. El cálculo admite reserva a cero, pero una consulta directa de campos ausentes puede fallar antes. |
| B05 | Duplicados | E001 y brecha en E002 | E001 línea 3, P374:65–81, P315:389–401, P567:217 | Tras procesar grupos se llama a sp_detect_duplicates. Solo consta en E001. Agrupa por record_hash, conserva como original el menor ID y marca duplicados. La excepción capturada devuelve cero. |
| B06 | Integración de asistencia | E002 y brecha en E001 | S020, P259:3203–3236, P372:172–306 | Se consulta y escribe resumen y detalle que solo aparecen en E002. La disponibilidad de un menú no demuestra uso. |
| B07 | Alertas y horas extra | Ambas, objetos adicionales en E002 | P365:99,388,497, P371:662, S019, catálogo de vistas y triggers | Aprobación y rechazo presentes en ambas. E002 agrega consultas de alertas y riesgo. La búsqueda de supervisor usa un objeto sin DDL. |
| B08 | Acumulados | Ambas | P343:270–330, P262:3493, S094 | Consolidación por IDs de concepto 1, 2 y 3 y patrones de descripción, incluido ISR. Falta tipo_planilla_id en acumulados_por_empleado. |
| B09 | Décimo tercer mes | Ambas | P386:670–673,1040–1061, P342:1408, P259:667–674, P226:985–986 | Ruta especial por código XIII_MES u otra descripción literal y variables disponibles. Pantalla e informe contemplan frecuencia 8. |
| B10 | Préstamos y acreedores | Ambas | P253:623–667, P386:796–862, P259:3471, P342:1807–1860 | Relaciones por tipos 1 y 2, frecuencia 1, situación 1 y acumulado 22. El nombre de la relación de acumulados no coincide con la tabla encontrada. Selección de cuota distinta al cierre. |
| B11 | Vacaciones | E001 y brecha en E002 | S063:104, S180:60, P385:946–975,1174–1188,1204 | Solo E001 declara vacation_balances y vacation_general_totals. Si falta una fila hay cálculo alternativo. Una excepción PDO puede devolver cero. |
| B12 | Comprobantes | Ambas | P262:893–910,1062–1064,1571–1580, P246:633, P226:114, P260:107 | El tipo institucional modifica campos del reporte, comprobante y formatos contables. No se confirmó plantilla exclusiva por empresa. |
| B13 | Conectores | Ambas | P362:380,487–513, P376:44, P381:27,72,97, P567:117–156 | Adaptación de asistencia Base44 y servicio de exportación. El proceso recorre bases activas y considera una reserva. Sin prueba de activación individual. |
| B14 | Cargos anteriores | E002 | S089 y employees, P324:59–61,239–243, P345:698–702 | Persisten id_cargo e id_funcion junto a cargo_id y funcion_id. Los JOIN citados leen el par de la posición. No acreditan consumo directo del par antiguo de employees. |
| B15 | Copia de reproceso | Ambas | P342:121–198, S101 y ordinales 7 y 19 del detalle y su copia | Copia permanente sin clave de ejecución. Cambia de departamento a organigrama y de unidad textual a referencia decimal por posición. |
| B16 | Cierre y acceso | Ambas y MASTER | P295:61–149, P259:2782–2829, P342:706–766, tenants y planilla_cabecera | Se comprueban tablas y campos opcionales de cierre y auditoría. La selección de empresa activa no demuestra autorización del usuario. |
| B17 | Extensiones de expediente | Ambas | S119, P241:14, P325:10–12, P445:564–575, P446:576–595 | Catálogo y valores de campos adicionales con secciones de alta y edición. No consta qué campos utiliza cada instalación. |

## Trazabilidad de consumidores

| ID | Ruta relativa |
| --- | --- |
| P221 | app/Controllers/Admin/EmployeeImportController.php |
| P226 | app/Controllers/AsientosContablesPDFGenerator.php |
| P240 | app/Controllers/Employee.php |
| P241 | app/Controllers/EmployeeAdditionalFieldController.php |
| P246 | app/Controllers/ExcelReportController.php |
| P253 | app/Controllers/LoanController.php |
| P259 | app/Controllers/PayrollController.php |
| P260 | app/Controllers/PlanillaContableExcelGenerator.php |
| P262 | app/Controllers/ReportController.php |
| P295 | app/Core/TenantResolver.php |
| P315 | app/Models/AttendanceRecord.php |
| P319 | app/Models/Company.php |
| P324 | app/Models/Employee.php |
| P325 | app/Models/EmployeeAdditionalField.php |
| P327 | app/Models/EmployeeDailySchedule.php |
| P342 | app/Models/Payroll.php |
| P343 | app/Models/PayrollAccumulationsProcessor.php |
| P345 | app/Models/PayrollDetail.php |
| P362 | app/Services/Attendance/AttendanceSyncService.php |
| P364 | app/Services/Attendance/Calculators/AttendanceCalculator.php |
| P365 | app/Services/Attendance/Calculators/LegalComplianceChecker.php |
| P366 | app/Services/Attendance/Calculators/OvertimeCalculator.php |
| P368 | app/Services/Attendance/Calculators/WorkScheduleResolver.php |
| P371 | app/Services/Attendance/OvertimeApprovalService.php |
| P372 | app/Services/Attendance/PayrollAttendanceIntegrator.php |
| P374 | app/Services/Attendance/RecordsProcessor.php |
| P376 | app/Services/CalendarSyncService.php |
| P381 | app/Services/InnovaExportService.php |
| P385 | app/Services/PlanillaConceptCalculator.php |
| P386 | app/Services/PlanillaConceptCalculatorSecure.php |
| P445 | app/Views/admin/employees/create.php |
| P446 | app/Views/admin/employees/edit.php |
| P488 | app/Views/admin/payroll/show_detail.php |
| P506 | app/Views/admin/templates/reference_create.php |
| P567 | scripts/cron/process_attendance_pipeline.php |

P319::isEmpresaConPosiciones consulta el perfil institucional. P385::setVariablesColaborador y P342::getPayrollDetails lo aplican a tramos distintos. P259::checkAccumulationTablesExist, hasClosureFields y registerAuditTrail son comprobaciones de capacidad, sin prueba de que una instalación use otra rama. P567::getActiveTenants y switchTenant delimitan la selección en el trabajo de asistencia. Estas diferencias y las [17 referencias](07-referencias-pendientes-m00-2-a.md) requieren pruebas funcionales separadas.

La [matriz SaaS](09-matriz-reglas-saas.md) conserva los mismos identificadores y completa riesgo, confianza, dependencias y prueba.
