# INNOVA Planillas · M00.1 · Inventario técnico y funcional

20 de diciembre de 2026 · [Seguimiento](../../TODOS.md) · [Plan](../../INNOVA-Planillas-Migracion.md) · [Criterios](../../ROADMAP.md)

## Resumen ejecutivo

El MVC PHP concentra el cálculo en `Payroll::processPayroll`, el cierre en `Payroll::closePayroll` y el reproceso en `Payroll::reprocessPayroll`. La ruta por empleado tiene su propio algoritmo en `PayrollController::processEmployeeRegeneration`. El cierre usa el detalle guardado, el catálogo de conceptos y los préstamos vigentes. Los acumulados que produce vuelven a entrar en fórmulas posteriores. Por ello una comparación limitada al neto no detectaría diferencias en cuotas, acumulados ni conceptos manuales.

**Prioridad propuesta.** Antes de reconstruir el motor, validar con Nómina qué debe sobrevivir a un reproceso y cómo se asignan las cuotas. Las confirmaciones parciales, la selección de cuotas y las fórmulas que devuelven cero son los puntos con mayor impacto potencial. Las secciones de flujo y transacciones detallan la evidencia.

### Alcance y reproducibilidad

- Origen de solo lectura `S:\laragon60\www\planilla-innova`. Rutas relativas a esa raíz. Las referencias indican líneas del árbol local. El 20 de diciembre no se detectó Git en el destino. El 21 de diciembre se verificó que `S:\chatgpt\innova-planillas` es la raíz de su propio repositorio y que las referencias locales `main` y `origin/main` coinciden en `c9fca46`. El usuario confirmó el primer push.
- `git rev-parse --short HEAD` → `9dd3f3e`. `git log -1 --format="%H %cs"` → `9dd3f3e3ce76d8458670b86cf6432f3e1ed87431`, 2026-09-13. `git describe --tags --always` devolvió el hash corto. `git --no-optional-locks status --short -uno` mostró 5.816 modificados sin incluir archivos sin seguimiento. `git diff --ignore-cr-at-eol --stat HEAD` no mostró diferencias en R, C, P, A, F, E y `config/version.php`, definidos abajo. No se extrapola al resto del árbol. Se omitió la configuración global y de sistema de Git solo en estos procesos por restricción de lectura del perfil.
- Versión declarada **3.5.18**, fecha interna 2026-01-15 en `config/version.php:4–8`. `app/Helpers/VersionHelper.php:12–15,48–76` prioriza `APP_VERSION`. Versión desplegada sin confirmar.
- `git ls-files -- "*.php" "*.sql" "composer.json"` enumeró 2.145 rutas. **360 archivos únicos analizados** mediante búsqueda de símbolos, llamadas, SQL embebido, transacciones y efectos, con lectura dirigida de las ramas críticas. La enumeración Git no mide la cobertura. El recuento excluye documentación del destino, código de terceros y archivos solo listados.
- Corpus reproducible con `Get-ChildItem` recursivo para PHP de `app/` en los ocho directorios de la tabla, más `app/Config/WizardConfig.php`. Fuera de `app/` se incluyeron los dos pares `index.php` y `.htaccess`, versión, manifiesto y bloqueo Composer, cuatro JS de `assets/javascript/modules/payroll/`, seis PHP directos de `scripts/cron/`, su PS1, `scripts/sync_pending_licenses.php`, dos PHP de `bin/` y once pruebas enumeradas abajo. Total 328 + 32. Sin ejecutar PHP, servicios, pruebas, consultas ni instalaciones. Sin abrir secretos, archivos de entorno, nóminas, adjuntos, respaldos ni volcados.
- **Lectura del documento.** Las descripciones de llamadas y consultas son evidencia estática. Los niveles de complejidad, riesgos y consecuencias son inferencias. Las propuestas se identifican explícitamente. Los nombres de tablas expresan lo que espera el código, sin verificar existencia, restricciones ni datos.

## Arquitectura actual

| Clave | Archivo de referencia |
|---|---|
| R | `app/Core/App.php` |
| C | `app/Controllers/PayrollController.php` |
| P | `app/Models/Payroll.php` |
| A | `app/Models/PayrollAccumulationsProcessor.php` |
| F | `app/Services/PlanillaConceptCalculator.php` |
| E | `app/Services/PlanillaConceptCalculatorSecure.php` |

`.htaccess:8` y `public/.htaccess:5` reescriben hacia `index.php?url=…`. El `index.php` raíz inicia sesión, carga Composer e invoca `App::run`. `public/index.php:3–10` llama a `Bootstrap::init` y construye App, sin llamada explícita a `run`. R:13–20 separa inicialización y despacho. No se conoce la raíz web publicada.

```mermaid
flowchart TD
    Web["index.php"] --> R["App.run y parseUrl"]
    R --> Otros["setup / crear-empresa / api / webhooks / backoffice"]
    R --> Panel["panel y mapa de controladores"]
    Panel --> C["PayrollController"]
    C --> V["Vistas PHP y AJAX"]
    C --> P["Payroll"]
    C --> I["Regeneración individual"]
    P --> F["PlanillaConceptCalculator"]
    I --> F
    P --> A["PayrollAccumulationsProcessor"]
    F --> D["Database / PDO"]
    A --> D
    P --> D
    D --> T["TenantResolver"]
    T --> M["MasterDatabase / tenants"]
    D --> B["MySQL operativo"]
```

R:23–106,905–977,1237–1323,1367–1382 interpreta segmentos, verbo y alias, con despacho especial y dinámico. R:1329–1365 define `checkRoutePermissions` y delega en `PermissionMiddleware::requirePermissionWithAdminBypass`. Esto no demuestra cobertura de cada ruta. `app/Core/Controller.php:9–28,91` expone PDO y renderizado. `app/Core/Model.php:13–25` usa el contenedor `Database`. C:25–58 instancia modelos y reglas y renderiza `admin/payroll/index`.

### Empresas y conexiones

1. `app/Controllers/Admin.php:43–51,95–101,149–159` resuelve empresa y reinicia la instancia de conexión. `app/Core/TenantResolver.php:26–51` prueba primero el parámetro `tenant`, luego `tenant_db` de sesión. `loadTenant` consulta la base maestra por nombre de base y estado activo (118–149).
2. `resolveByCompanyCode` (61–108) consulta `tenants` por licencia, RUC, ID o slug, exige `ACTIVE` y persiste la selección. `app/Core/MasterDatabase.php:13–62` contempla DSN MySQL y PostgreSQL. No se determinó el motor efectivo de la maestra.
3. `app/Core/Database.php:13–92` resuelve al construir el singleton. Usa configuración de empresa o configuración MySQL predeterminada y abre PDO MySQL. `resetInstance` permite reconstruir la conexión. `scripts/cron/process_attendance_pipeline.php:121–156` recorre empresas activas y agrega una base predeterminada. La selección web y la de procesos periódicos requieren verificaciones separadas.

**Inferencia.** La resolución de una base activa por sí sola no acredita membresía. **Propuesta.** Validar aislamiento en sesión, caché, documentos y procesos automáticos con dos empresas y el mismo ID de empleado antes de cualquier corte.

## Inventario de directorios

| Ruta | PHP analizados en app | Responsabilidad y evidencia |
|---|---:|---|
| `app/Controllers/` | 56 | Acciones HTTP y también SQL directo en C, `LiquidationController` y `VacationController`. Incluye `Admin/` y `Webhooks/`. |
| `app/Models/` | 50 | CRUD, consultas, cálculo y cierres en P, A, `PayrollDetail`, `EmployeeManualConcept`. |
| `app/Services/` | 33 | F, E, `Attendance/`, `DocumentGenerators/`, licencias y exportación. |
| `app/Core/` | 26 | R, Bootstrap, MVC base, conexiones, almacenamiento por empresa, adaptadores e importación SQL. |
| `app/Middleware/` | 3 | `AuthMiddleware`, `BackofficeAuthMiddleware` y `PermissionMiddleware`. |
| `app/Helpers/` | 3 | `JavaScriptHelper`, `PermissionHelper` y `VersionHelper`. |
| `app/Libraries/` | 1 | Otro `PlanillaConceptCalculator.php`. P:273–276 instancia explícitamente la clase de Services. |
| `app/Views/` | 155 | `admin/`, `backoffice/`, `wizard/`, `timeclock/`, `reports/`, layouts, componentes, errores e inicio. |
| `app/Config/` | 1 | `WizardConfig.php` para el asistente. |
| `config/`, `vendor/`, `public/` | — | Versión, configuración referida por Database, autoload y entrada alternativa. |
| `assets/`, `plugins/`, `dist/`, `js/`, `css/`, `img/`, `images/`, `tcpdf/` | — | Recursos de interfaz y copias locales. Véanse layout y vista de planillas. No se confirmó el uso de cada copia. |
| `storage/`, `exports/` | — | Almacenamiento asociado a `app/Core/TenantStorage.php` y archivos de `InnovaExportService:411–421`. Contenido excluido. |
| `bin/`, `scripts/`, `tests/`, `pruebas/` | — | Utilidades, trabajos y verificaciones detallados más abajo. |
| `database/`, `databases/` | — | Nombres observados como `database/migrations/`, `database/tenant_schema.sql` y `databases/migration_new_acumulados_structure.sql`. Sin análisis de esquemas en M00.1. |
| `admin/`, `legacy/`, `docs/`, `documentation/` | — | Entradas adicionales como `admin/index.php` y `legacy/registrar_empresa.php`, calculadora histórica y documentación. Solo listado, vigencia incierta. |

## Tecnologías y dependencias

`composer.json` exige PHP ≥8.0 y PSR-4 `App\` hacia `app/`. `composer.lock` fija las versiones siguientes. No prueban qué está instalado en producción.

| Paquete | Requisito | Bloqueo | Evidencia funcional |
|---|---|---|---|
| `nxp/math-executor` | ^2.3 | 2.3.7 | E:8–9,36,582 |
| `tecnickcom/tcpdf` | ^6.10 | 6.10.0 | `ReportController::generatePayrollPDF` |
| `phpoffice/phpspreadsheet` | 1.28.0 | 1.28.0 | `ExcelReportController` e importadores en `Controllers/Admin/` |
| `phpmailer/phpmailer` | ^6.9 | 6.11.1 | `ReportController::enviarComprobanteEmail` |
| `phpoffice/phpword` | ^1.4 | 1.4.0 | `EmployeeDocumentController::generate` y generadores Word |

`app/Views/layouts/admin.php:355–392,589` carga jQuery con alternativa CDN 3.6.0, Bootstrap, AdminLTE, DataTables y Responsive, Select2, Toastr, SweetAlert2 11, Moment 2.29.4, configuración regional española, Date Range Picker, GSAP 3.12.5 y `js/tenant-storage-manager.js`. `app/Views/admin/payroll/index.php:484,512–513` entrega la ruta y carga `index.js` e `index-mass-email.js`. Hay dependencia de recursos remotos y de scripts específicos de vista.

## Módulos y dependencias

**Clasificación analítica de 18 módulos.** Una fila agrupa una capacidad y sus rutas afines. Se cuentan una vez los alias, importadores y variantes de reporte. Evidencia base en R:23–106 y `app/Views/admin/`. En esta tabla los controladores corresponden a `app/Controllers/` y los modelos a `app/Models/`. Complejidad estimada según escrituras cruzadas, dependencia temporal, variantes y efectos externos. No es una estimación de horas.

| ID | Capacidad | Evidencia y dependencia principal | Complejidad inferida |
|---|---|---|---|
| 01 | Empresas, alta y licencias | `WizardController`, `WizardModel`, `BackofficeController`, `CompanyController`, `LicenseGenerator` y TenantResolver → maestra, empresa y registro externo | Alta por aislamiento y provisión |
| 02 | Acceso, roles y auditoría | `Admin`, `UserController`, `RoleController`, `ActivityLogController`, R:888,1337 → sesión, permisos y empresa | Alta por alcance transversal |
| 03 | Organización y presupuesto | `OrganizationalController`, `Position`, `Cargo`, `Funcion`, `Partida`, `CuentaContable` y `PartidaPresupuestaria` → empleado y detalle P:235–242 | Media por referencias compartidas |
| 04 | Empleados y salarios | `Employee`, `Admin/EmployeeImportController`, `EmployeeAdditionalFieldController`, `EmployeePayrollSalary` → F:40–100,1217–1227 y E:1371 | Alta por vigencias y excepciones |
| 05 | Expediente y documentos | `EmployeeFileController`, `EmployeeFileAttachment`, `EmployeeDocumentController::generate` (244–317) → empleado, empresa, PDF y Word | Alta por archivos y plantillas |
| 06 | Horarios y calendario | `Schedule`, `Admin/PersonalScheduleController`, `BusinessCalendarController` y `CalendarSyncService` → jornadas y feriados | Alta por reglas de fecha |
| 07 | Marcaciones y asistencia | `Timeclock`, `AttendanceController`, `AttendanceDeviceController`, `AttendanceApiConfigController` → registros, cálculos y ausencias | Muy alta por fuentes y reprocesos |
| 08 | Horas extra | `OvertimeApprovalController`, `OvertimeApprovalHistory` y servicios `OvertimeApprovalService` en Services y Attendance → E:217–244 | Alta por aprobación y variantes |
| 09 | Catálogos de nómina | `TipoPlanillaController`, `FrecuenciaController`, `SituacionController` → elegibilidad en P:1080–1162 | Media por relaciones múltiples |
| 10 | Conceptos y fórmulas | `ConceptController`, `EmployeeManualConceptController`, F y E → salarios, datos adicionales, asistencia, históricos y deducciones | Muy alta por evaluación dinámica |
| 11 | Acreedores y descuentos | `CreditorController` y `DeductionController` → `deductions` por empleado y acreedor en E:749–764 | Alta por identificadores y fórmulas |
| 12 | Préstamos | `LoanController`, `Loan` y `LoanInstallment` → E:796–862, P:1792–2003 y C:3440 | Muy alta por asignación y reversión |
| 13 | Planillas y ajustes | C, P, `PayrollDetail` y `PayrollConcept` → conceptos, detalle, estados y cierres | Muy alta por caminos de escritura |
| 14 | Acumulados y XIII mes | A, `AcumuladoController`, `Admin/AccumulatedImportController`, `TipoAcumuladoController`, `XIIIMesPeriodoTrimestralCalculator` → E:979–988 y F:186 | Muy alta por historia y factores |
| 15 | Liquidaciones | `LiquidationController:605–699,771–895` → bajas, cálculos, histórico, cabecera y detalle propios | Muy alta por generación y reversión |
| 16 | Vacaciones | `VacationController:363,809,896–1020,1456–1512`, `VacationBalanceService` → solicitudes, saldo, P::create y detalle | Alta por saldo y planilla vinculada |
| 17 | Informes, comprobantes y estimación | `ReportController`, `PDFReportController`, `ExcelReportController`, `AnnualPayrollEstimateController:105` → datos reales, correo y simulación P:2026 | Alta por salidas y cálculo paralelo |
| 18 | Contabilidad e intercambio | `AsientosContablesPDFGenerator`, `PlanillaContableExcelGenerator`, `InnovaExportController` y `InnovaExportService:83–120,411–421` → detalle, organigrama y archivos | Alta por conciliación externa |

```mermaid
flowchart LR
    EMP["Empresa y organización"] --> RR["Empleado y salarios"]
    RR --> FO["Conceptos y fórmulas"]
    CAL["Horarios y calendario"] --> AS["Asistencia y horas aprobadas"]
    AS --> FO
    DE["Descuentos y préstamos"] --> FO
    FO --> PA["Planilla y detalle"]
    ES["Vacaciones y liquidaciones"] --> PA
    PA --> CI["Cierre"]
    CI --> AC["Acumulados"]
    AC --> FO
    CI --> CU["Cuotas pagadas"]
    PA --> SA["Informes, comprobantes y exportación"]
```

El retorno de acumulados a fórmulas representa lectura histórica. Las salidas son acciones disponibles sobre datos de planilla. No se encontró una llamada directa desde el cierre a correo, banco o exportación.

## Flujo de procesamiento de planillas

Prefijo HTTP `/panel/payrolls`, alias `/panel/payroll` en R:74,106. Despacho POST en R:905–977. La interfaz usa `assets/javascript/modules/payroll/index.js`, en adelante J. Vistas en `app/Views/admin/payroll/`, incluidos `create.php`, `index.php`, `show.php`, `show_detail.php`, `edit.php` y `edit-details.php`.

```mermaid
stateDiagram-v2
    [*] --> PENDIENTE : store
    PENDIENTE --> PROCESADA : process
    PROCESADA --> PENDIENTE : toPending o markPending
    PROCESADA --> PENDIENTE : reprocess inicia
    PENDIENTE --> PROCESADA : reprocess completa processPayroll
    PROCESADA --> PROCESADA : regenerateEmployee
    PROCESADA --> CERRADA : close
    CERRADA --> PROCESADA : reopen
```

El diagrama representa transiciones exitosas de los métodos indicados. `cancel` escribe `ANULADA` por otra vía (C:457–469, P:843–866). C:232–272 también admite estado al editar. No se presupone una máquina de estados única.

### Desde la creación hasta el detalle

1. **Alta.** POST al prefijo o `/store` → C::store (97–147). Requiere descripción, tipo activo, fecha y período con inicio anterior al fin. Lee frecuencia. P::create (52–80) inserta `planilla_cabecera` en `PENDIENTE` y devuelve el ID con transacción propia.
2. **Inicio.** J:1037 solicita `/{id}/process/{tipo}`. Aunque R admite omitir el tipo, C::process (313–365) lo exige, comprueba actividad y `canProcess` (P:941) y actualiza el tipo si difiere. Libera sesión, emite JSON y hace `flush` antes de invocar P. El cálculo continúa en la petición. J:1069,1360 consulta `/{id}/progress`. C:1447–1540 cuenta empleados, detalles y conceptos, y declara finalizado al observar `PROCESADA`. La respuesta inicial no acredita éxito.
3. **Selección normal.** P:91–108,217–258 abre transacción, verifica pendiente, elimina detalles de la cabecera y selecciona `employees` por `FIND_IN_SET` sobre `tipo_planilla_id`. Admite situación 1, descripción que contiene «activ» o situación nula. Une `position`, `cargos`, `funciones`, `cuentas_contables`, `schedules`, `situaciones` y `tipos_planilla`. Sin empleados lanza excepción. P:301 sustituye situación nula por 1. **Riesgo inferido** de incluir descripciones como «inactivo» por coincidencia parcial.
4. **Elegibilidad.** P:264–315 ordena `concepto` por tipo y concepto, construye una calculadora y recorre empleados y conceptos. `validateConceptConditions` (1080–1162) consulta `concepto_tipos_planilla`, `concepto_situaciones` si se valida situación y `concepto_frecuencias`. Rechaza relaciones requeridas ausentes o sin coincidencia. Las consultas repetidas dentro del doble bucle sugieren costo creciente por empleado y concepto.
5. **Contexto salarial.** E:365–381 asigna `INIPERIODO`, `FINPERIODO` y `FECHA`. F::setVariablesColaborador consulta empleados y `posiciones`. Para institución pública usa sueldo de posición. En la otra rama busca salario por tipo, individual y respaldo de posición (F:40–100,221–224). `getSalarioByTipoPlanilla` (1217–1227) filtra `employee_payroll_salaries` activo con fin nulo o al menos `CURDATE()` y ordena por inicio descendente. No se observa filtro de inicio contra la fecha de planilla. F:115–116,186–188 usa antigüedad y datos del XIII mes.
6. **Evaluación.** F hereda de E. E:33–48,96–315,340–358,396–399 registra funciones y variables en MathExecutor, carga conceptos y resuelve referencias. E:563–648 distingue número, vacío, expresión y fórmula multilínea. Las asignaciones cambian variables y una expresión sin asignación devuelve resultado. E:709–717 detecta dependencia cíclica. E:586–589 y P:341–345 tienen salidas a cero ante errores. Es necesario distinguir error de cero legítimo en la futura conciliación.
7. **Deducciones y entradas externas al motor.** E:121–146,749–764 resuelve `ACREEDOR` en `deductions`. `CUOTAPRESTAMO` y `CUOTASPRESTAMOS` comparten método para préstamos activos, cuota pendiente o generada, filtrada por vencimiento si hay fechas, ordenada por fecha y número con `LIMIT 1` (796–862). E:979–988,1057–1060 lee `acumulados_por_empleado`, separando historia con planilla cero y períodos solapados. E:1096–1291,1339–1376 consulta `attendance_calculations`, `attendance_absence_log`, autorización de extras y campos adicionales.
8. **Persistencia.** P:335–390 prefiere valor fijo positivo, evalúa fórmula en la otra rama, limita negativos a cero y admite cero si `monto_cero` lo permite. Escribe `planilla_detalle` con empleado, concepto, tipo, unidad y referencias laborales. Usa `round($monto, 4)`. P::getPayrollStats (875–901) resta D de A. El cierre también distingue P patronal (A:183–194).
9. **Manuales.** P:283–288,398–468 aplica `EmployeeManualConcept::getActiveForPayroll` (`app/Models/EmployeeManualConcept.php:438–463`) por fecha, tipo y frecuencia. Admite valor fijo o fórmula y guarda importes positivos redondeados a cuatro decimales. `markMultipleAsApplied` (500–518) cambia estado, planilla y fecha en `employee_manual_concepts` de una sola aplicación al finalizar (P:488–498).
10. **Ajustes.** C:1023–1358 controla `canEdit`, que permite pendiente y procesada (P:950–953). `PayrollValidationRules::validateConceptForEmployee` y `PayrollDetail::validateValueRange` intervienen en la edición. `PayrollDetail::updateValue` (748–772) guarda importe y metadata JSON. Añadir, retirar, recalcular y restaurar siguen otros métodos. La reconstrucción por borrado del detalle exige validar la conservación de esos ajustes.

### Cierre, acumulación y préstamos

- `close` comprueba `PROCESADA` en C:386–403 antes de P::closePayroll (708–738). El modelo instancia A, no su método privado homónimo de P:1220. A:19–21 obtiene la conexión del mismo singleton que P. A:83–118 ejecuta detalle, consolidación y actualización de cabecera en ese orden.
- A:125–175 toma mes y año de `planilla_cabecera.fecha` y frecuencia de cabecera. `processDetailedAccumulations` borra por planilla en `acumulados_por_empleado` y lee detalle no cero unido a `concepto`. A:29–75,181–228 consulta `conceptos_acumulados` y `tipos_acumulados` activos. Multiplica el importe por cada factor. Para código `CONCEPTO` usa el nombre del concepto. Sin configuraciones intenta guardar monto original y el tipo puede ser nulo.
- `processConsolidatedAccumulations` (A:257–396) reemplaza `acumulados_por_planilla` por empleado. Clasifica sueldos mediante IDs 1, 2 y 3, representación y descuentos mediante textos como seguro social, educativo e ISR. Agrupa con `HAVING` de asignaciones o deducciones positivas. Guarda categorías, totales y neto. A:445–463 marca fecha, usuario y `acumulados_generados`.
- P::markLoanInstallmentsAsPaid (1792–1881) selecciona combinaciones distintas de empleado, concepto, importe, acreedor y fórmula para D positivas con acreedor. Por cada combinación busca la primera cuota pendiente de préstamo activo del empleado y acreedor por vencimiento y número. Actualiza `loan_installments` con estado pagada, planilla y fecha. `checkAndUpdateLoanCompletion` (1953–1970) marca `loans` pagado al agotarse las pendientes. P:724–736 cambia cabecera a `CERRADA` y confirma o revierte.
- **Riesgo inferido.** La selección de cierre no exige coincidencia de importe ni rango del período y no incluye estado generada. La fórmula sí admite generadas y limita por período. Verificar cuotas vencidas, dos préstamos para un mismo acreedor y cuotas de igual valor antes de fijar equivalencias.

### Reproceso y rutas alternativas

J:1289–1326 envía las opciones como 1 o 0. C:523–587 exige `PROCESADA`, permite cambiar a otro tipo activo y anuncia el inicio antes de P::reprocessPayroll. P:1169–1213 cambia a `PENDIENTE` y vuelve a `processPayroll`.

| Validar situación | Usar salario previo | Comportamiento observado en P:108–258,308–328,1183–1197,1740–1775 |
|---|---|---|
| Sí | No | Valores predeterminados del controlador. Borra detalles, selecciona empleados actuales y aplica filtro de situación por concepto. |
| No | No | Mantiene selección normal de empleados, omite el filtro de situación por concepto. |
| Sí | Sí | Borra detalle antes de intentar recuperar salario desde el mismo detalle. No hay garantía de recuperar el importe anterior. |
| No | Sí | Conserva inicialmente el detalle, trunca `temp_planilla_detalle`, copia filas de la planilla y borra originales. Reconstruye empleados desde la copia y obtiene el mayor importe salarial identificado multiplicado por dos. Reemplaza `SUELDO` si es positivo. |

**Regeneración individual.** C:1555–1654 exige procesada y recibe `employee_id`. C:1654–1982 borra y reconstruye solo ese empleado, valida conceptos y consulta manuales mediante `getActiveForEmployee`. Para `monto_calculo = 1` y fórmula con `CUOTAPRESTAMO(` puede insertar una línea por cuota del período mediante `getAllLoanInstallments` e `insertConceptDetail` (1733–1756,3414–3505). El cálculo masivo llama al método de E con límite de una cuota.

**Reapertura.** C:2494–2564,2698–2767 elimina acumulados por empleado y planilla cuando existen, limpia campos de cierre y llama a P::revertLoanInstallmentsToPending (1894–1931). `checkAndReactivateLoan` (1987–2003) reactiva préstamos no anulados con pendientes. Después cambia a procesada y registra auditoría si existe `planilla_auditoria` (C:2816–2841). P::reopenPayroll (754–827) es una implementación separada con transacción y borrado de `planillas_acumulados_consolidados` y `acumulados_por_planilla`. C::reopen no la invoca.

## Matriz de transacciones y efectos

Rutas POST relativas a `/panel/payrolls`. Las pruebas citadas son archivos localizados en `tests/` o `pruebas/`, no resultados de ejecución. Las operaciones principales modifican la base operativa. El correo y la exportación tienen acciones separadas.

| Operación | Ruta y controlador | Servicio o símbolo | Tablas y escrituras | Transacción y efectos externos | Prueba disponible | Duda |
|---|---|---|---|---|---|---|
| Cálculo | `/{id}/process/{tipo}` C::process | P::processPayroll, F, E | Reemplaza `planilla_detalle`, cambia `planilla_cabecera` y `employee_manual_concepts` | P:478–498 confirma por empleado con inserciones salvo modo de copia, abre otra transacción y confirma estado al final. JSON anticipado y sondeo | `test_secure_calculator.php` parcial | ¿Cómo recuperar un corte entre confirmaciones? |
| Cierre | `/{id}/close` C::close, J:720 | P::closePayroll, A::processPayrollAccumulations y cuotas | Reemplaza `acumulados_por_empleado` y `acumulados_por_planilla`, actualiza `loan_installments`, `loans` y cabecera | P:711–738 una transacción explícita. Sin envío directo observado | `test_planilla_closure.php` y `test_complete_reopen_workflow.php` | ¿Qué impide dos cierres simultáneos tras validar en C? |
| Reproceso | `/{id}/reprocess/{tipo}` C::reprocess | P::reprocessPayroll → processPayroll | Borra detalle salvo rama de copia, cambia estado y reconstruye. Usa `temp_planilla_detalle` en esa rama | Borrado y cambio previos fuera de la transacción de cálculo. `TRUNCATE` y reinicio en P:121–131. JSON anticipado | `test_payroll_states.php` solo relacionado, sin llamada directa identificada | ¿Se preservan manuales, tipo y salario al fallar? |
| Regeneración | `/{id}/regenerate-employee` C::regenerateEmployee | C::processEmployeeRegeneration | Borra e inserta detalle del empleado | Transacción C:1658–1982, respuesta con totales | `test_regenerate_route.php` | ¿Debe coincidir con el masivo para varias cuotas? |
| Reapertura | `/{id}/reopen` C::reopen | C::rollbackAccumulatedData y P::revertLoanInstallmentsToPending | Acumulados, cuotas, préstamos, cabecera y auditoría | Reversiones anteriores a `beginTransaction` de C:2539 y auditoría posterior al `commit` de 2560 | `test_payroll_rollback.php` y flujo completo | ¿Cómo conciliar un fallo intermedio? |
| Volver a pendiente | `/{id}/toPending` o `/{id}/markPending` | C::deleteAllPayrollRecords y A::deletePayrollAccumulations | Borra detalle y acumulados, limpia cierre, cambia estado y audita | C:2414–2431 elimina antes y audita después. C:2663–2679 incluye ambas llamadas dentro | `test_final_pending_functionality.php`, `test_pending_records_deletion.php` | ¿Cuál se usa por empresa y qué tablas de respaldo existen? |
| Anulación | `/{id}/cancel` C::cancel | P::cancelPayroll | Borra `planilla_conceptos` y detalle por `cabecera_id`, anula y pone totales a cero | P:843–866 transacción propia | Sin prueba directa identificada | ¿Es compatible `cabecera_id` con `planilla_cabecera_id`? |

**Otros límites a verificar.** `VacationController::generatePayroll` usa P::create con confirmación propia antes de insertar líneas. `LiquidationController::generatePayroll` crea cabecera, líneas y actualiza `employee_terminations` por separado. Ambos métodos `revertPayroll` abren transacciones (módulos 15 y 16). `PayrollAttendanceIntegrator::processPayrollAttendance` (44–103) captura errores por empleado y puede confirmar el resto. **Propuesta.** Acordar qué operaciones permiten resultados parciales. Para cierre y reversión exigir una unidad coherente de cabecera, acumulados, cuotas y auditoría, con control de concurrencia y reintentos. Registrar envíos pendientes y ejecutarlos de forma idempotente tras confirmar.

## Integraciones, procesos CLI y automatismos

| Origen | Recorrido y efectos observados |
|---|---|
| Asistencia por API | `app/Services/Attendance/ApiClient.php:42–109` ofrece consultas y actualizaciones. `AttendanceSyncService:102–133,431,554–587,641` lee marcaciones, guarda `attendance_raw_data`, busca duplicados por hash, crea registros con `AttendanceRecord` y escribe `attendance_sync_log`. Hay referencias a Base44. `AttendanceDeviceController` también usa cURL. |
| Webhooks | R:1560–1594 dirige `/webhooks/api` a `Webhooks/ApiWebhookController::receive`. `processAttendanceEvent` y `processEmployeeEvent` insertan en `attendance_raw_data` y registran resultado (142–225). Confirmar consumo posterior por tipo. |
| Asistencia y planilla | C::processAttendance (3203–3239) llama a `app/Services/Attendance/PayrollAttendanceIntegrator`. Genera resumen, mapea conceptos y guarda `payroll_attendance_summary` y `payroll_attendance_details` (124–150,190,272,324). E lee cálculos y ausencias directamente. No se deduce que esta acción sea requisito de cada cálculo. |
| Calendario | `app/Services/CalendarSyncService.php:55–165,308–353` incluye consulta a API, procesamiento de entidades, eliminación por año y `calendar_sync_log`. Confirmar modo de sincronización activo. |
| Alta y licencias | `WizardModel`, `LicenseGenerator` y `LicenseValidator` contienen llamadas cURL. `WizardController` invoca envío de correo. `scripts/sync_pending_licenses.php` llama a `LicenseGenerator::retryRegistration`. |
| Comprobantes | J:1700 e `index-mass-email.js:181` usan `/panel/reports/enviar-comprobante-email`. `ReportController::enviarComprobanteEmailAjax` y `enviarComprobanteEmail` (663–801) generan y envían mediante PHPMailer. Repetir puede generar otro envío. |
| Contabilidad y archivos | `app/Services/InnovaExportService.php::generateExportFile` consulta cabecera, tipo, frecuencia, detalle, empleados, conceptos y organigrama. Escribe en `exports/innova` (411–421). PDF y Excel son salidas adicionales de informes. No se comprobó transmisión bancaria ni contabilización remota. |

En `scripts/cron/` se identificaron los siguientes trabajos por lectura de código. No se consultó el programador del sistema.

- `crear_tareas_asistencias.ps1:93–99,135–142` configura tareas de Windows para `sync_attendance.php` cada 15 minutos y `process_attendance_pipeline.php` cada 25. Son intervalos propuestos por el script, sin evidencia de instalación.
- `sync_attendance.php` usa `AttendanceSyncService` y `RecordsProcessor`. `process_attendance_pipeline.php:121–156,217,290` selecciona empresas, procesa registros a detalle y calcula asistencia. También instancia `AbsenceDetector`. `process_attendance_records.php` separa el procesamiento de registros.
- `manual_sync_range.php` sincroniza por rango. `end_of_day_processing.php` usa horarios diarios, calendario, registros, cabecera, detalle y calculadora. `test_cron_setup.php` referencia los trabajos. `test_pipeline.bat` solo se localizó por nombre.
- `bin/migrate-tenants.php` invoca `TenantMigrationSystem::status`, `migrateAll` y `rollback`. `bin/test-migration-system.php` usa PDO y `SqlImporter::importFile`. Ninguno se ejecutó. No se identificó en estos trabajos una invocación directa al cálculo, cierre o reproceso de planillas.

## Pruebas localizadas

| Archivos incluidos en el recuento | Alcance observado y limitación |
|---|---|
| `tests/test_planilla_closure.php`, `tests/test_complete_reopen_workflow.php` | Invocan `closePayroll` y consultan datos. El segundo usa reflexión, cambios de estado y confirmaciones. No acredita que recorra la ruta HTTP completa. |
| `tests/test_payroll_rollback.php`, `tests/test_new_acumulados_system.php` | Acceso a reversión por reflexión y a `processPayrollAccumulations`. Pueden modificar datos. |
| `tests/test_acumulados.php`, `tests/test_pending_records_deletion.php`, `tests/test_final_pending_functionality.php` | Consultas sobre empleados, acumulados y registros. El último contiene borrado. |
| `pruebas/test_secure_calculator.php`, `pruebas/test_xiii_mes_trimestral.php` | Ejercitan la calculadora base y cálculo trimestral. El segundo incluye inserción y limpieza de fecha temporal. |
| `pruebas/test_payroll_states.php`, `pruebas/test_regenerate_route.php` | Consultas de estados y despacho mediante `App::run`. No demuestran equivalencia entre rutas. |

Otros candidatos solo por nombre, fuera del recuento de pruebas revisadas, incluyen `test_isr_formula.php`, `test_tenant_auth.php` y `scripts/test_attendance_calculations.php`. No se detectó `extends TestCase` en el corpus ni llamada directa de prueba a `reprocessPayroll`. No se verificó cobertura, automatización en CI ni éxito. **Propuesta.** Usar posteriormente una base desechable con datos sintéticos y dobles de correo, API y archivos.

## Riesgos técnicos y validaciones pendientes

Las prioridades son inferencias de impacto. Las verificaciones son recomendaciones para revisión posterior. No se atribuyen incidentes a producción.

| Prioridad | Evidencia | Consecuencia posible y validación recomendada |
|---|---|---|
| Crítica | P:478–527,1193–1213 | El cálculo puede devolver falso tras revertir el último tramo. El reproceso devuelve ese resultado y solo intenta restaurar estado en la rama de excepción. Ensayar interrupciones tras cada confirmación y conciliar detalle, estado y manuales de una sola aplicación. |
| Crítica | P:121–158,176–198,503–520 | `TRUNCATE` tiene implicaciones de confirmación en MySQL. Las lecturas de la copia no siempre filtran planilla. Confirmar si es temporal por conexión y ensayar dos reprocesos concurrentes. P:130 invoca `inTransaction` sobre el contenedor de `app/Core/Model.php:15`. `app/Core/Database.php:208–230` no expone ese método en la ruta de recuperación. |
| Crítica | C:2532–2564, P:1807–1867, E:828–855 | Una interrupción de reapertura o una cuota distinta puede desalinear el préstamo. Comparar identificadores de cuota, importes y estado antes y después de repetir el cierre. |
| Alta | F:115–116,1217–1227, E:563–589, P:375,448 | Fecha actual, cálculos en flotante y errores convertidos en cero dificultan reproducir históricos. Conservar período, entradas, fórmula vigente, unidad, precisión y punto de redondeo. |
| Alta | P:243–244, C:1474–1486 | Progreso usa igualdad de tipo y situaciones presentes en `concepto_situaciones`. El motor usa lista de tipos y filtro de actividad. Comparar denominadores con empleados de varios tipos. |
| Alta | A:270–345, P:849–853, F:55, P:236 | IDs y textos de clasificación, `position` frente a `posiciones` y claves distintas de cabecera pueden variar entre empresas. Contrastar nombres con definiciones en M00.2. |
| Alta | R:881–888, TenantResolver:26–51, proceso periódico:121–156 | Validar autorización de la empresa elegida y el alcance de la base por defecto en tareas automáticas. |
| Alta | Archivos locales `ReportController` 4.087 líneas, C 3.571, `AttendanceController` 3.015, `AcumuladoController` 2.310 y P 2.150, contando segmentos separados por salto de línea | El tamaño junto con SQL en controladores y algoritmos duplicados dificulta aislar cambios. Comparar cálculo masivo, regeneración, simulación, liquidación y vacaciones por línea antes de consolidar reglas. |

### Alcance aún no demostrado

- **Operaciones y desarrollo.** Confirmar versión y revisión desplegadas, diferencias locales restantes, entrada web activa, uso de `admin/` y `legacy/`, calendarios reales, proveedores y programación instalada. No se conoce la cobertura de clientes ni los responsables funcionales designados.
- **Nómina y contabilidad, como interlocutores propuestos.** Validar significado de las opciones de reproceso, duplicación del monto salarial, tratamiento de manuales, selección de cuotas, códigos por cliente y efectos esperados de reapertura. Confirmar si existen integraciones posteriores a la generación de archivos.
- **Siguiente tarea recomendada tras revisión.** En M00.2 contrastar la maestra y las bases operativas con las definiciones disponibles. Priorizar aislamiento de `temp_planilla_detalle`, claves de detalle, tablas de acumulados, campos opcionales de cierre y auditoría, relaciones de cuotas y automatismos de base. Distinguir definiciones existentes de metadatos que exigirían autorización. No se realizó esa revisión ni el catálogo M00.3.

**Cierre de M00.1.** Inventario aprobado el 21 de diciembre de 2026. Se conservan las incertidumbres de la revisión estática. No se certifica ejecución ni paridad funcional. Sin cambios en código o datos. La investigación estructural continúa en el [inventario de bases de datos](database/README.md).
