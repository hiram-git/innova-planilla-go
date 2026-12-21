# Riesgos y solicitud de metadatos para M00.2-B

[Índice](README.md) · [Maestra](02-base-maestra.md) · [Empresa](03-base-empresa.md) · [Transacciones](08-transacciones.md)

## Prioridades inferidas

| Riesgo | Evidencia | Incertidumbre que debe resolverse |
|---|---|---|
| Crítico · contaminación entre reprocesos | S009:1796, P342:121–198 | Existencia, orden de 19 campos, ámbito por conexión y solapamiento de ejecuciones |
| Crítico · importes no reproducibles | S009:1510,1801, P342:375,448 y S092 | Escala efectiva, conversión al almacenar y reglas de cierre |
| Crítico · cuotas distintas de las descontadas | S093, S099, S115, P342:1807–1860 | FK reales, unicidad y existencia de una referencia adicional a detalle |
| Crítico · operación parcialmente confirmada | P342:478–498,1169–1213 y P259:2532–2564 | Motores, aislamiento y efectos automáticos no visibles desde PHP |
| Alto · transición no admitida | S009:1484, S190:445 y P342:725,857 | Confirmar si el ENUM acepta cierre y anulación, y qué hace el servidor ante un estado fuera del dominio |
| Alto · automatización distinta por versión | S023:172–215, S010:76, S184:245–291 y S187:90–93 | Comparar cuerpos instalados, disparadores de totales y procedimientos transitorios con las declaraciones [catalogadas](06-migraciones.md#efectos-de-procedimientos-y-disparadores) |
| Crítico · alta o actualización incompleta | P355:217–246,433–440, P294:105–121,176–182,497–507 | Bases omitidas, reversiones incluidas, DDL confirmado y versión registrada |
| Alto · agregación distinta entre instalaciones | P343:270–345, S009:24–82 y S184:92 | Variantes de claves, descripciones y IDs de clasificación |
| Alto · cambios de nombres y permisos | S078, S085, S091, S101, P259:2782–2829 | Resolver identidad de empresa, columnas opcionales y tablas realmente utilizadas |

## Alcance exacto que se debe solicitar

Sin acceso a producción durante A. Para B se necesita un paquete **privado y anonimizado**, con fecha de corte y un identificador estable por instalación. No se solicitan copias con filas ni acceso a secretos. Estos identificadores son etiquetas propuestas para el intercambio.

1. **M01** para la maestra que usa MasterDatabase. Si la CLI o el asistente apuntan a otra, incluir M02 y sucesivas con la misma estructura de evidencias. No confundir estas etiquetas de instancia con fases de migración.
2. **D01** para la base operativa predeterminada de Database y **D02** para la de reserva del proceso de asistencia únicamente si es diferente.
3. **E001…En** para cada base operativa distinta registrada en la maestra, incluidas las activas y cualquier inactiva con historia dentro del alcance de migración. Una fila de correspondencia anónima por selector y base, indicando si coincide con D01 o D02, si la incluye la CLI y qué vía de instalación se utilizó. No se dispone aún del número de empresas.
4. **I01** para una instalación limpia de referencia si ya existe. Incluir otras variantes históricas que deban conservarse con sus propias etiquetas. No crear instalaciones en A ni exigir una nueva para aceptar el resto del paquete.

El nombre real, servidor, puerto y propietario nominal no son necesarios. Si hay PostgreSQL en la maestra, identificar el catálogo lógico y todos los esquemas de aplicación que intervienen en la resolución y el registro. No se solicita en B una base de destino para la futura comparación C.

## Metadatos por instalación

| Paquete | Contenido exacto, sin datos de negocio |
|---|---|
| Identificación | Etiqueta, rol, motor y distribución, versión y revisión, fecha UTC del inventario, versión de aplicación si se conoce, familia de instalación y cobertura de permisos de lectura de catálogo |
| Configuración estructural | Charset y collation de base y servidor, zona horaria efectiva, modo SQL, sensibilidad de nombres, aislamiento, autocommit, soporte de transacciones, estado del programador de eventos. En PostgreSQL registrar codificación, collation, esquema efectivo y orden de búsqueda anonimizado |
| Tablas | Catálogo completo de tablas y vistas de aplicación. Nombre lógico, clase, persistencia, motor, intercalación, opciones y particiones. Definiciones sanitizadas sin comentarios privados ni valores de secuencias o identificadores operativos |
| Columnas | Tabla, ordinal, nombre, tipo declarado y completo, longitud, precisión, escala, precisión temporal, signo, nulabilidad, DEFAULT estructural saneado, AI o identidad, expresión generada, charset, collation, dominio y valores de ENUM técnicos |
| Claves e índices | PK, UNIQUE, FK, CHECK, nombres lógicos, orden de campos, prefijos, expresiones, visibilidad, método, columnas incluidas, filtro si existe, acciones de actualización y borrado, validación y diferibilidad |
| Objetos programables | Definición saneada de vistas, dependencias, parámetros y retorno de funciones y procedimientos, triggers con tabla, evento, momento, orden y cuerpo. Eventos con calendario, zona, estado y efecto. Excluir DEFINER, cuentas y literales privados |
| Historial técnico | Existencia y estructura de schema_migrations, migrations_history y migration_log. Por versión, identificador público o seudónimo, lote, orden, fecha, checksum técnico si está autorizado, estado y evidencia de reversión. Omitir rutas absolutas, usuarios, mensajes y carga SQL privada |
| Diferencias prioritarias | Comparar todas las tablas del [diccionario](04-diccionario-datos.md), incluidas las 17 candidatas sin DDL. Confirmar expresamente ausencia, existencia como vista o alias y objetos adicionales. Para temp_planilla_detalle incluir definición persistente y si la aplicación crea una temporal homónima, con evidencia de sesión autorizada |
| Procesos externos | Solo inventario técnico anonimizado de programadores que escriben en estas bases, periodicidad, tabla objetivo y política de reintento. No incluir líneas de comandos con configuración |

**Catálogos de referencia para el responsable de datos.** En MySQL o MariaDB, usar metadatos equivalentes a information_schema.SCHEMATA, TABLES, COLUMNS, STATISTICS, TABLE_CONSTRAINTS, KEY_COLUMN_USAGE, REFERENTIAL_CONSTRAINTS, CHECK_CONSTRAINTS, VIEWS, ROUTINES, PARAMETERS, TRIGGERS, EVENTS y PARTITIONS. En una maestra PostgreSQL, complementar information_schema con pg_namespace, pg_class, pg_attribute, pg_type, pg_enum, pg_attrdef, pg_constraint, pg_index, pg_trigger, pg_proc, pg_depend y pg_collation. Registrar como no disponible todo catálogo ausente o sin permisos. No confundir un resultado vacío con ausencia comprobada.

## Separación entre evidencia privada y publicación

La evidencia recibida en B debe permanecer fuera del repositorio público. Publicar únicamente firmas estructurales saneadas y diferencias agrupadas por variante. No conservar nombres de clientes, contactos, identificadores personales, valores de nómina, archivos de conexión, credenciales, ejemplos de filas ni respaldos. El análisis de A no generó un anexo de datos privados.

**Criterio propuesto para B.** Cada etiqueta debe tener cobertura explícita, diferencias frente al instalador y al historial, y una lista de incertidumbres. Las equivalencias de reglas salariales, los efectos de reintentos y las pruebas con datos sintéticos necesitan validación funcional independiente. No se ejecutó B ni C.
