# M00.2-C · Compatibilidad SQL

[Índice](README.md) · [Siguiente · Objetos programables](03-objetos-programables.md)

## C.2 · 24 construcciones de origen y seis contrastes adicionales

[Consultas A](../07-consultas-sql.md) y [matriz original](../09-compatibilidad-postgresql.md). Evidencia estática alta. Q01 corresponde al aprovisionamiento MASTER/TENANT. Las demás son exposiciones de código común a ambas instalaciones, con Q02–06 también aplicables a MASTER por tipo cuando corresponda. La presencia en un script no prueba instalación. La decisión indica qué contrato debe fijarse antes de traducir.

| ID | Actual | Fuente | PostgreSQL 18 y diferencia | Impacto | Decisión y prueba |
| --- | --- | --- | --- | --- | --- |
| Q01 | CREATE DATABASE IF NOT EXISTS y selección por DSN | P355:187,707 | Alta por etapas, no cabe CREATE DATABASE dentro de una transacción | Crítico, crear en otra empresa | D08 T32 |
| Q02 | InnoDB, charset y COLLATE | S009:1532,1816 | UTF8 con intercalación evaluada por campo, cambian igualdad y orden | Alto, equivalencia de nombres | D03 T07 |
| Q03 | AUTO_INCREMENT y LAST_INSERT_ID | S009:1461, P275:29,37 | IDENTITY con RETURNING por fila, no depender de sesión compartida | Alto, claves desplazadas | D03 T02 |
| Q04 | UNSIGNED | S009:634,638 | Ampliar y acotar ambos extremos, no solo el mínimo | Alto, desbordamiento | D03 T04 |
| Q05 | TINYINT(1) y banderas | S009:98, P275:85 | boolean tras perfilar códigos, no asumir verdad de todo entero | Alto, autorización | D03 T04 |
| Q06 | ENUM y alteración de estados | S093:22, S099:12, S118:6 | Catálogo y transición validada, el orden textual no conserva ordinal | Crítico, cuotas mal clasificadas | D06 T08 |
| Q07 | FIND_IN_SET | P342:243 | Tabla puente con unicidad, distinguir NULL de conjunto vacío y posición | Crítico, selección incorrecta | D02 T14 |
| Q08 | GROUP_CONCAT DISTINCT | P342:148, S010:60 | string_agg DISTINCT ordenado, revisar separador, NULL y límite heredado | Medio, orden y truncamiento | D03 T15 |
| Q09 | DATE_FORMAT, MONTH y YEAR | P218:213 y P343:134–135 | to_char y extract después de fijar zona, patrones distintos | Alto, período equivocado | D05 T11 |
| Q10 | DAYOFWEEK | P386:1165–1166 | extract(dow) más uno para domingo 1, no usar isodow sin traducir | Alto, recargos | D05 T11 |
| Q11 | CURDATE y NOW | P385:1225, P343:450 | Fecha inyectada, distinguir inicio de transacción y de sentencia | Crítico, historia no reproducible | D05 T13 |
| Q12 | DATE_ADD, DATE_SUB y TIMESTAMPDIFF | P324:367, P228:529, P270:115 | Intervalos y meses completos explícitos, age no reproduce todo truncamiento | Alto, antigüedad | D05 T11 |
| Q13 | IFNULL | P245:47 | COALESCE con cast común, revisar propagación de NULL | Medio, nulo frente a cero | D04 T16 |
| Q14 | DECIMAL, DOUBLE y round en PHP | S009:1510, P342:375,448 | numeric y decimal en Go, decidir cuantización antes de reducir escala | Crítico, diferencias por línea | D04 T05 |
| Q15 | INSERT IGNORE | P253:660 | ON CONFLICT DO NOTHING con objetivo, otros errores deben aflorar | Alto, omisión silenciosa | D06 T17 |
| Q16 | ON DUPLICATE KEY UPDATE | P288:1027 | ON CONFLICT DO UPDATE con árbitro declarado, otra clave puede fallar | Alto, actualización de fila distinta | D06 T17 |
| Q17 | DELETE con JOIN | P342:849–853 | DELETE USING con identidad validada y RETURNING, revisar alcance por cabecera | Crítico, eliminación equivocada | D06 T19 |
| Q18 | SHOW TABLES y SHOW COLUMNS | P259:2782,2804 | Catálogo por esquema y versión, falta de visibilidad no implica ausencia | Alto, omisión de auditoría | D07 T21 |
| Q19 | TRUNCATE y confirmación implícita | P342:121,125,503 | Área por ejecución, TRUNCATE PostgreSQL es reversible pero toma bloqueo exclusivo | Crítico, mezcla de resultados | D06 T27 |
| Q20 | FOREIGN_KEY_CHECKS | S009:18 | Carga por dependencias y VALIDATE CONSTRAINT, sin desactivar controles globales | Alto, referencias huérfanas | D06 T19 |
| Q21 | DELIMITER, rutinas y triggers | S010:6–7, S011:8–23 | Separar sintaxis de cliente de funciones de trigger, revisar orden y efectos | Alto, duplicar automatismos | D07 T22 |
| Q22 | JSON_EXTRACT | S069:172 | jsonb con -> y ->> según tipo, diferenciar ausencia de null JSON | Medio, valores ausentes | D03 T10 |
| Q23 | REGEXP | P320:477 | Operadores ~ y ~* con pruebas de clase, escape y caja | Alto, selección de conceptos | D03 T07 |
| Q24 | Variables y sentencias preparadas en DDL | S078:21–40, P293:141–157 | Goose con precondiciones de catálogo, sin variables de sesión reutilizadas | Alto, reaplicar cambios | D08 T32 |

## Casos derivados del contraste B

[Validación 01](../validacion/01-validacion-extracciones.md) · [Validación 05](../validacion/05-comparacion-e001-e002.md)

| ID y evidencia | Actual en ambas | Candidato y cambio semántico | Impacto | Decisión y prueba |
|---|---|---|---|---|
| Q25 P342:137–158 | Copia SELECT * por ordinal | Proyección nominal con validación de dominio, rechazar unidad incompatible | C pérdida de detalle | D06 T20 |
| Q26 Validación 05 objetos | SQL SECURITY DEFINER en vistas | Vista security_invoker con permisos de base revisados, el lector puede necesitar acceso subyacente | C exposición | D07 T21 |
| Q27 Validación 01 extracciones | DEFAULT temporal | Elegir fecha de negocio o instante de operación, CURRENT_TIMESTAMP se fija al inicio transaccional | A historia | D05 T13 |
| Q28 Validación 01 path(191) | Índice de prefijo | Índice sobre left si se requiere el mismo prefijo, igualdad completa cambia colisiones y plan | A búsquedas | D03 T07 |
| Q29 Validación 05 FK comunes | Acción omitida y RESTRICT normalizadas | Declarar RESTRICT inmediato cuando proceda, NO ACTION puede diferirse si la FK lo permite | A borrado | D06 T19 |
| Q30 Validación 05 disparadores | Dos BEFORE UPDATE sobre alertas | Consolidar transiciones o fijar dependencia, PostgreSQL ordena por nombre los equivalentes | A fechas | D07 T22 |

Priorizar equivalencia de conjuntos y efectos antes de optimizar. Comparar filas afectadas y errores además del resultado. Para SQL dinámico limitar identificadores por catálogo autorizado y parametrizar valores. Una prueba de PostgreSQL aislada no determina el modo SQL de origen.
