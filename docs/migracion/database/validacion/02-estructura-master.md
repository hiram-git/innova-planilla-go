# MASTER · Registro y resolución de empresas

[Índice B](README.md) · [Inventario A](../README.md) · [Fuentes S y P](../06-migraciones.md)

## Alcance observado

El registro `tenants` y el historial son los dos únicos objetos de tabla visibles. Es DDL de la familia MySQL. La collation 0900 de la bitácora es una pista de compatibilidad, no una versión medida. Las rutas de [arquitectura A](../01-arquitectura-bd.md) y los [linajes maestros](../02-base-maestra.md) explican los consumidores.

```mermaid
flowchart LR
  R[TenantResolver] --> T[MASTER · tenants]
  W[WizardModel] --> T
  W --> I[Instalador por conexión]
  T --> D[Selección lógica por db_name]
  D -.-> A[E001]
  D -.-> B[E002]
  C[CLI de migración] -.-> T
```

Las flechas punteadas representan vínculos a validar. No hay FK entre bases ni filas autorizadas que demuestren correspondencias físicas.

| Capacidad | Evidencia y alcance | Pendiente |
|---|---|---|
| Registro y resolución | S074–S078 y líneas 16–40, 49–57. TenantResolver P295:61–149 consulta licencia, identificación fiscal, ID o slug y busca db_name activo. Dominio y subdominio tienen UNIQUE, slug e identificación fiscal tienen índice ordinario. | Comprobar ambigüedad y membresía. Ni db_name ni la licencia tienen unicidad declarada. |
| Estado y licencia | El dominio técnico de status admite ACTIVE y SUSPENDED. Existen vencimiento, estado de licencia, sincronización pendiente, error, último intento y control de salud. | No demuestra bloqueo efectivo por vencimiento ni una suscripción comercial activa. |
| Usuarios y configuración | Contacto administrativo y metadatos de conexión en tenants. Las empresas contienen admin, roles, role_permissions, route_permissions y companies. | Sin catálogo maestro visible de usuarios y membresías, planes o suscripciones. La separación de consola y nómina es trabajo futuro de M02 y M08. |
| Alta | WizardModel:102–131,178–264,524–675 registra en MASTER, crea la base, importa y configura por conexiones separadas. | La reversión de una conexión no asegura deshacer las demás. Reconciliar registro, estructura e inicialización tras interrupción. |
| Selección por lote | P294:497–507 pide database_name, ausente frente a db_name. La comparación del estado depende de collation. El proceso de asistencia usa db_name y una reserva. | Diferenciar lista vacía de fallo. Acreditar universo de instalaciones y destino de reservas por separado. |
| Versionado | S079 y líneas 2–14, 42–47. migrations_history registra archivo único, versión, lote, checksum, clase y resultado. No hay columna de enlace con tenants. | Sin secuencia aplicada, versión efectiva por empresa ni prueba de éxito. schema_migrations y migration_log no aparecen. |
| Otra familia | Sin multitenancy_companies, tenant_configurations, wizard_logs ni tenant_metrics de S131/S183. | Confirmar alcance histórico antes de descartar esa vía. |

En ambas empresas migrations_history también tiene 11 columnas. MASTER exige batch, status y migration_type, usa enteros sin signo para lote y duración y agrega tres índices ordinarios. Las empresas permiten NULL en esos tres campos obligatorios de MASTER, usan enteros con signo y solo PK y UNIQUE. El orden de los estados de reversión y omisión cambia en el ENUM. Comparar etiquetas por significado y conservar el origen de cada historial.

## Catálogo por tabla

2 tablas InnoDB y 34 columnas, 10 NOT NULL y 24 anulables. De 13 índices con PK y UNIQUE, 10 son simples y 3 compuestos. El punto medio separa índices y la coma conserva el orden interno. En FK, un guion indica acción omitida. ND indica collation sin cláusula de tabla. Líneas del CREATE en la extracción, con los ALTER integrados según [el método](01-validacion-extracciones.md).

| Tabla · línea | Columnas | Charset / collation | PK | UNIQUE | Índices ordinarios | FK · borrado/actualización |
| --- | --- | --- | --- | --- | --- | --- |
| migrations_history · 2 | 11 | utf8mb4 / utf8mb4_0900_ai_ci | id | filename | batch · status,executed_at · migration_type,executed_at | — |
| tenants · 16 | 23 | utf8mb4 / utf8mb4_unicode_ci | id | domain · subdomain | ruc · admin_email · status · license_sync_pending,license_last_sync_attempt · slug | — |

## Vistas y automatismos

Sin declaraciones de vistas, procedimientos o triggers en MASTER.

Sin funciones almacenadas, eventos, CHECK ni particiones visibles. El catálogo del servidor queda por verificar.

## Perfiles de columnas

Orden declarado, ! obligatorio, ? anulable, AI autoincremento. Sin signo igual significa sin DEFAULT explícito. L reserva un literal, NULL conserva el predeterminado explícito, enum[n] cuenta opciones. Se omiten valores privados, cuerpos, comentarios, contadores y nombres físicos. Los cambios relevantes se explican en la [comparación](05-comparacion-e001-e002.md).

### migrations_history

`id int! AI` · `batch int UNSIGNED!=L` · `filename varchar(255)!` · `executed_at timestamp?=CURRENT_TIMESTAMP` · `version varchar(20)?=NULL` · `checksum varchar(32)?=NULL` · `execution_time_ms int UNSIGNED?=NULL` · `status enum[4]!=L` · `error_message text?` · `executed_by varchar(100)?=NULL` · `migration_type enum[4]!=L`

### tenants

`id bigint UNSIGNED! AI` · `slug varchar(80)!` · `company_name varchar(255)?=NULL` · `ruc varchar(50)?=NULL` · `admin_email varchar(190)?=NULL` · `domain varchar(190)?=NULL` · `subdomain varchar(120)?=NULL` · `status enum[2]!=L` · `license_key varchar(190)?=NULL` · `license_status varchar(40)?=NULL` · `license_sync_pending tinyint(1)?=L` · `license_sync_error text?` · `license_last_sync_attempt datetime?=NULL` · `license_expires_at datetime?=NULL` · `db_host varchar(190)?=NULL` · `db_port int?=NULL` · `db_name varchar(190)?=NULL` · `db_user varchar(190)?=NULL` · `db_pass_enc varbinary(2048)?=NULL` · `db_charset varchar(40)?=NULL` · `last_healthcheck_at datetime?=NULL` · `created_at datetime!=CURRENT_TIMESTAMP` · `updated_at datetime!=CURRENT_TIMESTAMP actualizable`
