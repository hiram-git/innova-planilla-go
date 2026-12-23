# INNOVA Planillas · M00.2-A · Inventario estático de bases de datos

**21 de diciembre de 2026 · Entrega para revisión.** [Tareas](../../../TODOS.md) · [Inventario técnico aprobado](../inventario.md) · [Plan](../../../INNOVA-Planillas-Migracion.md)

La instalación de referencia crea una copia permanente de detalle para reprocesos. Su contenido se vacía para toda la tabla. El cálculo redondea a cuatro decimales y el instalador conserva dos en el importe de detalle. La aplicación de cuotas se decide de nuevo al cierre sin una clave directa a la línea calculada. Estas diferencias deben contrastarse con cada variante antes de tomar decisiones de diseño.

## Continuación de M00.2-A

[Diagnóstico M00.2-C de PostgreSQL 18](postgresql/README.md) · [Estado y límites](postgresql/13-conclusiones-m00-2-c.md). C.0–C.10 documentados y C.11 comunicado por el usuario. C.12 y C.13 pendientes.

[Validación M00.2-B y catálogos por instalación](validacion/README.md) · [Conclusiones y reservas de cobertura](validacion/11-conclusiones-m00-2-b.md). El estado y los recuentos de A se conservan como referencia histórica.

## Índice de lectura

| Documento | Pregunta que responde |
|---|---|
| [01 · Arquitectura](01-arquitectura-bd.md) | ¿Cómo se elige y crea una base? |
| [02 · Maestra](02-base-maestra.md) | ¿Qué motores y registros contempla el código? |
| [03 · Empresa](03-base-empresa.md) | ¿Cuáles son las familias de tablas y dónde divergen? Incluye [estados de cabecera](03-base-empresa.md#estados-de-cabecera-y-compatibilidad-con-php) |
| [04 · Diccionario](04-diccionario-datos.md) | ¿Qué campos, claves y variantes se declararon para cada nombre? |
| [05 · Relaciones](05-relaciones.md) | ¿Qué relaciones son explícitas, implícitas o inferidas? Incluye 11 diagramas ER |
| [06 · Migraciones y fuentes](06-migraciones.md) | ¿Cómo se instala, versiona y revierte? Resuelve cada ID de archivo y los [efectos de procedimientos y disparadores](06-migraciones.md#efectos-de-procedimientos-y-disparadores) |
| [07 · Consultas y precisión](07-consultas-sql.md) | ¿Dónde se leen o escriben los objetos y qué conversiones se aplican? |
| [08 · Transacciones](08-transacciones.md) | ¿Qué se puede confirmar parcialmente? |
| [09 · Compatibilidad preliminar](09-compatibilidad-postgresql.md) | ¿Qué construcciones requieren una decisión posterior? |
| [10 · Riesgos y metadatos](10-riesgos-bd.md) | ¿Qué evidencia anonimizada necesita B? |

## Cobertura y recuentos

| Métrica | Resultado estático |
|---|---|
| Archivos analizados | 215 SQL y 355 PHP. [Listado SQL](06-migraciones.md#fuentes-sql) y [listado PHP](06-migraciones.md#fuentes-php) |
| Migraciones | 116 SQL en migrations, incluidos tres de reversión. Otros 54 consolidados históricos. 45 candidatos por la CLI de empresa y 46 por el asistente |
| Tablas con evidencia estructural | 99 nombres distintos. 98 con CREATE y cuentas_contables por renombre y ALTER. 431 declaraciones CREATE y 371 ALTER reconocidas para ese conjunto |
| Maestra | 5 nombres, uno del flujo de tenants y cuatro de la familia alternativa |
| Empresa | 92 nombres, incluidos históricos, alternativos y auxiliares. 63 en el instalador S009 |
| Historial transversal | 2 nombres de ubicación por confirmar, migration_log y migrations_history |
| Definición incompleta | 17 nombres adicionales referenciados sin definición localizada. Con cuentas_contables son 18 sin CREATE propio. 116 fichas entre ambos grupos |
| Relaciones | 176 pares de columnas FK. 102 igualdades de JOIN en PHP, 76 coinciden con una FK en alguna variante y 26 solo aparecen como JOIN. Cuatro relaciones de código y tres hipótesis destacadas |
| Índices y restricciones | 97 firmas PK, 72 de unicidad y 421 de índices ordinarios. No se reconocieron cláusulas CHECK de tabla. No se computan índices implícitos del motor |
| [Otros objetos](06-migraciones.md#objetos-de-base) | 35 vistas, 8 nombres de procedimiento, 2 funciones SQL, 11 triggers y 0 eventos programados detectados. S009 contiene 16 vistas, S010 cinco procedimientos y S011 siete triggers. S023 presenta dos declaraciones incompletas y S187 elimina su procedimiento tras invocarlo |
| Almacenamiento | InnoDB explícito. Hay DDL sin motor declarado. Se identificaron utf8mb4 y latin1 y las intercalaciones utf8mb4_general_ci, utf8mb4_unicode_ci y latin1_swedish_ci |
| Construcciones a contrastar | 24 entradas en la matriz preliminar. No se emitió esquema de destino |

## Cómo interpretar la evidencia

- **Comprobado en archivos.** Árbol PHP local con HEAD `9dd3f3e`, versión declarada 3.5.18. Las rutas son relativas al proyecto PHP. Los cambios locales descritos en M00.1 impiden tratar el árbol completo como una copia certificada del commit. S009:1510 significa línea 1510 del archivo S009 en [06](06-migraciones.md). Los nombres de clases sin ID también se resuelven en el listado PHP.
- **Método.** Selección de archivos de instalación, migraciones y código por directorio y extensión. Extracción léxica de DDL, separación de columnas por paréntesis, agrupación de variantes y contraste dirigido de las rutas de M00.1. Los nombres se cuentan una vez por grafía, sin multiplicar por empresa o versión. Se separaron cinco nombres de copias auxiliares presentes en las declaraciones, sin abrir respaldos. Un renombre distingue dos nombres históricos y no acredita dos tablas coexistentes.
- **Deducción y límites.** Módulo, propósito, criticidad, candidatos de sustitución y cardinalidades ER son interpretación técnica. Una firma de índice combina tabla, clase y secuencia de columnas. Las FK se deduplican por extremos y los JOIN por igualdad sin dirección. Las categorías se superponen. Las definiciones con condiciones, SQL concatenado, alias, expresiones y cambios destructivos no se pueden reconstruir por completo con este método. No se simula el estado posterior a todas las migraciones. Un signo ? o una ausencia de evidencia deja la propiedad pendiente.
- **Publicación.** Se incluyen identificadores estructurales y referencias, sin filas de negocio, valores privados ni archivos de configuración. No se consultaron servicios, bases, respaldos ni archivos de entorno. Los paquetes futuros de metadatos deben conservarse fuera del repositorio público.
- **Estado al cierre de A.** A terminado para revisión. M00.2 sigue en curso. B requiere metadatos autorizados y C la comparación posterior. No se ejecutaron B, C ni M00.3.
