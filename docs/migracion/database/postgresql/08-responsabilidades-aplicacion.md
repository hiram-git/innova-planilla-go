# M00.2-C · Responsabilidades

[Índice](README.md) · [Siguiente · Estrategia de migración](09-estrategia-migracion.md)

## C.8 · Distribución candidata

| Responsable | Decide o ejecuta | Límite comprobable |
|---|---|---|
| Go | Autorización, casos de uso, transacción y totales completos | Dominio reproducible sin SQL, HTTP ni reloj implícito |
| PostgreSQL | Integridad, persistencia decimal, exclusión y consultas por conjuntos | Sin duplicar cálculo de nómina en disparadores |
| Motor de reglas en Go | Elegibilidad, precedencia y políticas por vigencia | Detectar lagunas o solapamientos, conservar versión elegida |
| Motor de fórmulas en Go | Expresión tipada, dependencias y decimales | Lista permitida, sin efectos externos, ciclo o división inválida bloquean publicación |
| Trabajos | Lotes, recuperación y entregas por empresa | Reusar casos de uso, registrar intento y acuse |
| React | Edición, navegación, filtros, presentación de conflictos | Sin autoridad sobre permisos, importes o totales globales |

## Inventario B · 17 observaciones

[Consumidores y líneas](../validacion/08-personalizaciones-empresariales.md) y [clasificación de B](../validacion/09-matriz-reglas-saas.md). Se conserva la confianza de B. Cada cambio sustituye una dependencia observada por una responsabilidad verificable. La decisión sigue abierta.

| ID | Alcance y evidencia | Actual | Categoría y candidato | Riesgo / confianza | Decisión y prueba |
| --- | --- | --- | --- | --- | --- |
| B01 | Ambas · P319:290–312, P324:71–120, P342:632–637, vista P488:46–52 | El tipo institucional cambia validación y campo de cargo. Ambos esquemas contienen position y posiciones. P342:236 usa el primero aunque la FK de employees apunta al segundo. | TENANT_CONFIGURATION · Perfil de organización y correspondencia de plazas | Alto / Alta | D02 T37 |
| B02 | Ambas · P385:71–99,221–224,543 y P342:243–244 | Selección por tipo institucional, posición, tipo de planilla o ficha individual. Elegibilidad por lista y situación 1, descripción o nulo. | PAYROLL_POLICY · Precedencia de fuentes y criterios de inclusión por vigencia | Crítico / Alta | D05 T25 |
| B03 | Ambas · employees.marca_asistencia y tiene_bono_asistencia, P240:212–214,404–406, P221:538, P385:122–129, P445:168–205 | DEFAULT 0 en E001 y 1 en E002. El alta PHP usa 0 al faltar marca. El motor expone marca y bono como variables distintas. | TENANT_CONFIGURATION · Predeterminados de alta y reglas de elegibilidad separadas | Alto / Alta | D10 T37 |
| B04 | E002 y brecha en E001 · S127, P327:31, P364:116–117, P366:437–442, P368:65–66,100–101, P506:207–219 | Solo E002 declara almuerzo flexible y minutos. El cálculo admite reserva a cero, pero una consulta directa de campos ausentes puede fallar antes. | ATTENDANCE_POLICY · Reglas de pausa por turno y excepción diaria | Alto / Alta | D05 T12 |
| B05 | E001 y brecha en E002 · E001 línea 3, P374:65–81, P315:389–401, P567:217 | Tras procesar grupos se llama a sp_detect_duplicates. Solo consta en E001. Agrupa por record_hash, conserva como original el menor ID y marca duplicados. La excepción capturada devuelve cero. | INTEGRATION · Declarar capacidad de deduplicación por adaptador y registrar fallo separado | Crítico / Alta | D07 T23 |
| B06 | E002 y brecha en E001 · S020, P259:3203–3236, P372:172–306 | Se consulta y escribe resumen y detalle que solo aparecen en E002. La disponibilidad de un menú no demuestra uso. | FEATURE_FLAG · Habilitar el flujo solo con dependencias verificadas y permiso | Crítico / Alta | D10 T23 |
| B07 | Ambas, objetos adicionales en E002 · P365:99,388,497, P371:662, S019, catálogo de vistas y triggers | Aprobación y rechazo presentes en ambas. E002 agrega consultas de alertas y riesgo. La búsqueda de supervisor usa un objeto sin DDL. | LEGAL_POLICY · Límites por jurisdicción y vigencia, aprobación por rol | Alto / Media | D05 T22 |
| B08 | Ambas · P343:270–330, P262:3493, S094 | Consolidación por IDs de concepto 1, 2 y 3 y patrones de descripción, incluido ISR. Falta tipo_planilla_id en acumulados_por_empleado. | BUSINESS_RULE · Catálogo de clasificaciones con equivalencias por versión | Crítico / Alta | D06 T28 |
| B09 | Ambas · P386:670–673,1040–1061, P342:1408, P259:667–674, P226:985–986 | Ruta especial por código XIII_MES u otra descripción literal y variables disponibles. Pantalla e informe contemplan frecuencia 8. | FORMULA · Expresión y períodos de devengo versionados por vigencia | Crítico / Alta | D04 T39 |
| B10 | Ambas · P253:623–667, P386:796–862, P259:3471, P342:1807–1860 | Relaciones por tipos 1 y 2, frecuencia 1, situación 1 y acumulado 22. El nombre de la relación de acumulados no coincide con la tabla encontrada. Selección de cuota distinta al cierre. | PAYROLL_POLICY · Mapa de conceptos y prioridad de cuotas por acreedor | Crítico / Alta | D06 T29 |
| B11 | E001 y brecha en E002 · S063:104, S180:60, P385:946–975,1174–1188,1204 | Solo E001 declara vacation_balances y vacation_general_totals. Si falta una fila hay cálculo alternativo. Una excepción PDO puede devolver cero. | UNKNOWN · Fuente de saldo seleccionable tras conciliación aprobada | Crítico / Alta | D05 T31 |
| B12 | Ambas · P262:893–910,1062–1064,1571–1580, P246:633, P226:114, P260:107 | El tipo institucional modifica campos del reporte, comprobante y formatos contables. No se confirmó plantilla exclusiva por empresa. | REPORT_TEMPLATE · Plantillas versionadas por tipo y empresa | Alto / Alta | D10 T40 |
| B13 | Ambas · P362:380,487–513, P376:44, P381:27,72,97, P567:117–156 | Adaptación de asistencia Base44 y servicio de exportación. El proceso recorre bases activas y considera una reserva. Sin prueba de activación individual. | INTEGRATION · Registro de adaptadores, ámbito y reintento por empresa | Crítico / Media | D10 T35 |
| B14 | E002 · S089 y employees, P324:59–61,239–243, P345:698–702 | Persisten id_cargo e id_funcion junto a cargo_id y funcion_id. Los JOIN citados leen el par de la posición. No acreditan consumo directo del par antiguo de employees. | LEGACY · Equivalencia de campos durante transición | Alto / Media | D02 T40 |
| B15 | Ambas · P342:121–198, S101 y ordinales 7 y 19 del detalle y su copia | Copia permanente sin clave de ejecución. Cambia de departamento a organigrama y de unidad textual a referencia decimal por posición. | SCHEMA_DRIFT · Definir correspondencia explícita y aislar cada ejecución | Crítico / Alta | D06 T27 |
| B16 | Ambas y MASTER · P295:61–149, P259:2782–2829, P342:706–766, tenants y planilla_cabecera | Se comprueban tablas y campos opcionales de cierre y auditoría. La selección de empresa activa no demuestra autorización del usuario. | CORE · Membresía obligatoria y control de cierre único | Crítico / Alta | D09 T30 T36 |
| B17 | Ambas · S119, P241:14, P325:10–12, P445:564–575, P446:576–595 | Catálogo y valores de campos adicionales con secciones de alta y edición. No consta qué campos utiliza cada instalación. | TENANT_CONFIGURATION · Definición de campos por empresa con permisos por rol | Medio / Media | D10 T37 |

Por categoría hay tres configuraciones de empresa, dos políticas de nómina, dos integraciones y diez categorías con un caso cada una. Por impacto hay diez observaciones críticas, seis altas y una media.

Cada versión de configuración identifica alcance autorizado, intervalo de vigencia, aprobador, motivo y versión anterior. Un cambio de plantilla no modifica resultados históricos. Diferenciar capacidad técnica, permiso y plan comercial. LEGACY, UNKNOWN y SCHEMA_DRIFT requieren aclaración antes de crear opciones de producto.
