# M00.2-C · Objetos programables

[Índice](README.md) · [Siguiente · Integridad e índices](04-integridad-indices.md)

## C.3 · D07

[Catálogos E001](../validacion/03-estructura-e001.md) y [E002](../validacion/04-estructura-e002.md), [comparación](../validacion/05-comparacion-e001-e002.md). Confianza alta en cuerpos visibles y media en qué consumidor los invoca. MASTER sin objetos de estas clases declarados.

| Procedimiento y línea E001 / E002 | Efecto | Propuesta y diferencia | Impacto y prueba |
|---|---|---|---|
| sp_get_grouped_records 22 / 31 | Agrupa marcas | Consulta sqlc ordenada con agrupación SQL, Go fija lote y desempate | A orden T15 |
| sp_mark_records_processed 39 / 48 | Cambia estado de marcas | Go controla transacción y UPDATE condicionado devuelve IDs realmente cambiados | C doble consumo T23 |
| sp_validate_attendance_completeness 53 / 62 | Contrasta marcas y horario | Go evalúa política versionada y devuelve causas por jornada | A omisiones T23 |
| sp_detect_duplicates 3 / ausente | Agrupa por huella y conserva menor ID, P374 puede confundir error con cero | Go dirige lote, SQL clasifica por grupo con orden estable y fallo explícito | C doble marca T23 |
| sp_daily_alerts_summary ausente / 3 | Resume alertas | Agregado SQL con día local fijado por trabajo Go | A corte diario T12 T21 |
| sp_get_employee_active_alerts ausente / 17 | Filtra alertas activas | Go autoriza empleado y consulta sqlc filtra estado | A visibilidad T21 |

## Vistas y disparadores

Las 12 vistas comunes incluyen dos proyecciones de acumulación y décimo, y diez de asistencia, alertas y aprobaciones. Las cinco adicionales de E002 cubren alertas activas, por tipo, estadísticas por empleado, riesgo legal y resumen de integración. Revisar una por una contra el catálogo enlazado. Mantener como vista de lectura cuando compartan granularidad y permisos, parametrizar fechas y alcance desde Go en las demás. Revisar propietario, privilegios de tablas y acceso por rol antes de sustituir DEFINER (Q26, T21). Evitar fijar tasas o límites legales en la vista.

| Líneas E001 / E002, ambas | Evento visible | Sustitución candidata y diferencia | Impacto y prueba |
|---|---|---|---|
| 235,244 / 244,253 | Dos actualizaciones previas de alerta fechan reconocimiento y resolución | Transición única que conserva primera fecha si se aprueba esa política | A historia T22 |
| 313,328 / 322,337 | Actualización exige motivo y fecha aprobación, alta fija estado extra | Go valida transición y CHECK protege estado final, error con código estable | A aprobación T22 |
| 387 / 396 | Actualización calcula pausa y exceso | Motor Go con turno fechado y regla explícita para cruce de día | C minutos T12 T22 |
| 510,531 / 519,540 | Alta y edición derivan día, hora y huella | Normalización única antes de persistir, comparar huella histórica sin cambiarla en silencio | C deduplicación T23 |

Seis de siete coinciden normalizados. El mensaje de rechazo difiere, comprobar consumidores por texto. Elegir un solo responsable de cada efecto para evitar doble aplicación. No aparecen funciones almacenadas ni eventos en las tres extracciones. Confianza baja sobre ausencia real. Contrastar calendario externo y P567 antes de sustituir tareas por trabajos Go con clave de lote (A, T23).
