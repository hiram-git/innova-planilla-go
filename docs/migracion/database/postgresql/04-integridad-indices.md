# M00.2-C · Integridad e índices

[Índice](README.md) · [Siguiente · Precisión monetaria](05-precision-monetaria.md)

## C.4 · D03 y D06

[Validación 10](../validacion/10-riesgos-funcionales.md) · [Relaciones A](../05-relaciones.md) · [Comparación B](../validacion/05-comparacion-e001-e002.md) · [ALTER](00-validacion-evidencias.md). Confianza alta en firmas y media en claves de negocio propuestas.

| Evidencia y alcance | Situación | Candidato y cambio semántico | Impacto y prueba |
|---|---|---|---|
| Validación 05 comunes | 75 PK y 34 UNIQUE adicionales en 76 tablas, role_permissions compuesta | Mantener orden y combinación, acordar si NULL distintos son válidos antes de NULLS NOT DISTINCT | C permisos T18 |
| Validación 05 comunes | 96 FK coinciden, 46 omisión frente a RESTRICT | Validar acción por relación e indexar lado hijo según acceso, PostgreSQL no lo indexa automáticamente | A bloqueo T19 |
| Validación 05 E002 | Tres FK adicionales de cargo, función y aprobador, este último SET NULL y CASCADE en actualización | Resolver claves antiguas y preservar auditoría de aprobador antes de permitir borrado | A historia T19 |
| Validación 05 ambas | Detalle solo con FK a departamento | Conciliar cabecera, empleado y concepto, validar FK nuevas tras resolver huérfanos | C detalle T19 |
| Validación 05 ambas | UNIQUE repetida en código contable e índice repetido de acumulados, más copias en E001 | Conservar una firma tras verificar dependencia, intercalación, predicado y planes | M coste T24 |
| Validación 05 exclusivas | E001 saldo por empleado/año y total por empleado, E002 resumen por cabecera/empleado | Preservar granularidad por módulo común y bloquear carga sin correspondencia | C duplicación T18 T31 |
| Validación 10 ambas | Cuota con índice no único y acumulado sin clave por línea | Identificar movimiento por origen y operación, conservar pagos parciales diferenciados | C doble imputación T28 T29 |
| Validación 01 tres archivos | AUTO_INCREMENT visible sin contador verificable, sin CHECK visibles | Identidad BY DEFAULT y PK separada, validar rangos antes de generar | A colisión T02 T04 |

Para carga explícita inmovilizar altas, comprobar capacidad y reservar el siguiente valor seguro por secuencia. Una tabla vacía puede requerir respetar identificadores históricos retirados. Contrastar límite autorizado y máximo importado, usar reinicio controlado y ensayar siguiente alta con dos sesiones. No prometer continuidad sin huecos. nextval y setval no se deshacen como filas con rollback. Aislar secuencias de prueba y comprobar su estado al reanudar. Una identidad no garantiza unicidad. Para claves fuera de bigint ver [tipos](01-mapeo-tipos.md).

PostgreSQL permite incorporar FK y CHECK como NOT VALID en una carga controlada y validar posteriormente. Se mantienen controles para escrituras nuevas. Exigir validación completa antes de habilitar lectura funcional. No extender ese mecanismo a UNIQUE o PK.
