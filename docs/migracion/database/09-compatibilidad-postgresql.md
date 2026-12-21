# Compatibilidad preliminar con PostgreSQL

[Índice](README.md) · [Referencias por archivo](06-migraciones.md) · [Consultas](07-consultas-sql.md)

**Alcance A.** Inventario de construcciones observadas y opciones candidatas. No se eligieron tipos de destino, no se ejecutaron pruebas de compatibilidad y no se diagnosticó una instancia PostgreSQL. La complejidad y el riesgo son estimaciones técnicas. Algunas expresiones existen en ambos motores con diferencias semánticas.

| MySQL o aplicación | Fuente y línea | Módulo | Alternativa candidata | Complejidad | Riesgo funcional | Prueba posterior |
|---|---|---|---|---|---|---|
| CREATE DATABASE IF NOT EXISTS y selección por DSN | P355:187,707 | Alta | Provisión separada con catálogo y conexión específica | Alta | Crítico, crear en otra empresa | Alta repetida e interrupción |
| InnoDB, charset y COLLATE | S009:1532,1816 | Transversal | Codificación UTF-8 y reglas de comparación explícitas | Alta | Alto, equivalencia de nombres | Acentos, mayúsculas y orden |
| AUTO_INCREMENT y LAST_INSERT_ID | S009:1461, P275:29,37 | Identidad | Identidad y devolución de clave insertada | Media | Alto, claves desplazadas | Carga histórica y alta concurrente |
| UNSIGNED | S009:634,638 | Calendario | Rango suficiente con restricción inferior | Media | Alto, desbordamiento | Extremos de rango y negativos |
| TINYINT(1) y banderas | S009:98, P275:85 | Acceso | Booleano si el dominio efectivo lo permite | Media | Alto, autorización | Nulo, cero, uno y otros códigos |
| ENUM y alteración de estados | S093:22, S099:12, S118:6 | Préstamos | Dominio, catálogo o restricción validada | Alta | Crítico, cuotas mal clasificadas | Todas las transiciones y estados históricos |
| FIND_IN_SET | P342:243 | Personal | Relación normalizada o adaptación de listas | Alta | Crítico, selección incorrecta | Varios tipos, espacios, nulos y duplicados |
| GROUP_CONCAT DISTINCT | P342:148, S010:60 | Nómina y asistencia | Agregado textual con orden explícito | Media | Medio, orden y truncamiento | Conjuntos largos y repetidos |
| DATE_FORMAT, MONTH y YEAR | P218:213 y P343:134–135 | Acumulados | Formato y extracción de fechas | Media | Alto, período equivocado | Cruce de año y mes |
| DAYOFWEEK | P386:1165–1166 | Asistencia | Extracción de día con equivalencia de numeración | Media | Alto, recargos | Domingo, sábado y medianoche |
| CURDATE y NOW | P385:1225, P343:450 | Salario y cierre | Fecha de referencia explícita y reloj definido | Alta | Crítico, historia no reproducible | Diferencia entre fecha local y transaccional |
| DATE_ADD, DATE_SUB y TIMESTAMPDIFF | P324:367, P228:529, P270:115 | Personal y vacaciones | Aritmética temporal y regla de truncamiento | Alta | Alto, antigüedad | Bisiestos y fin de mes |
| IFNULL | P245:47 | Estimación | COALESCE con tipos compatibles | Baja | Medio, nulo frente a cero | Sin datos y con tipos mixtos |
| DECIMAL, DOUBLE y round en PHP | S009:1510, P342:375,448 | Cálculo | Aritmética decimal y escala preservada hasta conciliar | Alta | Crítico, diferencias por línea | Empates, extremos y suma por concepto |
| INSERT IGNORE | P253:660 | Conceptos | Tratamiento explícito de conflicto esperado | Media | Alto, omisión silenciosa | Duplicado, nulo y referencia ausente |
| ON DUPLICATE KEY UPDATE | P288:1027 | Persistencia | Conflicto con clave declarada | Alta | Alto, actualización de fila distinta | Varias claves únicas e inserción concurrente |
| DELETE con JOIN | P342:849–853 | Anulación | Borrado con relación auxiliar validada | Media | Crítico, eliminación equivocada | Dos cabeceras con mismo empleado |
| SHOW TABLES y SHOW COLUMNS | P259:2782,2804 | Reapertura | Catálogo de metadatos con esquema explícito | Media | Alto, omisión de auditoría | Tabla ausente, permisos y nombres |
| TRUNCATE y confirmación implícita | P342:121,125,503 | Reproceso | Área aislada por ejecución y transacción definida | Alta | Crítico, mezcla de resultados | Dos sesiones y corte intermedio |
| FOREIGN_KEY_CHECKS | S009:18 | Instalación | Orden de dependencias y validación de restricciones | Alta | Alto, referencias huérfanas | Carga incompleta y reanudación |
| DELIMITER, rutinas y triggers | S010:6–7, S011:8–23 | Asistencia | Funciones y disparadores revisados por evento | Alta | Alto, duplicar automatismos | Inserción múltiple, actualización y rollback |
| JSON_EXTRACT | S069:172 | Asistencia | Operadores JSON con conversión explícita | Media | Medio, valores ausentes | Nulo JSON, clave omitida y texto |
| REGEXP | P320:477 | Fórmulas | Patrón equivalente según motor y collation | Media | Alto, selección de conceptos | Acentos y diferencia de caja |
| Variables y sentencias preparadas en DDL | S078:21–40, P293:141–157 | Migraciones | Decisiones estructurales mediante catálogo | Alta | Alto, reaplicar cambios | Índice ausente o ya sustituido |

Los adaptadores existentes en `app/Core/Adapters/` no acreditan portabilidad de las sentencias directas en modelos, controladores, instalador y CLI. El diagnóstico comparativo queda reservado a M00.2-C.
