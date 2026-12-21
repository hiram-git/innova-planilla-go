# Diccionario por nombre y variante

[README](README.md) · [06-migraciones](06-migraciones.md) · [10-riesgos-bd](10-riesgos-bd.md)

**Lectura.** Cada ficha agrupa todas las variantes por identificador literal. La columna Fuente usa el ID y línea inicial de la sentencia en [06-migraciones](06-migraciones.md). C indica CREATE y A indica ALTER. Una variante no sustituye otra en este documento. Consultar [05-relaciones](05-relaciones.md) para dependencias entrantes e implícitas y [07-consultas-sql](07-consultas-sql.md) para todos los usos localizados.

**Convenciones.** ? significa pendiente, — sin cláusula DEFAULT visible. NULL explícito y nulabilidad se muestran por separado. AI indica autoincremento. Se conservan longitud, precisión y escala literales. Las opciones ENUM y valores de texto no incluidos en la lista de valores estructurales seguros quedan reservados. El orden de columnas es el de aparición en las fuentes agrupadas, no garantiza el orden físico. Una clave o motor ausente queda pendiente. PK, UQ e IX son primaria, unicidad e índice ordinario. Las dependencias FK indican columna local y destino. Borrado y actualización figuran en la matriz. Los propósitos, clasificación funcional y criticidad son inferencias.

[Plataforma](#plataforma) · [Acceso](#acceso) · [Personal](#personal) · [Organización](#organización) · [Asistencia](#asistencia) · [Conceptos](#conceptos) · [Descuentos](#descuentos) · [Planillas](#planillas) · [Acumulados](#acumulados) · [Liquidaciones](#liquidaciones) · [Vacaciones](#vacaciones)

## Plataforma

### companies

Ficha y opciones de la empresa. Empresa · Plataforma · Instalador S009 · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S004:2, S005:62, S006:62, S130:2, S133:52, S186:52) · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S007:90, S008:92, S009:704, S134:101, S190:101)
- ALTER · S041:12, S041:25, S041:38, S041:51, S041:64, S041:77, S041:90, S041:98, S047:6, S047:17, S054:8, S110:17, S110:35, S110:53, S110:71, S110:89, S110:107, S110:125, S136:16, S136:21, S136:26, S136:31, S145:39, S145:48, S145:57, S145:66, S147:38, S147:56, S147:74, S147:92, S149:15, S150:66, S158:8, S163:6, S163:17, S191:16, S191:21, S191:26, S191:31, S200:39, S200:48, S200:57, S200:66, S202:38, S202:56, S202:74, S202:92, S204:15, S205:66
- Evidencia PHP · P226:96, P242:335, P246:618, P246:808, P252:118 y 17 más
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT(11) | NO | 1 | — | C | S004:2, S130:2 |
| `company_name` | VARCHAR(255) | NO | — | — | C | S004:2, S007:90, S008:92, S009:704, S130:2, S134:101, S190:101 |
| `ruc` | VARCHAR(20) | NO | — | — | C | S004:2, S130:2 |
| `legal_representative` | VARCHAR(255) | ? | NULL | — | C | S004:2, S130:2 |
| `address` | TEXT | ? | — | — | C | S004:2, S005:62, S006:62, S130:2, S133:52, S186:52 |
| `phone` | VARCHAR(15) | ? | NULL | — | C | S004:2, S130:2 |
| `email` | VARCHAR(100) | ? | NULL | — | C | S004:2, S005:62, S006:62, S130:2, S133:52, S186:52 |
| `currency_symbol` | VARCHAR(5) | NO | reservado | — | C | S004:2, S130:2 |
| `currency_code` | VARCHAR(3) | NO | reservado | — | C | S004:2, S130:2 |
| `logo_path` | VARCHAR(500) | ? | NULL | — | C | S004:2, S130:2 |
| `created_at` | TIMESTAMP | NO | current_timestamp() | — | C | S004:2, S130:2 |
| `updated_at` | TIMESTAMP | NO | current_timestamp() | — | C | S004:2, S130:2 |
| `id` | INT | NO | — | AI | C | S005:62, S006:62, S009:704, S133:52, S186:52 |
| `name` | VARCHAR(200) | NO | — | — | C | S005:62, S006:62, S133:52, S186:52 |
| `nit` | VARCHAR(50) | ? | NULL | — | C | S005:62, S006:62, S133:52, S186:52 |
| `phone` | VARCHAR(20) | ? | NULL | — | C | S005:62, S006:62, S133:52, S186:52 |
| `website` | VARCHAR(100) | ? | NULL | — | C | S005:62, S006:62, S133:52, S186:52 |
| `currency_symbol` | VARCHAR(10) | ? | reservado | — | C | S005:62, S006:62, S007:90, S008:92, S133:52, S134:101, S186:52, S190:101 |
| `currency_code` | VARCHAR(3) | ? | reservado | — | C | S005:62, S006:62, S007:90, S008:92, S133:52, S134:101, S186:52, S190:101 |
| `logo` | VARCHAR(255) | ? | NULL | — | C | S005:62, S006:62, S133:52, S186:52 |
| `active` | TINYINT(1) | ? | '1' | — | C | S005:62, S006:62, S133:52, S186:52 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S005:62, S006:62, S133:52, S186:52 |
| `id` | INT(11) | NO | — | AI | C | S007:90, S008:92, S134:101, S190:101 |
| `ruc` | VARCHAR(50) | NO | — | — | C | S007:90, S008:92, S009:704, S134:101, S190:101 |
| `legal_representative` | VARCHAR(255) | NO | — | — | C | S007:90, S008:92, S009:704, S134:101, S190:101 |
| `address` | VARCHAR(255) | NO | — | — | C | S007:90, S008:92, S009:704, S134:101, S190:101 |
| `phone` | VARCHAR(20) | NO | — | — | C | S007:90, S008:92, S009:704, S134:101, S190:101 |
| `email` | VARCHAR(100) | NO | — | — | C | S007:90, S008:92, S009:704, S134:101, S190:101 |
| `logo_path` | VARCHAR(255) | ? | NULL | — | C | S007:90, S008:92, S134:101, S190:101 |
| `currency_symbol` | VARCHAR(10) | SÍ | reservado | — | C | S009:704 |
| `currency_code` | VARCHAR(3) | SÍ | reservado | — | C | S009:704 |
| `logo_path` | VARCHAR(255) | SÍ | NULL | — | C | S009:704 |
| `tipo_institucion` | ENUM(…) | SÍ | reservado | — | C | S009:704 |
| `jefe_recursos_humanos` | VARCHAR(255) | SÍ | NULL | — | C | S009:704 |
| `cargo_jefe_rrhh` | VARCHAR(255) | SÍ | reservado | — | C | S009:704 |
| `elaborado_por` | VARCHAR(255) | SÍ | NULL | — | C | S009:704 |
| `cargo_elaborador` | VARCHAR(255) | SÍ | reservado | — | C | S009:704 |
| `firma_director_planilla` | VARCHAR(255) | SÍ | NULL | — | C | S009:704 |
| `cargo_director_planilla` | VARCHAR(255) | SÍ | reservado | — | C | S009:704 |
| `firma_contador_planilla` | VARCHAR(255) | SÍ | NULL | — | C | S009:704 |
| `cargo_contador_planilla` | VARCHAR(255) | SÍ | reservado | — | C | S009:704 |
| `logo_empresa` | VARCHAR(255) | SÍ | NULL | — | C | S009:704 |
| `logo_izquierdo_reportes` | VARCHAR(255) | SÍ | NULL | — | C | S009:704 |
| `logo_derecho_reportes` | VARCHAR(255) | SÍ | NULL | — | C | S009:704 |
| `mail_host` | VARCHAR(255) | ? | NULL | — | A | S041:12 |
| `mail_port` | INT | ? | reservado | — | A | S041:25, S110:35 |
| `mail_username` | VARCHAR(255) | ? | NULL | — | A | S041:38 |
| `mail_password` | VARCHAR(255) | ? | NULL | — | A | S041:51 |
| `mail_encryption` | VARCHAR(10) | ? | reservado | — | A | S041:64, S110:89 |
| `mail_from_address` | VARCHAR(255) | ? | NULL | — | A | S041:77 |
| `mail_from_name` | VARCHAR(255) | ? | NULL | — | A | S041:90 |
| `logo_empresa` | VARCHAR(255) | SÍ | — | — | A | S047:6, S163:6 |
| `logo_izquierdo_reportes` | VARCHAR(255) | SÍ | — | — | A | S047:6, S163:6 |
| `logo_derecho_reportes` | VARCHAR(255) | SÍ | — | — | A | S047:6, S163:6 |
| `jefe_recursos_humanos` | VARCHAR(255) | SÍ | — | — | A | S054:8, S158:8 |
| `cargo_jefe_rrhh` | VARCHAR(255) | SÍ | reservado | — | A | S054:8, S158:8 |
| `elaborado_por` | VARCHAR(255) | SÍ | — | — | A | S054:8, S158:8 |
| `cargo_elaborador` | VARCHAR(255) | SÍ | reservado | — | A | S054:8, S158:8 |
| `mail_host` | VARCHAR(255) | SÍ | — | — | A | S110:17 |
| `mail_username` | VARCHAR(255) | SÍ | — | — | A | S110:53 |
| `mail_password` | VARCHAR(255) | SÍ | — | — | A | S110:71 |
| `mail_from_address` | VARCHAR(255) | SÍ | — | — | A | S110:107 |
| `mail_from_name` | VARCHAR(255) | SÍ | — | — | A | S110:125 |
| `tipo_institucion` | ENUM(…) | ? | reservado | — | C | S134:101, S190:101 |
| `firma_director_planilla` | VARCHAR(255) | SÍ | — | — | A | S136:16, S145:39, S147:38, S149:15, S150:66, S191:16, S200:39, S202:38, S204:15, S205:66 |
| `cargo_director_planilla` | VARCHAR(255) | SÍ | reservado | — | A | S136:21, S149:15, S191:21, S204:15 |
| `firma_contador_planilla` | VARCHAR(255) | SÍ | — | — | A | S136:26, S145:57, S147:74, S149:15, S191:26, S200:57, S202:74, S204:15 |
| `cargo_contador_planilla` | VARCHAR(255) | SÍ | reservado | — | A | S136:31, S149:15, S191:31, S204:15 |
| `cargo_director_planilla` | VARCHAR(255) | SÍ | — | — | A | S145:48, S147:56, S200:48, S202:56 |
| `cargo_contador_planilla` | VARCHAR(255) | SÍ | — | — | A | S145:66, S147:92, S200:66, S202:92 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S004:2, S005:62, S006:62, S007:90, S008:92, S009:704, S130:2, S133:52, S134:101, S186:52, S190:101 |

### migration_log

Rastro auxiliar de cambios. Transversal · Plataforma · Alternativa o histórica · Criticidad media.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S145:130, S148:16, S149:99, S150:38, S200:130, S203:16, S204:99, S205:38)
- ALTER · ?
- Evidencia PHP · ?
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT(11) | NO | — | AI | C | S145:130, S148:16, S149:99, S150:38, S200:130, S203:16, S204:99, S205:38 |
| `version` | VARCHAR(20) | NO | — | — | C | S145:130, S148:16, S149:99, S150:38, S200:130, S203:16, S204:99, S205:38 |
| `descripcion` | TEXT | ? | — | — | C | S145:130, S148:16, S149:99, S150:38, S200:130, S203:16, S204:99, S205:38 |
| `fecha_aplicacion` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S145:130, S148:16, S149:99, S150:38, S200:130, S203:16, S204:99, S205:38 |
| `archivo` | VARCHAR(255) | ? | — | — | C | S145:130, S148:16, S149:99, S150:38, S200:130, S203:16, S204:99, S205:38 |
| `estado` | ENUM(…) | ? | reservado | — | C | S148:16, S203:16 |
| `notas` | TEXT | ? | — | — | C | S148:16, S203:16 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S145:130, S148:16, S149:99, S150:38, S200:130, S203:16, S204:99, S205:38 |
| UQ | unique_version | `version` | S145:130, S150:38, S200:130, S205:38 |
| UQ | unique_version_file | `version,archivo` | S148:16, S203:16 |
| UQ | — | `version` | S149:99, S204:99 |

### migrations_history

Historial por archivo y lote. Transversal · Plataforma · Alternativa o histórica · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/?/? (P547:230, P548:124, P549:95)
- ALTER · S079:22, S079:39, S079:56, S079:73, S079:90, S079:107
- Evidencia PHP · P547:257, P547:471, P547:489, P547:505, P548:152 y 10 más
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `batch` | INT UNSIGNED | NO | 1 | — | A | S079:22 |
| `execution_time_ms` | INT UNSIGNED | SÍ | — | — | A | S079:39 |
| `status` | ENUM(…) | NO | reservado | — | A | S079:56 |
| `error_message` | TEXT | SÍ | — | — | A | S079:73 |
| `executed_by` | VARCHAR(100) | SÍ | — | — | A | S079:90 |
| `migration_type` | ENUM(…) | NO | reservado | — | A | S079:107 |
| `id` | INT | NO | — | AI | C | P547:230, P548:124, P549:95 |
| `filename` | VARCHAR(255) | NO | — | — | C | P547:230, P548:124, P549:95 |
| `executed_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | P547:230, P548:124, P549:95 |
| `version` | VARCHAR(20) | SÍ | — | — | C | P547:230, P548:124, P549:95 |
| `checksum` | VARCHAR(32) | SÍ | — | — | C | P547:230, P548:124, P549:95 |
| `batch` | INT | SÍ | — | — | C | P547:230, P548:124 |
| `execution_time_ms` | INT | SÍ | — | — | C | P547:230, P548:124 |
| `status` | ENUM(…) | ? | reservado | — | C | P547:230, P548:124 |
| `error_message` | TEXT | SÍ | — | — | C | P547:230, P548:124 |
| `executed_by` | VARCHAR(100) | SÍ | — | — | C | P547:230, P548:124 |
| `migration_type` | ENUM(…) | ? | reservado | — | C | P547:230, P548:124 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| IX | idx_batch | `batch` | S079:124 |
| IX | idx_status | `status,executed_at` | S079:141 |
| IX | idx_migration_type | `migration_type,executed_at` | S079:158 |
| PK | — | `id` | P547:230, P548:124, P549:95 |
| UQ | — | `filename` | P547:230, P548:124, P549:95 |

### multitenancy_companies

Registro alternativo de empresas. Maestra · Plataforma · Alternativa o histórica · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S131:7, S183:7)
- ALTER · ?
- Evidencia PHP · ?
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT(11) | NO | — | AI | C | S131:7, S183:7 |
| `company_name` | VARCHAR(255) | NO | — | — | C | S131:7, S183:7 |
| `ruc` | VARCHAR(20) | NO | — | — | C | S131:7, S183:7 |
| `admin_email` | VARCHAR(255) | NO | — | — | C | S131:7, S183:7 |
| `tenant_database` | VARCHAR(100) | ? | NULL | — | C | S131:7, S183:7 |
| `status` | ENUM(…) | ? | 'pending' | — | C | S131:7, S183:7 |
| `created_at` | DATETIME | NO | — | — | C | S131:7, S183:7 |
| `updated_at` | DATETIME | NO | — | — | C | S131:7, S183:7 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S131:7, S183:7 |
| UQ | unique_ruc | `ruc` | S131:7, S183:7 |
| IX | idx_status | `status` | S131:7, S183:7 |
| IX | idx_tenant_db | `tenant_database` | S131:7, S183:7 |
| IX | idx_created | `created_at` | S131:7, S183:7 |
| IX | idx_company_status_created | `status,created_at` | S131:106, S183:106 |

### schema_migrations

Versiones por conexión. Empresa · Plataforma · CLI por empresa · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (P294:304) · CREATE · InnoDB/utf8mb4/? (P543:89)
- ALTER · ?
- Evidencia PHP · P294:188, P294:277, P294:336, P294:366, P294:414 y 4 más
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | P294:304, P543:89 |
| `version` | VARCHAR(255) | NO | — | — | C | P294:304, P543:89 |
| `description` | VARCHAR(500) | ? | — | — | C | P294:304, P543:89 |
| `file_path` | VARCHAR(500) | ? | — | — | C | P294:304, P543:89 |
| `executed_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | P294:304, P543:89 |
| `execution_time_ms` | INT | ? | — | — | C | P294:304, P543:89 |
| `checksum` | VARCHAR(32) | ? | — | — | C | P294:304, P543:89 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | P294:304, P543:89 |
| UQ | — | `version` | P294:304, P543:89 |
| IX | idx_version | `version` | P294:304, P543:89 |
| IX | idx_executed_at | `executed_at` | P294:304, P543:89 |

### system_logs

Bitácora de actividad. Empresa · Plataforma · Alternativa o histórica · Criticidad media.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S005:470, S006:470, S133:448, S186:448, P273:112)
- ALTER · ?
- Evidencia PHP · P217:72, P217:221, P217:234, P217:249, P273:60 y 4 más
- Dependencias FK · user_id → admin.id, user_id → users.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S005:470, S006:470, S133:448, S186:448, P273:112 |
| `user_id` | INT | ? | NULL | — | C | S005:470, S006:470, S133:448, S186:448, P273:112 |
| `action` | VARCHAR(100) | NO | — | — | C | S005:470, S006:470, S133:448, S186:448, P273:112 |
| `table_affected` | VARCHAR(100) | ? | NULL | — | C | S005:470, S006:470, S133:448, S186:448, P273:112 |
| `record_id` | INT | ? | NULL | — | C | S005:470, S006:470, S133:448, S186:448, P273:112 |
| `description` | TEXT | ? | — | — | C | S005:470, S006:470, S133:448, S186:448, P273:112 |
| `additional_data` | LONGTEXT | ? | — | — | C | S005:470, S006:470 |
| `ip_address` | VARCHAR(45) | ? | NULL | — | C | S005:470, S006:470, S133:448, S186:448, P273:112 |
| `user_agent` | TEXT | ? | — | — | C | S005:470, S006:470, S133:448, S186:448, P273:112 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S005:470, S006:470, S133:448, S186:448, P273:112 |
| `additional_data` | JSON | ? | NULL | — | C | P273:112 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S005:470, S006:470, S133:448, S186:448, P273:112 |
| IX | idx_user_id | `user_id` | S005:470, S006:470, S133:448, S186:448, P273:112 |
| IX | idx_action | `action` | S005:470, S006:470, S133:448, S186:448, P273:112 |
| IX | idx_table_affected | `table_affected` | S005:470, S006:470, S133:448, S186:448, P273:112 |
| IX | idx_created_at | `created_at` | S005:470, S006:470, S133:448, S186:448, P273:112 |
| IX | idx_user_action_date | `user_id,action,created_at` | S005:470, S006:470 |

### system_settings

Parámetros del sistema. Empresa · Plataforma · Alternativa o histórica · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S005:491, S006:491, S133:469, S186:469)
- ALTER · ?
- Evidencia PHP · ?
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S005:491, S006:491, S133:469, S186:469 |
| `setting_key` | VARCHAR(100) | NO | — | — | C | S005:491, S006:491, S133:469, S186:469 |
| `setting_value` | TEXT | ? | — | — | C | S005:491, S006:491, S133:469, S186:469 |
| `setting_type` | VARCHAR(20) | ? | reservado | — | C | S005:491, S006:491, S133:469, S186:469 |
| `description` | VARCHAR(255) | ? | NULL | — | C | S005:491, S006:491, S133:469, S186:469 |
| `is_public` | TINYINT(1) | ? | '0' | — | C | S005:491, S006:491, S133:469, S186:469 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S005:491, S006:491, S133:469, S186:469 |
| `updated_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S005:491, S006:491, S133:469, S186:469 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S005:491, S006:491, S133:469, S186:469 |
| UQ | setting_key | `setting_key` | S005:491, S006:491, S133:469, S186:469 |

### tenant_configurations

Configuración multitenant alternativa. Maestra · Plataforma · Alternativa o histórica · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S131:24, S183:24)
- ALTER · ?
- Evidencia PHP · ?
- Dependencias FK · company_id → multitenancy_companies.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT(11) | NO | — | AI | C | S131:24, S183:24 |
| `company_id` | INT(11) | NO | — | — | C | S131:24, S183:24 |
| `database_name` | VARCHAR(100) | NO | — | — | C | S131:24, S183:24 |
| `subdomain` | VARCHAR(100) | ? | NULL | — | C | S131:24, S183:24 |
| `custom_domain` | VARCHAR(255) | ? | NULL | — | C | S131:24, S183:24 |
| `max_employees` | INT(11) | ? | 100 | — | C | S131:24, S183:24 |
| `max_storage_mb` | INT(11) | ? | 1000 | — | C | S131:24, S183:24 |
| `features_enabled` | TEXT | ? | NULL | — | C | S131:24, S183:24 |
| `backup_schedule` | ENUM(…) | ? | reservado | — | C | S131:24, S183:24 |
| `last_backup` | DATETIME | ? | NULL | — | C | S131:24, S183:24 |
| `status` | ENUM(…) | ? | 'active' | — | C | S131:24, S183:24 |
| `created_at` | DATETIME | NO | — | — | C | S131:24, S183:24 |
| `updated_at` | DATETIME | NO | — | — | C | S131:24, S183:24 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S131:24, S183:24 |
| UQ | unique_company | `company_id` | S131:24, S183:24 |
| UQ | unique_database | `database_name` | S131:24, S183:24 |
| UQ | unique_subdomain | `subdomain` | S131:24, S183:24 |
| IX | idx_status | `status` | S131:24, S183:24 |
| IX | idx_tenant_company_status | `company_id,status` | S131:107, S183:107 |

### tenant_metrics

Métricas de uso. Maestra · Plataforma · Alternativa o histórica · Criticidad media.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S131:68, S183:68)
- ALTER · ?
- Evidencia PHP · ?
- Dependencias FK · company_id → multitenancy_companies.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT(11) | NO | — | AI | C | S131:68, S183:68 |
| `company_id` | INT(11) | NO | — | — | C | S131:68, S183:68 |
| `metric_date` | DATE | NO | — | — | C | S131:68, S183:68 |
| `employees_count` | INT(11) | ? | 0 | — | C | S131:68, S183:68 |
| `payrolls_processed` | INT(11) | ? | 0 | — | C | S131:68, S183:68 |
| `storage_used_mb` | DECIMAL(10,2) | ? | 0.00 | — | C | S131:68, S183:68 |
| `database_size_mb` | DECIMAL(10,2) | ? | 0.00 | — | C | S131:68, S183:68 |
| `active_users` | INT(11) | ? | 0 | — | C | S131:68, S183:68 |
| `api_requests` | INT(11) | ? | 0 | — | C | S131:68, S183:68 |
| `login_attempts` | INT(11) | ? | 0 | — | C | S131:68, S183:68 |
| `reports_generated` | INT(11) | ? | reservado | — | C | S131:68, S183:68 |
| `created_at` | DATETIME | NO | — | — | C | S131:68, S183:68 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S131:68, S183:68 |
| UQ | unique_company_date | `company_id,metric_date` | S131:68, S183:68 |
| IX | idx_date | `metric_date` | S131:68, S183:68 |
| IX | idx_metrics_company_date | `company_id,metric_dateDESC` | S131:108, S183:108 |

### tenants

Registro activo y conexión por empresa. Maestra · Plataforma · Maestra S074 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · ?/?/? (S074:3)
- ALTER · S074:24, S075:18, S075:35, S075:52, S075:69, S077:24, S077:41, S077:58, S078:21, S078:49
- Evidencia PHP · P219:1181, P223:24, P231:161, P231:166, P231:174 y 17 más
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | BIGINT UNSIGNED | NO | — | AI | C | S074:3 |
| `slug` | VARCHAR(80) | NO | — | — | C | S074:3 |
| `domain` | VARCHAR(190) | SÍ | — | — | C | S074:3 |
| `subdomain` | VARCHAR(120) | SÍ | — | — | C | S074:3 |
| `status` | ENUM(…) | NO | 'ACTIVE' | — | C | S074:3 |
| `license_key` | VARCHAR(190) | SÍ | — | — | C | S074:3 |
| `license_status` | VARCHAR(40) | SÍ | — | — | C | S074:3 |
| `license_expires_at` | DATETIME | SÍ | — | — | C | S074:3 |
| `db_host` | VARCHAR(190) | SÍ | — | — | C | S074:3 |
| `db_port` | INT | SÍ | — | — | C | S074:3 |
| `db_name` | VARCHAR(190) | SÍ | — | — | C | S074:3 |
| `db_user` | VARCHAR(190) | SÍ | — | — | C | S074:3 |
| `db_pass_enc` | VARBINARY(2048) | SÍ | — | — | C | S074:3 |
| `db_charset` | VARCHAR(40) | SÍ | — | — | C | S074:3 |
| `last_healthcheck_at` | DATETIME | SÍ | — | — | C | S074:3 |
| `created_at` | DATETIME | NO | CURRENT_TIMESTAMP | — | C | S074:3 |
| `updated_at` | DATETIME | NO | CURRENT_TIMESTAMP | — | C | S074:3 |
| `company_name` | VARCHAR(255) | SÍ | — | — | A | S075:18 |
| `ruc` | VARCHAR(50) | SÍ | — | — | A | S075:35 |
| `admin_email` | VARCHAR(190) | SÍ | — | — | A | S075:52 |
| `license_sync_pending` | TINYINT(1) | ? | 0 | — | A | S077:24 |
| `license_sync_error` | TEXT | SÍ | — | — | A | S077:41 |
| `license_last_sync_attempt` | DATETIME | SÍ | — | — | A | S077:58 |
| `slug` | VARCHAR(80) | NO | — | — | A | S078:49 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S074:3 |
| UQ | — | `slug` | S074:3 |
| UQ | — | `domain` | S074:3 |
| UQ | — | `subdomain` | S074:3 |
| IX | idx_tenants_status | `status` | S074:24 |
| UQ | ruc | `ruc` | S075:69 |
| IX | idx_tenants_ruc | `ruc` | S075:86 |
| IX | idx_tenants_admin_email | `admin_email` | S075:103 |
| IX | idx_license_sync_pending | `license_sync_pending,license_last_sync_attempt` | S077:75 |
| IX | idx_tenants_slug | `slug` | S078:40 |

### wizard_logs

Bitácora del asistente. Maestra · Plataforma · Alternativa o histórica · Criticidad media.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S131:47, S183:47)
- ALTER · ?
- Evidencia PHP · ?
- Dependencias FK · company_id → multitenancy_companies.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT(11) | NO | — | AI | C | S131:47, S183:47 |
| `company_id` | INT(11) | ? | NULL | — | C | S131:47, S183:47 |
| `step` | VARCHAR(50) | NO | — | — | C | S131:47, S183:47 |
| `action` | VARCHAR(100) | NO | — | — | C | S131:47, S183:47 |
| `data` | TEXT | ? | NULL | — | C | S131:47, S183:47 |
| `ip_address` | VARCHAR(45) | ? | NULL | — | C | S131:47, S183:47 |
| `user_agent` | TEXT | ? | NULL | — | C | S131:47, S183:47 |
| `status` | ENUM(…) | NO | — | — | C | S131:47, S183:47 |
| `error_message` | TEXT | ? | NULL | — | C | S131:47, S183:47 |
| `execution_time_ms` | INT(11) | ? | NULL | — | C | S131:47, S183:47 |
| `created_at` | DATETIME | NO | — | — | C | S131:47, S183:47 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S131:47, S183:47 |
| IX | idx_company | `company_id` | S131:47, S183:47 |
| IX | idx_step | `step` | S131:47, S183:47 |
| IX | idx_status | `status` | S131:47, S183:47 |
| IX | idx_created | `created_at` | S131:47, S183:47 |
| IX | idx_logs_company_step | `company_id,step,created_atDESC` | S131:109, S183:109 |

## Acceso

### action_definitions

Catálogo de acciones. Empresa · Acceso · Alternativa o histórica · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/? (S039:30)
- ALTER · ?
- Evidencia PHP · P305:539, P305:572
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S039:30 |
| `action_code` | VARCHAR(100) | NO | — | — | C | S039:30 |
| `module` | VARCHAR(50) | NO | — | — | C | S039:30 |
| `name` | VARCHAR(100) | NO | — | — | C | S039:30 |
| `description` | VARCHAR(255) | ? | NULL | — | C | S039:30 |
| `category` | ENUM(…) | ? | reservado | — | C | S039:30 |
| `is_system` | TINYINT(1) | ? | 0 | — | C | S039:30 |
| `status` | TINYINT(1) | ? | 1 | — | C | S039:30 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S039:30 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S039:30 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S039:30 |
| UQ | — | `action_code` | S039:30 |
| IX | idx_module | `module` | S039:30 |
| IX | idx_category | `category` | S039:30 |
| IX | idx_status | `status` | S039:30 |

### activity_logs

Actividad prevista por asistente. Empresa · Acceso · Referencia sin DDL · Criticidad media.

- Motor, charset e intercalación por definición · ?
- ALTER · ?
- Evidencia PHP · ?
- Dependencias FK · ?
- Referencia · P216:72–106. Columnas, tipos, restricciones, predeterminados y existencia física pendientes.

### admin

Cuentas administrativas. Empresa · Acceso · Instalador S009 · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S005:47, S006:47) · CREATE · InnoDB/latin1/latin1_swedish_ci (S007:33, S008:35, S009:89, S134:25, S190:25)
- ALTER · S120:20
- Evidencia PHP · P217:74, P217:251, P251:1200, P270:419, P273:276 y 15 más
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT(11) | NO | — | AI | C | S005:47, S006:47, S007:33, S008:35, S134:25, S190:25 |
| `username` | VARCHAR(50) | NO | — | — | C | S005:47, S006:47 |
| `password` | VARCHAR(255) | NO | — | — | C | S005:47, S006:47 |
| `firstname` | VARCHAR(100) | ? | NULL | — | C | S005:47, S006:47 |
| `lastname` | VARCHAR(100) | ? | NULL | — | C | S005:47, S006:47 |
| `photo` | VARCHAR(255) | ? | NULL | — | C | S005:47, S006:47 |
| `created_on` | TIMESTAMP | NO | current_timestamp() | — | C | S005:47, S006:47 |
| `username` | VARCHAR(30) | NO | — | — | C | S007:33, S008:35, S009:89, S134:25, S190:25 |
| `password` | VARCHAR(60) | NO | — | — | C | S007:33, S008:35, S009:89, S134:25, S190:25 |
| `firstname` | VARCHAR(50) | NO | — | — | C | S007:33, S008:35, S009:89, S134:25, S190:25 |
| `lastname` | VARCHAR(50) | NO | — | — | C | S007:33, S008:35, S009:89, S134:25, S190:25 |
| `photo` | VARCHAR(200) | NO | — | — | C | S007:33, S008:35, S009:89, S134:25, S190:25 |
| `created_on` | DATE | NO | — | — | C | S007:33, S008:35, S009:89, S134:25, S190:25 |
| `role_id` | INT(11) | NO | — | — | C | S007:33, S008:35, S134:25, S190:25 |
| `status` | TINYINT(1) | ? | 1 | — | C | S007:33, S008:35, S134:25, S190:25 |
| `id` | INT | NO | — | AI | C | S009:89 |
| `role_id` | INT | NO | — | — | C | S009:89 |
| `status` | TINYINT(1) | SÍ | 1 | — | C | S009:89 |
| `is_system_admin` | TINYINT(1) | NO | 0 | — | A | S120:20 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S005:47, S006:47, S007:33, S008:35, S009:89, S134:25, S190:25 |
| UQ | username | `username` | S005:47, S006:47 |
| IX | idx_is_system_admin | `is_system_admin` | S120:39 |

### menu_items

Navegación. Empresa · Acceso · Instalador S009 · Criticidad media.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S007:302, S008:304, S009:1234, S134:367, S190:367)
- ALTER · S040:14, S040:23, S040:32, S040:41, S040:50, S040:59, S040:276, S040:288
- Evidencia PHP · P219:1795, P305:161, P305:253, P349:299
- Dependencias FK · parent_id → menu_items.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT(11) | NO | — | AI | C | S007:302, S008:304, S134:367, S190:367 |
| `title` | VARCHAR(100) | NO | — | — | C | S007:302, S008:304 |
| `url` | VARCHAR(255) | NO | — | — | C | S007:302, S008:304, S009:1234, S134:367, S190:367 |
| `icon` | VARCHAR(50) | ? | NULL | — | C | S007:302, S008:304 |
| `parent_id` | INT(11) | ? | NULL | — | C | S007:302, S008:304 |
| `order_position` | INT(11) | ? | 0 | — | C | S007:302, S008:304 |
| `active` | TINYINT(1) | ? | 1 | — | C | S007:302, S008:304 |
| `permissions` | JSON | ? | NULL | — | C | S007:302, S008:304 |
| `created_at` | TIMESTAMP | NO | current_timestamp() | — | C | S007:302, S008:304 |
| `updated_at` | TIMESTAMP | NO | current_timestamp() | — | C | S007:302, S008:304 |
| `id` | INT | NO | — | AI | C | S009:1234 |
| `name` | VARCHAR(100) | NO | — | — | C | S009:1234, S134:367, S190:367 |
| `icon` | VARCHAR(100) | ? | NULL | — | A | S040:14 |
| `description` | VARCHAR(255) | ? | NULL | — | A | S040:23 |
| `status` | TINYINT(1) | ? | 1 | — | A | S040:32 |
| `display_order` | INT | ? | 0 | — | A | S040:41 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | A | S040:50 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | A | S040:59 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S007:302, S008:304, S009:1234, S134:367, S190:367 |
| IX | parent_id | `parent_id` | S007:302, S008:304 |
| IX | idx_status | `status` | S040:276 |
| IX | idx_display_order | `display_order` | S040:288 |

### permissions

Permisos de instalación. Empresa · Acceso · Referencia sin DDL · Criticidad alta.

- Motor, charset e intercalación por definición · ?
- ALTER · ?
- Evidencia PHP · P544:230, P544:237
- Dependencias FK · ?
- Referencia · P544:230, P544:237. Columnas, tipos, restricciones, predeterminados y existencia física pendientes.

### role_actions

Acciones por rol. Empresa · Acceso · Alternativa o histórica · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/? (S039:10)
- ALTER · ?
- Evidencia PHP · P305:478, P305:538, P305:692
- Dependencias FK · role_id → roles.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S039:10 |
| `role_id` | INT | NO | — | — | C | S039:10 |
| `action_code` | VARCHAR(100) | NO | — | — | C | S039:10 |
| `allowed` | TINYINT(1) | ? | 1 | — | C | S039:10 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S039:10 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S039:10 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S039:10 |
| UQ | unique_role_action | `role_id,action_code` | S039:10 |
| IX | idx_role_id | `role_id` | S039:10 |
| IX | idx_action_code | `action_code` | S039:10 |
| IX | idx_allowed | `allowed` | S039:10 |

### role_permissions

Permisos de menú. Empresa · Acceso · Instalador S009 · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S007:456, S008:458, S009:1605, S134:529, S190:529)
- ALTER · ?
- Evidencia PHP · P305:187, P305:252, P349:74, P349:258, P349:267 y 3 más
- Dependencias FK · role_id → roles.id, menu_id → menu_items.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT(11) | NO | — | AI | C | S007:456, S008:458 |
| `role_id` | INT(11) | NO | — | — | C | S007:456, S008:458, S134:529, S190:529 |
| `permission_name` | VARCHAR(100) | NO | — | — | C | S007:456, S008:458 |
| `permission_type` | ENUM(…) | NO | reservado | — | C | S007:456, S008:458 |
| `resource` | VARCHAR(100) | NO | — | — | C | S007:456, S008:458 |
| `created_at` | TIMESTAMP | NO | current_timestamp() | — | C | S007:456, S008:458 |
| `role_id` | INT | NO | — | — | C | S009:1605 |
| `menu_id` | INT | NO | — | — | C | S009:1605 |
| `read_perm` | TINYINT(1) | SÍ | 0 | — | C | S009:1605 |
| `write_perm` | TINYINT(1) | SÍ | 0 | — | C | S009:1605 |
| `delete_perm` | TINYINT(1) | SÍ | 0 | — | C | S009:1605 |
| `menu_id` | INT(11) | NO | — | — | C | S134:529, S190:529 |
| `read_perm` | TINYINT(1) | ? | 0 | — | C | S134:529, S190:529 |
| `write_perm` | TINYINT(1) | ? | 0 | — | C | S134:529, S190:529 |
| `delete_perm` | TINYINT(1) | ? | 0 | — | C | S134:529, S190:529 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S007:456, S008:458 |
| UQ | unique_role_permission | `role_id,permission_name,resource` | S007:456, S008:458 |
| IX | role_id | `role_id` | S007:456, S008:458 |
| PK | — | `role_id,menu_id` | S009:1605, S134:529, S190:529 |
| IX | menu_id | `menu_id` | S009:1605, S134:529, S190:529 |

### roles

Perfiles de acceso. Empresa · Acceso · Instalador S009 · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S007:473, S008:475, S009:1661, S134:549, S190:549) · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S133:38, S186:38)
- ALTER · ?
- Evidencia PHP · P307:17, P307:126, P307:135, P307:146, P349:16 y 5 más
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT(11) | NO | — | AI | C | S007:473, S008:475, S134:549, S190:549 |
| `name` | VARCHAR(50) | NO | — | — | C | S007:473, S008:475, S009:1661, S133:38, S134:549, S186:38, S190:549 |
| `description` | VARCHAR(255) | ? | NULL | — | C | S007:473, S008:475 |
| `active` | TINYINT(1) | ? | 1 | — | C | S007:473, S008:475 |
| `created_at` | TIMESTAMP | NO | current_timestamp() | — | C | S007:473, S008:475, S134:549, S190:549 |
| `updated_at` | TIMESTAMP | NO | current_timestamp() | — | C | S007:473, S008:475 |
| `id` | INT | NO | — | AI | C | S009:1661, S133:38, S186:38 |
| `description` | TEXT | SÍ | — | — | C | S009:1661 |
| `status` | TINYINT(1) | SÍ | 1 | — | C | S009:1661 |
| `created_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:1661 |
| `description` | VARCHAR(200) | ? | NULL | — | C | S133:38, S186:38 |
| `permissions` | JSON | ? | NULL | — | C | S133:38, S186:38 |
| `active` | TINYINT(1) | ? | '1' | — | C | S133:38, S186:38 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S133:38, S186:38 |
| `description` | TEXT | ? | NULL | — | C | S134:549, S190:549 |
| `status` | TINYINT(1) | ? | 1 | — | C | S134:549, S190:549 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S007:473, S008:475, S009:1661, S133:38, S134:549, S186:38, S190:549 |
| UQ | name | `name` | S007:473, S008:475, S133:38, S186:38 |

### route_permissions

Permisos por ruta. Empresa · Acceso · Instalador S009 · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S007:488, S008:490, S009:1681, S134:566, S190:566)
- ALTER · ?
- Evidencia PHP · ?
- Dependencias FK · menu_id → menu_items.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT(11) | NO | — | AI | C | S007:488, S008:490, S134:566, S190:566 |
| `route` | VARCHAR(255) | NO | — | — | C | S007:488, S008:490, S009:1681, S134:566, S190:566 |
| `permission_type` | ENUM(…) | NO | reservado | — | C | S007:488, S008:490 |
| `roles` | JSON | NO | — | — | C | S007:488, S008:490 |
| `created_at` | TIMESTAMP | NO | current_timestamp() | — | C | S007:488, S008:490, S134:566, S190:566 |
| `updated_at` | TIMESTAMP | NO | current_timestamp() | — | C | S007:488, S008:490 |
| `id` | INT | NO | — | AI | C | S009:1681 |
| `menu_id` | INT | NO | — | — | C | S009:1681 |
| `permission_type` | ENUM(…) | SÍ | reservado | — | C | S009:1681 |
| `description` | VARCHAR(255) | SÍ | NULL | — | C | S009:1681 |
| `created_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:1681 |
| `menu_id` | INT(11) | NO | — | — | C | S134:566, S190:566 |
| `permission_type` | ENUM(…) | ? | reservado | — | C | S134:566, S190:566 |
| `description` | VARCHAR(255) | ? | NULL | — | C | S134:566, S190:566 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S007:488, S008:490, S009:1681, S134:566, S190:566 |
| UQ | unique_route_permission | `route,permission_type` | S007:488, S008:490 |
| UQ | route | `route` | S009:1681, S134:566, S190:566 |
| IX | menu_id | `menu_id` | S009:1681, S134:566, S190:566 |

### users

Usuarios en esquemas alternativos. Empresa · Acceso · Alternativa o histórica · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S005:29, S006:29, S133:20, S186:20)
- ALTER · ?
- Evidencia PHP · P217:73, P217:250, P273:275, P320:776, P331:285 y 3 más
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S005:29, S006:29, S133:20, S186:20 |
| `username` | VARCHAR(50) | NO | — | — | C | S005:29, S006:29, S133:20, S186:20 |
| `password` | VARCHAR(255) | NO | — | — | C | S005:29, S006:29, S133:20, S186:20 |
| `email` | VARCHAR(100) | ? | NULL | — | C | S005:29, S006:29, S133:20, S186:20 |
| `role` | VARCHAR(20) | ? | reservado | — | C | S005:29, S006:29, S133:20, S186:20 |
| `active` | TINYINT(1) | ? | '1' | — | C | S005:29, S006:29, S133:20, S186:20 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S005:29, S006:29, S133:20, S186:20 |
| `updated_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S005:29, S006:29, S133:20, S186:20 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S005:29, S006:29, S133:20, S186:20 |
| UQ | username | `username` | S005:29, S006:29, S133:20, S186:20 |
| IX | idx_active | `active` | S005:29, S006:29, S133:20, S186:20 |
| IX | idx_role | `role` | S005:29, S006:29, S133:20, S186:20 |

## Personal

### empleados

Referencia alternativa de personal. Empresa · Personal · Referencia sin DDL · Criticidad alta.

- Motor, charset e intercalación por definición · ?
- ALTER · ?
- Evidencia PHP · ?
- Dependencias FK · ?
- Referencia · S060:72, S159:72. Columnas, tipos, restricciones, predeterminados y existencia física pendientes.

### employee_additional_field_values

Valores adicionales. Empresa · Personal · Migración tenant · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S119:27, S182:27)
- ALTER · ?
- Evidencia PHP · P325:291, P325:324, P326:17, P386:1371
- Dependencias FK · employee_id → employees.id, field_id → employee_additional_fields.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S119:27, S182:27 |
| `employee_id` | INT | NO | — | — | C | S119:27, S182:27 |
| `field_id` | INT | NO | — | — | C | S119:27, S182:27 |
| `valor` | TEXT | ? | — | — | C | S119:27, S182:27 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S119:27, S182:27 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S119:27, S182:27 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S119:27, S182:27 |
| UQ | unique_employee_field | `employee_id,field_id` | S119:27, S182:27 |
| IX | idx_employee | `employee_id` | S119:27, S182:27 |
| IX | idx_field | `field_id` | S119:27, S182:27 |

### employee_additional_fields

Definición de campos. Empresa · Personal · Migración tenant · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S119:10, S182:10)
- ALTER · ?
- Evidencia PHP · P241:363, P241:407, P325:17, P326:42, P326:68 y 1 más
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S119:10, S182:10 |
| `codigo` | VARCHAR(50) | NO | — | — | C | S119:10, S182:10 |
| `etiqueta` | VARCHAR(100) | NO | — | — | C | S119:10, S182:10 |
| `descripcion` | VARCHAR(255) | ? | — | — | C | S119:10, S182:10 |
| `tipo_dato` | ENUM(…) | NO | reservado | — | C | S119:10, S182:10 |
| `valor_defecto` | VARCHAR(255) | ? | — | — | C | S119:10, S182:10 |
| `orden` | INT | ? | 0 | — | C | S119:10, S182:10 |
| `activo` | TINYINT(1) | ? | 1 | — | C | S119:10, S182:10 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S119:10, S182:10 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S119:10, S182:10 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S119:10, S182:10 |
| UQ | — | `codigo` | S119:10, S182:10 |
| IX | idx_codigo | `codigo` | S119:10, S182:10 |
| IX | idx_activo | `activo` | S119:10, S182:10 |
| IX | idx_orden | `orden` | S119:10, S182:10 |

### employee_file_attachments

Adjuntos. Empresa · Personal · Migración tenant · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S108:32)
- ALTER · ?
- Evidencia PHP · P328:29, P329:9, P329:23, P329:38, P329:51
- Dependencias FK · employee_file_id → employee_files.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S108:32 |
| `employee_file_id` | INT | NO | — | — | C | S108:32 |
| `label` | VARCHAR(120) | SÍ | — | — | C | S108:32 |
| `file_path` | VARCHAR(255) | NO | — | — | C | S108:32 |
| `original_name` | VARCHAR(255) | NO | — | — | C | S108:32 |
| `mime_type` | VARCHAR(120) | NO | — | — | C | S108:32 |
| `file_size` | INT | NO | 0 | — | C | S108:32 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S108:32 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S108:32 |
| IX | idx_employee_file_attachments_file | `employee_file_id` | S108:32 |

### employee_file_subtypes

Subtipos de expediente. Empresa · Personal · Migración tenant · Criticidad media.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S103:21)
- ALTER · ?
- Evidencia PHP · P240:1206, P243:458, P243:468, P328:33, P328:49
- Dependencias FK · type_id → employee_file_types.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S103:21 |
| `type_id` | INT | NO | — | — | C | S103:21 |
| `name` | VARCHAR(120) | NO | — | — | C | S103:21 |
| `status` | TINYINT(1) | NO | 1 | — | C | S103:21 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S103:21 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S103:21 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S103:21 |
| UQ | uk_employee_file_subtypes | `type_id,name` | S103:21 |
| IX | idx_employee_file_subtypes_status | `status` | S103:21 |
| IX | idx_employee_file_subtypes_type | `type_id` | S103:21 |

### employee_file_types

Tipos de expediente. Empresa · Personal · Migración tenant · Criticidad media.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S103:9)
- ALTER · ?
- Evidencia PHP · P240:1205, P243:439, P243:448, P328:32, P328:48
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S103:9 |
| `name` | VARCHAR(120) | NO | — | — | C | S103:9 |
| `status` | TINYINT(1) | NO | 1 | — | C | S103:9 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S103:9 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S103:9 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S103:9 |
| UQ | uk_employee_file_types_name | `name` | S103:9 |
| IX | idx_employee_file_types_status | `status` | S103:9 |

### employee_files

Expedientes y correlativos. Empresa · Personal · Migración tenant · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S108:8)
- ALTER · S111:16, S111:33
- Evidencia PHP · P328:9, P328:31, P328:47, P328:148, P328:177
- Dependencias FK · employee_id → employees.id, type_id → employee_file_types.id, subtype_id → employee_file_subtypes.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S108:8 |
| `employee_id` | INT | NO | — | — | C | S108:8 |
| `type_id` | INT | NO | — | — | C | S108:8 |
| `subtype_id` | INT | NO | — | — | C | S108:8 |
| `document_date` | DATE | NO | — | — | C | S108:8 |
| `document_number` | VARCHAR(120) | SÍ | — | — | C | S108:8 |
| `observations` | TEXT | SÍ | — | — | C | S108:8 |
| `extra_fields` | JSON | SÍ | — | — | C | S108:8 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S108:8 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S108:8 |
| `document_year` | SMALLINT UNSIGNED | SÍ | — | — | A | S111:16 |
| `document_sequence` | INT UNSIGNED | SÍ | — | — | A | S111:33 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S108:8 |
| IX | idx_employee_files_employee | `employee_id` | S108:8 |
| IX | idx_employee_files_type | `type_id` | S108:8 |
| IX | idx_employee_files_subtype | `subtype_id` | S108:8 |
| IX | idx_employee_files_document_date | `document_date` | S108:8 |
| IX | idx_employee_files_correlative | `type_id,subtype_id,document_year,document_sequence` | S111:50 |

### employee_payroll_salaries

Salario por tipo y vigencia. Empresa · Personal · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S009:965, S017:11)
- ALTER · S086:14, S092:11
- Evidencia PHP · P331:20, P360:534, P385:1221, P386:436, P553:104 y 2 más
- Dependencias FK · employee_id → employees.id, tipo_planilla_id → tipos_planilla.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:965, S017:11 |
| `employee_id` | INT | NO | — | — | C | S009:965, S017:11 |
| `tipo_planilla_id` | INT | NO | — | — | C | S009:965, S017:11 |
| `sueldo_base` | DECIMAL(10,2) | NO | 0.00 | — | C | S009:965, S017:11 |
| `gastos_representacion` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:965 |
| `fecha_inicio` | DATE | NO | — | — | C | S009:965, S017:11 |
| `fecha_fin` | DATE | SÍ | NULL | — | C | S009:965 |
| `is_active` | TINYINT(1) | NO | 1 | — | C | S009:965, S017:11 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:965 |
| `updated_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:965 |
| `created_by` | INT | SÍ | NULL | — | C | S009:965 |
| `updated_by` | INT | SÍ | NULL | — | C | S009:965 |
| `notes` | TEXT | SÍ | — | — | C | S009:965 |
| `gastos_representacion` | DECIMAL(10,2) | ? | 0.00 | — | C | S017:11 |
| `fecha_fin` | DATE | SÍ | — | — | C | S017:11 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S017:11 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S017:11 |
| `created_by` | INT | SÍ | — | — | C | S017:11 |
| `updated_by` | INT | SÍ | — | — | C | S017:11 |
| `notes` | TEXT | ? | — | — | C | S017:11 |
| `tarifa_hora` | DECIMAL(10,2) | ? | 0.00 | — | A | S086:14 |
| `tarifa_hora` | DECIMAL(10,4) | SÍ | 0.0000 | — | A | S092:11 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:965, S017:11 |
| UQ | unique_employee_payroll_active | `employee_id,tipo_planilla_id,is_active,fecha_fin` | S009:965, S017:11 |
| IX | idx_employee | `employee_id` | S009:965, S017:11 |
| IX | idx_tipo_planilla | `tipo_planilla_id` | S009:965, S017:11 |
| IX | idx_active | `is_active` | S009:965, S017:11 |
| IX | idx_vigencia | `fecha_inicio,fecha_fin` | S009:965, S017:11 |
| IX | idx_employee_tipo | `employee_id,tipo_planilla_id` | S009:965, S017:11 |
| IX | idx_payroll_salaries_tarifa_hora | `tarifa_hora` | S086:32 |

### employees

Ficha laboral y salario. Empresa · Personal · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S005:288, S006:215, S133:166, S186:166) · CREATE · InnoDB/latin1/latin1_swedish_ci (S007:226, S008:228, S009:1033, S134:273, S190:273)
- ALTER · S003:10, S003:15, S003:20, S027:10, S032:12, S037:4, S037:6, S038:4, S038:6, S044:7, S044:14, S044:21, S045:5, S049:6, S049:11, S049:21, S080:18, S083:11, S083:20, S083:23, S086:9, S089:58, S089:78, S089:99, S089:117, S089:135, S089:163, S089:181, S089:199, S092:6, S106:34, S106:60, S106:95, S107:18, S107:57, S109:27, S109:85, S109:105, S117:9, S128:41, S128:69, S128:106, S129:10, S129:15, S129:20, S142:8, S142:16, S162:6, S162:11, S162:21, S167:5, S169:8, S169:15, S169:22, S170:19, S179:12, S181:32, S181:43, S197:8, S197:16, P542:212, P542:217, P543:252
- Evidencia PHP · P218:215, P218:367, P218:597, P218:718, P218:1114 y 217 más
- Dependencias FK · situacion_id → situaciones.id, tipo_planilla_id → tipos_planilla.id, position_id → position.id, schedule_id → schedules.id, cargo_id → cargos.id, funcion_id → funciones.id, partida_id → partidas.id, id_cargo → cargos.id, id_funcion → funciones.id, id_partida → partidas.id, position_id → posiciones.id, organigrama_id → organigrama.id, partida_presupuestaria_id → partidas_presupuestarias.id, departamento_id → organigrama.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `situacion_id` | INT | ? | NULL | — | A | S003:10, S129:10 |
| `tipo_planilla_id` | INT | ? | NULL | — | A | S003:10, S129:10 |
| `id` | INT | NO | — | AI | C | S005:288, S006:215, S009:1033, S133:166, S186:166 |
| `employee_id` | VARCHAR(20) | NO | — | — | C | S005:288, S006:215, S133:166, S186:166 |
| `firstname` | VARCHAR(100) | NO | — | — | C | S005:288, S006:215, S133:166, S186:166 |
| `lastname` | VARCHAR(100) | NO | — | — | C | S005:288, S006:215, S133:166, S186:166 |
| `document_id` | VARCHAR(20) | ? | NULL | — | C | S005:288, S006:215, S133:166, S186:166 |
| `birthdate` | DATE | ? | NULL | — | C | S005:288, S006:215, S133:166, S186:166 |
| `gender` | ENUM(…) | ? | NULL | — | C | S005:288, S006:215, S133:166, S186:166 |
| `address` | TEXT | ? | — | — | C | S005:288, S006:215, S133:166, S186:166 |
| `contact_info` | VARCHAR(255) | ? | NULL | — | C | S005:288, S006:215, S133:166, S186:166 |
| `position_id` | INT | ? | NULL | — | C | S005:288, S006:215, S133:166, S186:166 |
| `cargo_id` | INT | ? | NULL | — | C | S005:288, S006:215 |
| `partida_id` | INT | ? | NULL | — | C | S005:288, S006:215 |
| `funcion_id` | INT | ? | NULL | — | C | S005:288, S006:215 |
| `schedule_id` | INT | ? | NULL | — | C | S005:288, S006:215, S133:166, S186:166 |
| `situacion_id` | INT | ? | NULL | — | C | S005:288, S006:215 |
| `tipo_planilla_id` | INT | ? | NULL | — | C | S005:288, S006:215 |
| `fecha_ingreso` | DATE | ? | NULL | — | C | S005:288, S006:215, S007:226, S008:228, S133:166, S134:273, S186:166, S190:273 |
| `photo` | VARCHAR(255) | ? | NULL | — | C | S005:288, S006:215, S133:166, S186:166 |
| `organigrama_path` | VARCHAR(255) | ? | NULL | — | C | S005:288, S006:215, S007:226, S008:228, S133:166, S134:273, S186:166, S190:273 |
| `active` | TINYINT(1) | ? | '1' | — | C | S005:288, S006:215, S133:166, S186:166 |
| `created_on` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S005:288, S006:215, S133:166, S186:166 |
| `updated_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S005:288, S006:215, S133:166, S186:166 |
| `id` | INT(11) | NO | — | AI | C | S007:226, S008:228, S134:273, S190:273 |
| `employee_id` | VARCHAR(15) | NO | — | — | C | S007:226, S008:228, S009:1033, S134:273, S190:273 |
| `firstname` | VARCHAR(50) | NO | — | — | C | S007:226, S008:228, S009:1033, S134:273, S190:273 |
| `lastname` | VARCHAR(50) | NO | — | — | C | S007:226, S008:228, S009:1033, S134:273, S190:273 |
| `address` | TEXT | NO | — | — | C | S007:226, S008:228, S009:1033, S134:273, S190:273 |
| `birthdate` | DATE | NO | — | — | C | S007:226, S008:228, S009:1033, S134:273, S190:273 |
| `contact_info` | VARCHAR(100) | NO | — | — | C | S007:226, S008:228, S009:1033, S134:273, S190:273 |
| `gender` | VARCHAR(10) | NO | — | — | C | S007:226, S008:228, S009:1033, S134:273, S190:273 |
| `schedule_id` | INT(11) | NO | — | — | C | S007:226, S008:228, S134:273, S190:273 |
| `photo` | VARCHAR(200) | NO | — | — | C | S007:226, S008:228, S009:1033, S134:273, S190:273 |
| `created_on` | DATE | NO | — | — | C | S007:226, S008:228, S009:1033, S134:273, S190:273 |
| `id_partida` | INT(11) | ? | NULL | — | C | S007:226, S008:228, S134:273, S190:273 |
| `id_cargo` | INT(11) | ? | NULL | — | C | S007:226, S008:228, S134:273, S190:273 |
| `id_funcion` | INT(11) | ? | NULL | — | C | S007:226, S008:228, S134:273, S190:273 |
| `position_id` | INT(11) | ? | NULL | — | C | S007:226, S008:228, S134:273, S190:273 |
| `document_id` | VARCHAR(31) | ? | NULL | — | C | S007:226, S008:228, S134:273, S190:273 |
| `situacion_id` | INT(11) | ? | NULL | — | C | S007:226, S008:228, S134:273, S190:273 |
| `tipo_planilla_id` | INT(11) | ? | NULL | — | C | S007:226, S008:228, S134:273, S190:273 |
| `cargo_id` | INT(11) | ? | NULL | — | C | S007:226, S008:228, S134:273, S190:273 |
| `partida_id` | INT(11) | ? | NULL | — | C | S007:226, S008:228, S134:273, S190:273 |
| `funcion_id` | INT(11) | ? | NULL | — | C | S007:226, S008:228, S134:273, S190:273 |
| `fecha_ingreso` | DATE | SÍ | NULL | — | C | S009:1033 |
| `email` | VARCHAR(255) | NO | reservado | — | C | S009:1033 |
| `marca_asistencia` | TINYINT(1) | NO | 1 | — | C | S009:1033 |
| `permite_horas_extras` | TINYINT(1) | NO | 1 | — | C | S009:1033 |
| `schedule_id` | INT | NO | — | — | C | S009:1033 |
| `id_partida` | INT | SÍ | NULL | — | C | S009:1033 |
| `id_cargo` | INT | SÍ | NULL | — | C | S009:1033 |
| `id_funcion` | INT | SÍ | NULL | — | C | S009:1033 |
| `position_id` | INT | SÍ | NULL | — | C | S009:1033 |
| `organigrama_path` | VARCHAR(255) | SÍ | NULL | — | C | S009:1033 |
| `document_id` | VARCHAR(31) | SÍ | NULL | — | C | S009:1033 |
| `clave_seguro_social` | VARCHAR(20) | SÍ | NULL | — | C | S009:1033 |
| `situacion_id` | INT | SÍ | NULL | — | C | S009:1033 |
| `tipo_planilla_id` | VARCHAR(255) | SÍ | NULL | — | C | S009:1033 |
| `sueldo_individual` | DECIMAL(10,2) | SÍ | NULL | — | C | S009:1033 |
| `cargo_id` | INT | SÍ | NULL | — | C | S009:1033 |
| `partida_id` | INT | SÍ | NULL | — | C | S009:1033 |
| `funcion_id` | INT | SÍ | NULL | — | C | S009:1033 |
| `organigrama_id` | INT | SÍ | NULL | — | C | S009:1033 |
| `gastos_representacion` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:1033 |
| `tipo_contrato` | ENUM(…) | SÍ | reservado | — | C | S009:1033 |
| `fecha_inicio_contrato` | DATE | SÍ | NULL | — | C | S009:1033 |
| `fecha_vencimiento_contrato` | DATE | SÍ | NULL | — | C | S009:1033 |
| `numero_contrato` | VARCHAR(50) | SÍ | NULL | — | C | S009:1033 |
| `forma_pago` | ENUM(…) | SÍ | reservado | — | C | S009:1033 |
| `banco` | VARCHAR(100) | SÍ | NULL | — | C | S009:1033 |
| `numero_cuenta` | VARCHAR(50) | SÍ | NULL | — | C | S009:1033 |
| `tipo_cuenta` | ENUM(…) | SÍ | NULL | — | C | S009:1033 |
| `fecha_terminacion` | DATE | SÍ | NULL | — | C | S009:1033 |
| `motivo_terminacion` | VARCHAR(255) | SÍ | NULL | — | C | S009:1033 |
| `marca_asistencia` | TINYINT(1) | NO | 0 | — | A | S027:10 |
| `permite_horas_extras` | TINYINT(1) | NO | 1 | — | A | S032:12 |
| `migration_test_column` | VARCHAR(50) | ? | reservado | — | A | S038:4 |
| `tipo_contrato` | ENUM(…) | ? | reservado | — | A | S044:7, S044:21, S169:8, S169:22 |
| `fecha_inicio_contrato` | DATE | SÍ | — | — | A | S044:7, S044:21, S169:8, S169:22 |
| `fecha_vencimiento_contrato` | DATE | SÍ | — | — | A | S044:7, S044:21, S169:8, S169:22 |
| `numero_contrato` | VARCHAR(50) | SÍ | — | — | A | S044:7, S044:21, S169:8, S169:22 |
| `forma_pago` | ENUM(…) | ? | reservado | — | A | S044:14, S044:21, S169:15, S169:22 |
| `banco` | VARCHAR(100) | SÍ | — | — | A | S044:14, S044:21, S169:15, S169:22 |
| `numero_cuenta` | VARCHAR(50) | SÍ | — | — | A | S044:14, S044:21, S169:15, S169:22 |
| `tipo_cuenta` | ENUM(…) | SÍ | — | — | A | S044:14, S044:21, S169:15, S169:22 |
| `gastos_representacion` | DECIMAL(10,2) | ? | 0.00 | — | A | S045:5, S167:5 |
| `organigrama_id` | INT(11) | SÍ | — | — | A | S049:6, S107:18, S162:6 |
| `partida_presupuestaria_id` | INT | SÍ | — | — | A | S083:11 |
| `tarifa_hora` | DECIMAL(10,2) | ? | 0.00 | — | A | S086:9 |
| `tarifa_hora` | DECIMAL(10,4) | SÍ | 0.0000 | — | A | S092:6 |
| `departamento_id` | INT(11) | SÍ | — | — | A | S106:60, S109:27, S128:69 |
| `tiene_bono_asistencia` | TINYINT(1) | ? | 0 | — | A | S117:9 |
| `sueldo_individual` | DECIMAL(10,2) | ? | NULL | — | C | S134:273, S190:273 |
| `clave_seguro_social` | VARCHAR(20) | SÍ | — | — | A | S142:8, S142:16, S197:8, S197:16 |
| `fecha_terminacion` | DATE | SÍ | NULL | — | A | S179:12 |
| `motivo_terminacion` | VARCHAR(255) | SÍ | NULL | — | A | S179:12 |
| `tipo_planilla_id` | VARCHAR(255) | SÍ | — | — | A | S181:43 |
| `overtime_eligible` | TINYINT(1) | ? | 1 | — | A | P542:212 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| IX | fk_employees_situacion | `situacion_id` | S003:15, S005:288, S006:215, S009:1033, S129:15, S134:273, S190:273 |
| IX | fk_employees_tipo_planilla | `tipo_planilla_id` | S003:15, S005:288, S006:215, S009:1033, S129:15, S134:273, S190:273 |
| PK | — | `id` | S005:288, S006:215, S007:226, S008:228, S009:1033, S133:166, S134:273, S186:166, S190:273 |
| UQ | employee_id | `employee_id` | S005:288, S006:215, S133:166, S186:166 |
| IX | idx_active | `active` | S005:288, S006:215, S133:166, S186:166 |
| IX | idx_position | `position_id` | S005:288, S006:215, S133:166, S186:166 |
| IX | idx_schedule | `schedule_id` | S005:288, S006:215, S133:166, S186:166 |
| IX | idx_document | `document_id` | S005:288, S006:215, S133:166, S186:166 |
| IX | fk_employees_cargo | `cargo_id` | S005:288, S006:215, S009:1033, S134:273, S190:273 |
| IX | fk_employees_partida | `partida_id` | S005:288, S006:215, S009:1033, S134:273, S190:273 |
| IX | fk_employees_funcion | `funcion_id` | S005:288, S006:215, S009:1033, S134:273, S190:273 |
| IX | idx_employee_position_active | `position_id,active` | S005:509, S006:509, S133:487, S186:487 |
| IX | partida_fk | `id_partida` | S007:226, S008:228 |
| IX | cargo_fk | `id_cargo` | S007:226, S008:228 |
| IX | funcion_fk | `id_funcion` | S007:226, S008:228 |
| IX | position_fk | `position_id` | S007:226, S008:228 |
| IX | situacion_fk | `situacion_id` | S007:226, S008:228 |
| IX | tipo_planilla_fk | `tipo_planilla_id` | S007:226, S008:228 |
| IX | cargo_fk2 | `cargo_id` | S007:226, S008:228 |
| IX | partida_fk2 | `partida_id` | S007:226, S008:228 |
| IX | funcion_fk2 | `funcion_id` | S007:226, S008:228 |
| IX | id_partida | `id_partida` | S009:1033, S134:273, S190:273 |
| IX | id_cargo | `id_cargo` | S009:1033, S134:273, S190:273 |
| IX | id_funcion | `id_funcion` | S009:1033, S134:273, S190:273 |
| IX | position_id | `position_id` | S009:1033, S134:273, S190:273 |
| IX | idx_employees_organigrama | `organigrama_id` | S009:1033, S049:18, S107:37, S162:18 |
| IX | idx_employees_fecha_ingreso | `fecha_ingreso` | S009:1033, S062:128, S168:128 |
| IX | idx_employees_tipo_contrato | `tipo_contrato` | S009:1033, S044:47, S169:48 |
| IX | idx_employees_forma_pago | `forma_pago` | S009:1033, S044:48, S169:49 |
| IX | idx_employees_banco | `banco` | S009:1033, S044:49, S169:50 |
| IX | idx_employees_fecha_vencimiento | `fecha_vencimiento_contrato` | S009:1033, S044:50, S169:51 |
| IX | idx_employees_fecha_terminacion | `fecha_terminacion` | S009:1033, S179:17 |
| IX | idx_employees_terminacion_composite | `situacion_id,fecha_terminacion` | S009:1033, S179:18 |
| IX | idx_marca_asistencia | `marca_asistencia` | S009:1033, S027:16 |
| IX | idx_employees_overtime_eligible | `permite_horas_extras` | S009:1033, S032:72 |
| IX | idx_employees_migration_test | `migration_test_column` | S038:6 |
| IX | idx_employees_estado_laboral | `estado_laboral` | S062:129, S168:129 |
| IX | idx_employees_partida_presupuestaria | `partida_presupuestaria_id` | S083:20 |
| IX | idx_employees_tarifa_hora | `tarifa_hora` | S086:31 |
| IX | idx_departamento | `departamento_id` | S089:163, S106:77, S109:65, S128:87 |
| IX | idx_cargo | `cargo_id` | S089:181 |
| IX | idx_funcion | `funcion_id` | S089:199 |
| IX | idx_employees_tiene_bono_asistencia | `tiene_bono_asistencia` | S117:14 |

### temp_employee_planillas

Apoyo temporal de conversión salarial. Empresa · Personal · Temporal de migración · Criticidad alta.

- Motor, charset e intercalación por definición · TEMP · ?/?/? (S017:58)
- ALTER · ?
- Evidencia PHP · ?
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `employee_id` | INT | ? | — | — | C | S017:58 |
| `tipo_planilla_id` | INT | ? | — | — | C | S017:58 |
| `sueldo_individual` | DECIMAL(10,2) | ? | — | — | C | S017:58 |
| `gastos_representacion` | DECIMAL(10,2) | ? | — | — | C | S017:58 |
| `fecha_ingreso` | DATE | ? | — | — | C | S017:58 |

Índices, PK y UNIQUE pendientes.

## Organización

### cargos

Cargos de la estructura. Empresa · Organización · Instalador S009 · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S005:109, S006:109, S133:86, S186:86) · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S007:65, S008:67, S009:666, S134:65, S190:65)
- ALTER · S050:18, S051:17, S051:33, S052:26, S052:32, S052:37, S053:23, S053:29, S053:34, S105:17, S105:52, S106:130, S106:139, S106:157, S128:147, S128:157, S128:176, S154:18, S155:17, S155:33, S156:26, S156:32, S156:37, S157:23, S157:29, S157:34
- Evidencia PHP · P226:128, P240:940, P240:986, P240:993, P240:1160 y 66 más
- Dependencias FK · parent_id → cargos.id, departamento_id → organigrama.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S005:109, S006:109, S009:666, S133:86, S186:86 |
| `descripcion` | VARCHAR(100) | NO | — | — | C | S005:109, S006:109, S133:86, S186:86 |
| `codigo` | VARCHAR(20) | ? | NULL | — | C | S005:109, S006:109, S133:86, S186:86 |
| `active` | TINYINT(1) | ? | '1' | — | C | S005:109, S006:109, S133:86, S186:86 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S005:109, S006:109, S133:86, S186:86 |
| `id` | INT(11) | NO | — | AI | C | S007:65, S008:67, S134:65, S190:65 |
| `codigo` | VARCHAR(20) | NO | — | — | C | S007:65, S008:67, S009:666, S134:65, S190:65 |
| `nombre` | VARCHAR(100) | NO | — | — | C | S007:65, S008:67, S009:666, S134:65, S190:65 |
| `descripcion` | VARCHAR(500) | ? | NULL | — | C | S007:65, S008:67, S134:65, S190:65 |
| `activo` | TINYINT(1) | NO | 1 | — | C | S007:65, S008:67, S009:666, S134:65, S190:65 |
| `descripcion` | VARCHAR(500) | SÍ | NULL | — | C | S009:666 |
| `created_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:666 |
| `updated_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:666 |
| `parent_id` | INT | ? | NULL | — | A | S050:18, S051:17, S052:26, S053:23, S154:18, S155:17, S156:26, S157:23 |
| `nivel_jerarquico` | INT | ? | 1 | — | A | S050:18, S051:17, S052:26, S053:23, S154:18, S155:17, S156:26, S157:23 |
| `orden_organizacional` | INT | ? | 0 | — | A | S050:18, S051:17, S052:26, S053:23, S154:18, S155:17, S156:26, S157:23 |
| `nombre` | VARCHAR(100) | ? | NULL | — | A | S050:18, S154:18 |
| `departamento_id` | INT | SÍ | — | — | A | S105:17 |
| `departamento_id` | INT(11) | SÍ | — | — | A | S106:139, S128:157 |
| `created_at` | TIMESTAMP | NO | current_timestamp() | — | C | S134:65, S190:65 |
| `updated_at` | TIMESTAMP | NO | current_timestamp() | — | C | S134:65, S190:65 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S005:109, S006:109, S007:65, S008:67, S009:666, S133:86, S134:65, S186:86, S190:65 |
| IX | idx_active | `active` | S005:109, S006:109, S133:86, S186:86 |
| UQ | unique_codigo | `codigo` | S009:666, S134:65, S190:65 |
| IX | idx_cargos_parent | `parent_id` | S050:18, S051:17, S052:32, S053:29, S154:18, S155:17, S156:32, S157:29 |
| IX | idx_cargos_nivel | `nivel_jerarquico` | S050:18, S051:17, S052:32, S053:29, S154:18, S155:17, S156:32, S157:29 |
| IX | idx_cargos_hierarchy | `parent_id,nivel_jerarquico,orden_organizacional` | S050:248, S051:158, S052:158, S154:248, S155:158, S156:158 |
| IX | idx_cargos_active_order | `active,orden_organizacional` | S050:250, S154:250 |
| IX | idx_cargos_active_order | `activo,orden_organizacional` | S051:160, S052:164, S155:160, S156:164 |
| IX | idx_departamento | `departamento_id` | S105:34 |

### cuentas_contables

Clasificador renombrado. Empresa · Organización · Renombre S085 · Criticidad alta.

- Motor, charset e intercalación por definición · ?
- ALTER · S085:11, S085:15
- Evidencia PHP · P262:1053, P322:17, P322:62, P322:83, P322:101 y 13 más
- Dependencias FK · ?
- S085:8 renombra partidas. Consultar su ficha para las claves de origen.

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `codigo` | VARCHAR(20) | NO | — | — | A | S085:15 |
| `nombre` | VARCHAR(100) | NO | — | — | A | S085:15 |
| `descripcion` | VARCHAR(500) | SÍ | — | — | A | S085:15 |
| `activo` | TINYINT(1) | NO | 1 | — | A | S085:15 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| UQ | — | `codigo` | S085:15 |

### departments

Departamentos alternativos. Empresa · Organización · Alternativa o histórica · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S005:96, S006:96, S133:71, S186:71)
- ALTER · ?
- Evidencia PHP · P229:2615
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S005:96, S006:96, S133:71, S186:71 |
| `name` | VARCHAR(100) | NO | — | — | C | S005:96, S006:96, S133:71, S186:71 |
| `description` | VARCHAR(255) | ? | NULL | — | C | S005:96, S006:96, S133:71, S186:71 |
| `code` | VARCHAR(20) | ? | NULL | — | C | S005:96, S006:96, S133:71, S186:71 |
| `active` | TINYINT(1) | ? | '1' | — | C | S005:96, S006:96, S133:71, S186:71 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S005:96, S006:96, S133:71, S186:71 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S005:96, S006:96, S133:71, S186:71 |
| UQ | code | `code` | S005:96, S006:96, S133:71, S186:71 |
| IX | idx_active | `active` | S005:96, S006:96, S133:71, S186:71 |

### funciones

Funciones laborales. Empresa · Organización · Instalador S009 · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S005:131, S006:131, S133:112, S186:112) · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S007:289, S008:291, S009:1135, S134:347, S190:347)
- ALTER · S050:8, S051:8, S051:32, S052:8, S052:14, S052:19, S053:8, S053:14, S053:19, S105:70, S105:105, S154:8, S155:8, S155:32, S156:8, S156:14, S156:19, S157:8, S157:14, S157:19
- Evidencia PHP · P226:129, P246:650, P260:124, P262:1052, P324:61 y 23 más
- Dependencias FK · parent_id → funciones.id, cargo_id → cargos.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S005:131, S006:131, S009:1135, S133:112, S186:112 |
| `descripcion` | VARCHAR(100) | NO | — | — | C | S005:131, S006:131, S133:112, S186:112 |
| `codigo` | VARCHAR(20) | ? | NULL | — | C | S005:131, S006:131, S133:112, S186:112 |
| `active` | TINYINT(1) | ? | '1' | — | C | S005:131, S006:131, S133:112, S186:112 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S005:131, S006:131, S133:112, S186:112 |
| `id` | INT(11) | NO | — | AI | C | S007:289, S008:291, S134:347, S190:347 |
| `codigo` | VARCHAR(20) | NO | — | — | C | S007:289, S008:291, S009:1135, S134:347, S190:347 |
| `nombre` | VARCHAR(100) | NO | — | — | C | S007:289, S008:291, S009:1135, S134:347, S190:347 |
| `descripcion` | VARCHAR(500) | ? | NULL | — | C | S007:289, S008:291, S134:347, S190:347 |
| `activo` | TINYINT(1) | NO | 1 | — | C | S007:289, S008:291, S009:1135, S134:347, S190:347 |
| `descripcion` | VARCHAR(500) | SÍ | NULL | — | C | S009:1135 |
| `created_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:1135 |
| `updated_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:1135 |
| `parent_id` | INT | ? | NULL | — | A | S050:8, S051:8, S052:8, S053:8, S154:8, S155:8, S156:8, S157:8 |
| `nivel_jerarquico` | INT | ? | 1 | — | A | S050:8, S051:8, S052:8, S053:8, S154:8, S155:8, S156:8, S157:8 |
| `orden_organizacional` | INT | ? | 0 | — | A | S050:8, S051:8, S052:8, S053:8, S154:8, S155:8, S156:8, S157:8 |
| `nombre` | VARCHAR(100) | ? | NULL | — | A | S050:8, S154:8 |
| `cargo_id` | INT | SÍ | — | — | A | S105:70 |
| `created_at` | TIMESTAMP | NO | current_timestamp() | — | C | S134:347, S190:347 |
| `updated_at` | TIMESTAMP | NO | current_timestamp() | — | C | S134:347, S190:347 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S005:131, S006:131, S007:289, S008:291, S009:1135, S133:112, S134:347, S186:112, S190:347 |
| IX | idx_active | `active` | S005:131, S006:131, S133:112, S186:112 |
| UQ | unique_codigo | `codigo` | S009:1135, S134:347, S190:347 |
| IX | idx_parent_id | `parent_id` | S050:8, S051:8, S052:14, S053:14, S154:8, S155:8, S156:14, S157:14 |
| IX | idx_nivel_jerarquico | `nivel_jerarquico` | S050:8, S051:8, S052:14, S053:14, S154:8, S155:8, S156:14, S157:14 |
| IX | idx_funciones_hierarchy | `parent_id,nivel_jerarquico,orden_organizacional` | S050:247, S051:157, S052:155, S154:247, S155:157, S156:155 |
| IX | idx_funciones_active_order | `active,orden_organizacional` | S050:249, S154:249 |
| IX | idx_funciones_active_order | `activo,orden_organizacional` | S051:159, S052:161, S155:159, S156:161 |
| IX | idx_cargo | `cargo_id` | S105:87 |

### organigrama

Jerarquía de unidades. Empresa · Organización · Instalador S009 · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S007:322, S008:324, S134:382, S190:382) · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S009:1266, S139:14, S146:25, S148:56, S149:34, S150:95, S194:14, S201:25, S203:56, S204:34, S205:95)
- ALTER · S082:7, S082:12, S082:17, S082:26, S090:63, S090:85, S090:138, S104:19, S104:38, S104:56, S104:74, S104:91, S139:44, S146:57, S146:65, S146:68, S148:82, S148:107, S149:50, S150:111, S150:137, S194:44, S201:57, S201:65, S201:68, S203:82, S203:107, S204:50, S205:111, S205:137
- Evidencia PHP · P245:50, P245:276, P252:105, P252:465, P318:84 y 39 más
- Dependencias FK · id_cargo → cargos.id, id_partida → partidas.id, id_funcion → funciones.id, id_padre → organigrama.id, cargo_id → cargos.id, funcion_id → funciones.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT(11) | NO | — | AI | C | S007:322, S008:324, S139:14, S146:25, S148:56, S149:34, S150:95, S194:14, S201:25, S203:56, S204:34, S205:95 |
| `codigo` | VARCHAR(50) | NO | — | — | C | S007:322, S008:324 |
| `descripcion` | VARCHAR(200) | NO | — | — | C | S007:322, S008:324 |
| `sueldo` | DECIMAL(10,2) | ? | 0.00 | — | C | S007:322, S008:324 |
| `id_cargo` | INT(11) | ? | NULL | — | C | S007:322, S008:324 |
| `id_partida` | INT(11) | ? | NULL | — | C | S007:322, S008:324 |
| `id_funcion` | INT(11) | ? | NULL | — | C | S007:322, S008:324 |
| `activo` | TINYINT(1) | ? | 1 | — | C | S007:322, S008:324 |
| `created_at` | TIMESTAMP | NO | current_timestamp() | — | C | S007:322, S008:324 |
| `updated_at` | TIMESTAMP | NO | current_timestamp() | — | C | S007:322, S008:324 |
| `id` | INT | NO | — | AI | C | S009:1266 |
| `descripcion` | VARCHAR(255) | NO | — | — | C | S009:1266, S139:14, S146:25, S148:56, S149:34, S150:95, S194:14, S201:25, S203:56, S204:34, S205:95 |
| `id_padre` | INT | SÍ | NULL | — | C | S009:1266 |
| `path` | VARCHAR(500) | SÍ | NULL | — | C | S009:1266, S139:14, S146:25, S148:56, S149:34, S150:95, S194:14, S201:25, S203:56, S204:34, S205:95 |
| `nivel` | INT | SÍ | 0 | — | C | S009:1266 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:1266 |
| `updated_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:1266 |
| `cargo_id` | INT | SÍ | — | — | A | S082:7, S082:26 |
| `funcion_id` | INT | SÍ | — | — | A | S082:7, S082:26 |
| `nivel_jerarquico` | INT | ? | 0 | — | A | S090:138 |
| `nivel_jerarquico` | INT | SÍ | 0 | — | A | S104:19 |
| `id` | INT(11) | NO | — | — | C | S134:382, S190:382 |
| `descripcion` | VARCHAR(100) | NO | — | — | C | S134:382, S190:382 |
| `id_padre` | INT(11) | ? | NULL | — | C | S134:382, S190:382 |
| `path` | VARCHAR(255) | NO | — | — | C | S134:382, S190:382 |
| `id_padre` | INT(11) | SÍ | NULL | — | C | S139:14, S146:25, S148:56, S149:34, S150:95, S194:14, S201:25, S203:56, S204:34, S205:95 |
| `nivel` | INT(11) | ? | 0 | — | C | S139:14, S146:25, S148:56, S149:34, S150:95, S194:14, S201:25, S203:56, S204:34, S205:95 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S139:14, S146:25, S148:56, S149:34, S150:95, S194:14, S201:25, S203:56, S204:34, S205:95 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S139:14, S146:25, S148:56, S149:34, S150:95, S194:14, S201:25, S203:56, S204:34, S205:95 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S007:322, S008:324, S009:1266, S134:382, S139:14, S146:25, S148:56, S149:34, S150:95, S190:382, S194:14, S201:25, S203:56, S204:34, S205:95 |
| UQ | codigo | `codigo` | S007:322, S008:324 |
| IX | id_cargo | `id_cargo` | S007:322, S008:324 |
| IX | id_partida | `id_partida` | S007:322, S008:324 |
| IX | id_funcion | `id_funcion` | S007:322, S008:324 |
| IX | idx_organigrama_padre | `id_padre` | S009:1266, S139:14, S146:25, S148:56, S149:34, S150:95, S194:14, S201:25, S203:56, S204:34, S205:95 |
| IX | idx_organigrama_path | `path(191)` | S009:1266, S139:14, S148:56, S194:14, S203:56 |
| IX | idx_organigrama_nivel | `nivel` | S009:1266, S139:14, S146:25, S148:56, S149:34, S150:95, S194:14, S201:25, S203:56, S204:34, S205:95 |
| IX | idx_organigrama_cargo | `cargo_id` | S082:12 |
| IX | idx_organigrama_funcion | `funcion_id` | S082:12 |
| IX | id_padre | `id_padre` | S134:382, S190:382 |
| IX | idx_path | `path` | S134:382, S190:382 |
| IX | idx_organigrama_path | `path` | S146:25, S149:34, S150:95, S201:25, S204:34, S205:95 |

### organizational_positions

Supervisión organizativa. Empresa · Organización · Referencia sin DDL · Criticidad alta.

- Motor, charset e intercalación por definición · ?
- ALTER · ?
- Evidencia PHP · P371:662
- Dependencias FK · ?
- Referencia · P371:662. Columnas, tipos, restricciones, predeterminados y existencia física pendientes.

### partidas

Clasificador previo. Empresa · Organización · Instalador S009 · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S005:120, S006:120, S133:99, S186:99) · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S007:360, S008:362, S009:1308, S134:418, S190:418)
- ALTER · ?
- Evidencia PHP · ?
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S005:120, S006:120, S009:1308, S133:99, S186:99 |
| `partida` | VARCHAR(50) | NO | — | — | C | S005:120, S006:120, S133:99, S186:99 |
| `descripcion` | VARCHAR(200) | ? | NULL | — | C | S005:120, S006:120, S133:99, S186:99 |
| `active` | TINYINT(1) | ? | '1' | — | C | S005:120, S006:120, S133:99, S186:99 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S005:120, S006:120, S133:99, S186:99 |
| `id` | INT(11) | NO | — | AI | C | S007:360, S008:362, S134:418, S190:418 |
| `codigo` | VARCHAR(20) | NO | — | — | C | S007:360, S008:362, S009:1308, S134:418, S190:418 |
| `nombre` | VARCHAR(100) | NO | — | — | C | S007:360, S008:362, S009:1308, S134:418, S190:418 |
| `descripcion` | VARCHAR(500) | ? | NULL | — | C | S007:360, S008:362, S134:418, S190:418 |
| `activo` | TINYINT(1) | NO | 1 | — | C | S007:360, S008:362, S009:1308, S134:418, S190:418 |
| `descripcion` | VARCHAR(500) | SÍ | NULL | — | C | S009:1308 |
| `created_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:1308 |
| `updated_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:1308 |
| `partida` | VARCHAR(255) | SÍ | NULL | — | C | S009:1308 |
| `created_at` | TIMESTAMP | NO | current_timestamp() | — | C | S134:418, S190:418 |
| `updated_at` | TIMESTAMP | NO | current_timestamp() | — | C | S134:418, S190:418 |
| `partida` | VARCHAR(255) | ? | NULL | — | C | S134:418, S190:418 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S005:120, S006:120, S007:360, S008:362, S009:1308, S133:99, S134:418, S186:99, S190:418 |
| IX | idx_active | `active` | S005:120, S006:120, S133:99, S186:99 |
| UQ | unique_codigo | `codigo` | S009:1308, S134:418, S190:418 |

### partidas_presupuestarias

Partidas presupuestarias. Empresa · Organización · Migración tenant · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S084:7)
- ALTER · ?
- Evidencia PHP · P341:17, P341:64, P341:87, P341:105
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S084:7 |
| `codigo` | VARCHAR(20) | NO | — | — | C | S084:7 |
| `nombre` | VARCHAR(100) | NO | — | — | C | S084:7 |
| `descripcion` | VARCHAR(500) | SÍ | — | — | C | S084:7 |
| `activo` | TINYINT(1) | NO | 1 | — | C | S084:7 |
| `created_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S084:7 |
| `updated_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S084:7 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S084:7 |
| UQ | — | `codigo` | S084:7 |
| IX | idx_partidas_presupuestarias_codigo | `codigo` | S084:7 |
| IX | idx_partidas_presupuestarias_activo | `activo` | S084:7 |
| IX | idx_partidas_presupuestarias_nombre | `nombre` | S084:7 |

### posiciones

Plazas y sueldo. Empresa · Organización · Instalador S009 · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S005:151, S006:151, S133:125, S186:125) · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S007:419, S008:421, S009:1569, S134:496, S190:496)
- ALTER · S083:34, S083:43, S083:46
- Evidencia PHP · P226:127, P239:486, P239:537, P240:939, P240:985 y 66 más
- Dependencias FK · id_cargo → cargos.id, department_id → departments.id, id_funcion → funciones.id, id_partida → partidas.id, partida_presupuestaria_id → partidas_presupuestarias.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S005:151, S006:151, S009:1569, S133:125, S186:125 |
| `codigo` | VARCHAR(50) | NO | — | — | C | S005:151, S006:151, S007:419, S008:421, S133:125, S186:125 |
| `descripcion` | VARCHAR(200) | ? | NULL | — | C | S005:151, S006:151, S133:125, S186:125 |
| `sueldo` | DECIMAL(10,2) | ? | '0.00' | — | C | S005:151, S006:151, S133:125, S186:125 |
| `id_cargo` | INT | ? | NULL | — | C | S005:151, S006:151, S133:125, S186:125 |
| `id_partida` | INT | ? | NULL | — | C | S005:151, S006:151, S133:125, S186:125 |
| `id_funcion` | INT | ? | NULL | — | C | S005:151, S006:151, S133:125, S186:125 |
| `department_id` | INT | ? | NULL | — | C | S005:151, S006:151, S133:125, S186:125 |
| `active` | TINYINT(1) | ? | '1' | — | C | S005:151, S006:151, S133:125, S186:125 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S005:151, S006:151, S133:125, S186:125 |
| `id` | INT(11) | NO | — | AI | C | S007:419, S008:421, S134:496, S190:496 |
| `descripcion` | VARCHAR(200) | NO | — | — | C | S007:419, S008:421 |
| `sueldo` | DECIMAL(10,2) | ? | 0.00 | — | C | S007:419, S008:421 |
| `id_cargo` | INT(11) | ? | NULL | — | C | S007:419, S008:421, S134:496, S190:496 |
| `id_partida` | INT(11) | ? | NULL | — | C | S007:419, S008:421, S134:496, S190:496 |
| `id_funcion` | INT(11) | ? | NULL | — | C | S007:419, S008:421, S134:496, S190:496 |
| `activo` | TINYINT(1) | ? | 1 | — | C | S007:419, S008:421 |
| `created_at` | TIMESTAMP | NO | current_timestamp() | — | C | S007:419, S008:421 |
| `updated_at` | TIMESTAMP | NO | current_timestamp() | — | C | S007:419, S008:421 |
| `codigo` | VARCHAR(255) | NO | — | — | C | S009:1569, S134:496, S190:496 |
| `id_cargo` | INT | SÍ | NULL | — | C | S009:1569 |
| `id_funcion` | INT | SÍ | NULL | — | C | S009:1569 |
| `id_partida` | INT | SÍ | NULL | — | C | S009:1569 |
| `sueldo` | DECIMAL(10,2) | SÍ | NULL | — | C | S009:1569 |
| `partida_presupuestaria_id` | INT | SÍ | — | — | A | S083:34 |
| `sueldo` | DECIMAL(10,2) | ? | NULL | — | C | S134:496, S190:496 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S005:151, S006:151, S007:419, S008:421, S009:1569, S133:125, S134:496, S186:125, S190:496 |
| IX | idx_active | `active` | S005:151, S006:151, S133:125, S186:125 |
| IX | fk_posiciones_cargo | `id_cargo` | S005:151, S006:151, S133:125, S186:125 |
| IX | fk_posiciones_partida | `id_partida` | S005:151, S006:151, S133:125, S186:125 |
| IX | fk_posiciones_funcion | `id_funcion` | S005:151, S006:151, S133:125, S186:125 |
| IX | fk_posiciones_department | `department_id` | S005:151, S006:151, S133:125, S186:125 |
| UQ | codigo | `codigo` | S007:419, S008:421 |
| IX | id_cargo | `id_cargo` | S007:419, S008:421 |
| IX | id_partida | `id_partida` | S007:419, S008:421 |
| IX | id_funcion | `id_funcion` | S007:419, S008:421 |
| IX | idx_posiciones_partida_presupuestaria | `partida_presupuestaria_id` | S083:43 |

### position

Posición y tarifa. Empresa · Organización · Instalador S009 · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S005:142, S006:142) · CREATE · InnoDB/latin1/latin1_swedish_ci (S007:444, S008:446, S009:1588, S134:514, S190:514)
- ALTER · S132:10, S184:10
- Evidencia PHP · P302:57, P342:188, P342:236, P342:666
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT(11) | NO | — | AI | C | S005:142, S006:142, S007:444, S008:446, S134:514, S190:514 |
| `descripcion` | VARCHAR(255) | NO | — | — | C | S005:142, S006:142 |
| `sueldo` | DECIMAL(10,2) | ? | 0.00 | — | C | S005:142, S006:142 |
| `created_on` | TIMESTAMP | NO | current_timestamp() | — | C | S005:142, S006:142 |
| `description` | VARCHAR(255) | NO | — | — | C | S007:444, S008:446 |
| `rate` | DOUBLE | NO | — | — | C | S007:444, S008:446, S009:1588, S134:514, S190:514 |
| `created_on` | DATE | NO | — | — | C | S007:444, S008:446 |
| `id` | INT | NO | — | AI | C | S009:1588 |
| `description` | VARCHAR(150) | NO | — | — | C | S009:1588, S134:514, S190:514 |
| `sueldo` | DECIMAL(10,2) | ? | 0.00 | — | A | S132:10, S184:10 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S005:142, S006:142, S007:444, S008:446, S009:1588, S134:514, S190:514 |

### positions

Variante de plazas. Empresa · Organización · Referencia sin DDL · Criticidad alta.

- Motor, charset e intercalación por definición · ?
- ALTER · ?
- Evidencia PHP · P218:1880, P218:1985, P262:3521, P262:3567
- Dependencias FK · ?
- Referencia · P218:1880, P218:1985, P262:3521. Columnas, tipos, restricciones, predeterminados y existencia física pendientes.

## Asistencia

### attendance

Marcaciones tradicionales. Empresa · Asistencia · Instalador S009 · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S005:452, S006:452, S133:428, S186:428) · CREATE · InnoDB/latin1/latin1_swedish_ci (S007:50, S008:52, S009:112, S134:46, S190:46)
- ALTER · ?
- Evidencia PHP · P227:145, P266:87, P266:105, P266:123, P266:139 y 13 más
- Dependencias FK · employee_id → employees.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S005:452, S006:452, S009:112, S133:428, S186:428 |
| `employee_id` | INT | NO | — | — | C | S005:452, S006:452, S009:112, S133:428, S186:428 |
| `date` | DATE | NO | — | — | C | S005:452, S006:452, S007:50, S008:52, S009:112, S133:428, S134:46, S186:428, S190:46 |
| `time_in` | TIME | ? | NULL | — | C | S005:452, S006:452, S133:428, S186:428 |
| `time_out` | TIME | ? | NULL | — | C | S005:452, S006:452, S133:428, S186:428 |
| `hours_worked` | DECIMAL(4,2) | ? | '0.00' | — | C | S005:452, S006:452, S133:428, S186:428 |
| `status` | ENUM(…) | ? | reservado | — | C | S005:452, S006:452, S133:428, S186:428 |
| `notes` | TEXT | ? | — | — | C | S005:452, S006:452, S133:428, S186:428 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S005:452, S006:452, S133:428, S186:428 |
| `id` | INT(11) | NO | — | AI | C | S007:50, S008:52, S134:46, S190:46 |
| `employee_id` | INT(11) | NO | — | — | C | S007:50, S008:52, S134:46, S190:46 |
| `time_in` | TIME | NO | — | — | C | S007:50, S008:52, S009:112, S134:46, S190:46 |
| `status` | INT(1) | NO | — | — | C | S007:50, S008:52 |
| `time_out` | TIME | NO | — | — | C | S007:50, S008:52, S009:112, S134:46, S190:46 |
| `num_hr` | DOUBLE | NO | — | — | C | S007:50, S008:52, S009:112, S134:46, S190:46 |
| `status` | INT | NO | — | — | C | S009:112 |
| `status` | INT(11) | NO | — | — | C | S134:46, S190:46 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S005:452, S006:452, S007:50, S008:52, S009:112, S133:428, S134:46, S186:428, S190:46 |
| UQ | unique_employee_date | `employee_id,date` | S005:452, S006:452, S133:428, S186:428 |
| IX | idx_date | `date` | S005:452, S006:452, S133:428, S186:428 |
| IX | idx_status | `status` | S005:452, S006:452, S133:428, S186:428 |

### attendance_absence_log

Ausencias. Empresa · Asistencia · Instalador S009 · Criticidad media.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S009:131, S016:91)
- ALTER · ?
- Evidencia PHP · P219:1575, P229:923, P309:20, P312:409, P363:347 y 12 más
- Dependencias FK · employee_id → employees.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:131, S016:91 |
| `employee_id` | INT | NO | — | — | C | S009:131, S016:91 |
| `absence_date` | DATE | NO | — | — | C | S009:131, S016:91 |
| `absence_type` | VARCHAR(50) | NO | reservado | — | C | S009:131, S016:91 |
| `justified` | TINYINT(1) | SÍ | 0 | — | C | S009:131 |
| `justification_type` | VARCHAR(50) | SÍ | NULL | — | C | S009:131 |
| `justification_document` | VARCHAR(255) | SÍ | NULL | — | C | S009:131 |
| `justification_notes` | TEXT | SÍ | — | — | C | S009:131 |
| `is_working_day` | TINYINT(1) | SÍ | 1 | — | C | S009:131 |
| `day_type` | VARCHAR(50) | SÍ | NULL | — | C | S009:131 |
| `detected_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:131 |
| `detection_method` | VARCHAR(50) | SÍ | reservado | — | C | S009:131 |
| `resolved` | TINYINT(1) | SÍ | 0 | — | C | S009:131 |
| `resolved_at` | TIMESTAMP | SÍ | NULL | — | C | S009:131 |
| `resolved_by` | INT | SÍ | NULL | — | C | S009:131 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:131 |
| `updated_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:131 |
| `justified` | TINYINT(1) | ? | 0 | — | C | S016:91 |
| `justification_type` | VARCHAR(50) | ? | — | — | C | S016:91 |
| `justification_document` | VARCHAR(255) | ? | — | — | C | S016:91 |
| `justification_notes` | TEXT | ? | — | — | C | S016:91 |
| `is_working_day` | TINYINT(1) | ? | 1 | — | C | S016:91 |
| `day_type` | VARCHAR(50) | ? | — | — | C | S016:91 |
| `detected_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S016:91 |
| `detection_method` | VARCHAR(50) | ? | reservado | — | C | S016:91 |
| `resolved` | TINYINT(1) | ? | 0 | — | C | S016:91 |
| `resolved_at` | TIMESTAMP | SÍ | — | — | C | S016:91 |
| `resolved_by` | INT | ? | — | — | C | S016:91 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S016:91 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S016:91 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:131, S016:91 |
| UQ | unique_employee_absence | `employee_id,absence_date` | S009:131, S016:91 |
| IX | idx_absence_date | `absence_date` | S009:131, S016:91 |
| IX | idx_absence_type | `absence_type` | S009:131, S016:91 |
| IX | idx_justified | `justified` | S009:131, S016:91 |
| IX | idx_resolved | `resolved` | S009:131, S016:91 |
| IX | idx_detected_at | `detected_at` | S009:131, S016:91 |

### attendance_alerts

Alertas de jornada. Empresa · Asistencia · Instalador S009 · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S009:163) · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S019:13)
- ALTER · S070:136
- Evidencia PHP · P219:1249, P219:1335, P229:2613, P229:2657, P357:67 y 10 más
- Dependencias FK · employee_id → employees.id, attendance_id → attendance.id, calculation_id → attendance_calculations.id, acknowledged_by → admin.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:163, S019:13 |
| `employee_id` | INT | NO | — | — | C | S009:163, S019:13 |
| `attendance_id` | INT | SÍ | NULL | — | C | S009:163 |
| `calculation_id` | INT | SÍ | NULL | — | C | S009:163 |
| `alert_type` | VARCHAR(100) | NO | — | — | C | S009:163, S019:13 |
| `severity` | ENUM(…) | NO | reservado | — | C | S009:163, S019:13 |
| `title` | VARCHAR(255) | NO | — | — | C | S009:163, S019:13 |
| `message` | TEXT | NO | — | — | C | S009:163, S019:13 |
| `article_reference` | VARCHAR(100) | SÍ | NULL | — | C | S009:163 |
| `metadata` | JSON | SÍ | — | — | C | S009:163 |
| `date` | DATE | NO | — | — | C | S009:163, S019:13 |
| `period_start` | DATE | SÍ | NULL | — | C | S009:163 |
| `period_end` | DATE | SÍ | NULL | — | C | S009:163 |
| `status` | ENUM(…) | NO | 'PENDING' | — | C | S009:163, S019:13 |
| `acknowledged_by` | INT | SÍ | NULL | — | C | S009:163 |
| `acknowledged_at` | DATETIME | SÍ | NULL | — | C | S009:163 |
| `resolved_at` | DATETIME | SÍ | NULL | — | C | S009:163 |
| `notes` | TEXT | SÍ | — | — | C | S009:163 |
| `created_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:163 |
| `updated_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:163 |
| `attendance_id` | INT | ? | — | — | C | S019:13 |
| `calculation_id` | INT | ? | — | — | C | S019:13 |
| `article_reference` | VARCHAR(100) | ? | — | — | C | S019:13 |
| `metadata` | JSON | ? | — | — | C | S019:13 |
| `period_start` | DATE | ? | — | — | C | S019:13 |
| `period_end` | DATE | ? | — | — | C | S019:13 |
| `acknowledged_by` | INT | ? | — | — | C | S019:13 |
| `acknowledged_at` | DATETIME | ? | — | — | C | S019:13 |
| `resolved_at` | DATETIME | ? | — | — | C | S019:13 |
| `notes` | TEXT | ? | — | — | C | S019:13 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S019:13 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S019:13 |
| `metadata` | JSON | ? | — | — | A | S070:136 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:163, S019:13 |
| IX | idx_employee_id | `employee_id` | S009:163, S019:13 |
| IX | idx_attendance_id | `attendance_id` | S009:163, S019:13 |
| IX | idx_calculation_id | `calculation_id` | S009:163, S019:13 |
| IX | idx_alert_type | `alert_type` | S009:163, S019:13 |
| IX | idx_severity | `severity` | S009:163, S019:13 |
| IX | idx_status | `status` | S009:163, S019:13 |
| IX | idx_date | `date` | S009:163, S019:13 |
| IX | idx_employee_status | `employee_id,status` | S009:163, S019:13 |
| IX | idx_severity_status | `severity,status` | S009:163, S019:13 |
| IX | idx_date_range | `period_start,period_end` | S009:163, S019:13 |
| IX | idx_created_at | `created_at` | S009:163, S019:13 |
| IX | acknowledged_by | `acknowledged_by` | S009:163 |
| IX | idx_status_severity_date | `status,severity,date` | S009:163 |
| IX | idx_employee_severity_status | `employee_id,severity,status` | S009:163, S019:135 |
| IX | idx_type_date | `alert_type,date` | S009:163 |
| IX | idx_status_severity_date | `status,severity,dateDESC` | S019:132 |
| IX | idx_type_date | `alert_type,dateDESC` | S019:138 |

### attendance_api_config

Parámetros de integración. Empresa · Asistencia · Instalador S009 · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S009:214, S015:11)
- ALTER · ?
- Evidencia PHP · P310:12
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:214, S015:11 |
| `api_provider` | VARCHAR(50) | NO | reservado | — | C | S009:214, S015:11 |
| `api_key` | VARCHAR(255) | NO | — | — | C | S009:214, S015:11 |
| `app_id` | VARCHAR(255) | NO | — | — | C | S009:214, S015:11 |
| `api_url` | VARCHAR(500) | NO | reservado | — | C | S009:214, S015:11 |
| `sync_enabled` | TINYINT(1) | NO | 1 | — | C | S009:214, S015:11 |
| `sync_interval_minutes` | INT | NO | 15 | — | C | S009:214, S015:11 |
| `last_sync_at` | TIMESTAMP | SÍ | NULL | — | C | S009:214 |
| `last_sync_status` | VARCHAR(20) | SÍ | reservado | — | C | S009:214 |
| `webhook_url` | VARCHAR(500) | SÍ | NULL | — | C | S009:214 |
| `webhook_secret` | VARCHAR(255) | SÍ | NULL | — | C | S009:214 |
| `config_json` | TEXT | SÍ | — | — | C | S009:214 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:214 |
| `updated_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:214 |
| `last_sync_at` | TIMESTAMP | SÍ | — | — | C | S015:11 |
| `last_sync_status` | VARCHAR(20) | ? | reservado | — | C | S015:11 |
| `webhook_url` | VARCHAR(500) | ? | — | — | C | S015:11 |
| `webhook_secret` | VARCHAR(255) | ? | — | — | C | S015:11 |
| `config_json` | TEXT | ? | — | — | C | S015:11 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S015:11 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S015:11 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:214, S015:11 |
| IX | idx_provider | `api_provider` | S009:214, S015:11 |
| IX | idx_sync_enabled | `sync_enabled` | S009:214, S015:11 |
| IX | idx_last_sync | `last_sync_at` | S009:214, S015:11 |

### attendance_calculations

Cálculos diarios. Empresa · Asistencia · Instalador S009 · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S009:244, S016:11)
- ALTER · S021:20, S021:25, S022:8, S022:12, S022:29, S022:33, S022:38, S031:12, S031:39, S070:32, S070:52, S070:80, S070:100, S070:120
- Evidencia PHP · P219:703, P219:881, P219:1443, P219:1679, P311:20 y 17 más
- Dependencias FK · employee_id → employees.id, schedule_id → schedules.id, overtime_approved_by → admin.id, attendance_detail_id → attendance_detail.id, attendance_id → attendance.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:244, S016:11 |
| `attendance_detail_id` | INT | NO | — | — | C | S009:244 |
| `employee_id` | INT | NO | — | — | C | S009:244, S016:11 |
| `date` | DATE | NO | — | — | C | S009:244, S016:11 |
| `schedule_id` | INT | SÍ | NULL | — | C | S009:244 |
| `time_in` | TIME | SÍ | NULL | — | C | S009:244 |
| `time_out` | TIME | SÍ | NULL | — | C | S009:244 |
| `scheduled_time_in` | TIME | SÍ | NULL | — | C | S009:244 |
| `scheduled_time_out` | TIME | SÍ | NULL | — | C | S009:244 |
| `total_hours` | DECIMAL(5,2) | SÍ | 0.00 | — | C | S009:244 |
| `regular_hours` | DECIMAL(5,2) | SÍ | 0.00 | — | C | S009:244 |
| `overtime_hours` | DECIMAL(5,2) | SÍ | 0.00 | — | C | S009:244 |
| `overtime_25_hours` | DECIMAL(5,2) | SÍ | 0.00 | — | C | S009:244 |
| `overtime_50_hours` | DECIMAL(5,2) | SÍ | 0.00 | — | C | S009:244 |
| `overtime_status` | ENUM(…) | NO | reservado | — | C | S009:244 |
| `overtime_approved_by` | INT | SÍ | NULL | — | C | S009:244 |
| `overtime_approved_at` | TIMESTAMP | SÍ | NULL | — | C | S009:244 |
| `overtime_rejection_reason` | VARCHAR(500) | SÍ | NULL | — | C | S009:244 |
| `overtime_notes` | TEXT | SÍ | — | — | C | S009:244 |
| `night_hours` | DECIMAL(5,2) | SÍ | 0.00 | — | C | S009:244 |
| `holiday_hours` | DECIMAL(5,2) | SÍ | 0.00 | — | C | S009:244 |
| `tardiness_minutes` | INT | SÍ | 0 | — | C | S009:244 |
| `is_late` | TINYINT(1) | SÍ | 0 | — | C | S009:244 |
| `early_departure_minutes` | INT | SÍ | 0 | — | C | S009:244 |
| `is_absent` | TINYINT(1) | SÍ | 0 | — | C | S009:244 |
| `absence_type` | VARCHAR(50) | SÍ | NULL | — | C | S009:244 |
| `is_working_day` | TINYINT(1) | SÍ | 1 | — | C | S009:244 |
| `is_holiday` | TINYINT(1) | SÍ | 0 | — | C | S009:244 |
| `is_weekend` | TINYINT(1) | SÍ | 0 | — | C | S009:244 |
| `day_type` | VARCHAR(50) | SÍ | NULL | — | C | S009:244 |
| `lunch_time_minutes` | INT | SÍ | 60 | — | C | S009:244 |
| `is_perfect_attendance` | TINYINT(1) | SÍ | 0 | — | C | S009:244 |
| `punctuality_score` | DECIMAL(5,2) | SÍ | NULL | — | C | S009:244 |
| `notes` | TEXT | SÍ | — | — | C | S009:244 |
| `calculation_details` | JSON | SÍ | — | — | C | S009:244 |
| `calculation_version` | VARCHAR(20) | SÍ | reservado | — | C | S009:244 |
| `calculated_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:244 |
| `recalculated_at` | TIMESTAMP | SÍ | NULL | — | C | S009:244 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:244 |
| `updated_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:244 |
| `attendance_id` | INT | NO | — | — | C | S016:11 |
| `schedule_id` | INT | ? | — | — | C | S016:11 |
| `time_in` | TIME | ? | — | — | C | S016:11 |
| `time_out` | TIME | ? | — | — | C | S016:11 |
| `scheduled_time_in` | TIME | ? | — | — | C | S016:11 |
| `scheduled_time_out` | TIME | ? | — | — | C | S016:11 |
| `total_hours` | DECIMAL(5,2) | ? | 0 | — | C | S016:11 |
| `regular_hours` | DECIMAL(5,2) | ? | 0 | — | C | S016:11 |
| `overtime_hours` | DECIMAL(5,2) | ? | 0 | — | C | S016:11 |
| `overtime_25_hours` | DECIMAL(5,2) | ? | 0 | — | C | S016:11 |
| `overtime_50_hours` | DECIMAL(5,2) | ? | 0 | — | C | S016:11 |
| `night_hours` | DECIMAL(5,2) | ? | 0 | — | C | S016:11 |
| `holiday_hours` | DECIMAL(5,2) | ? | 0 | — | C | S016:11 |
| `tardiness_minutes` | INT | ? | 0 | — | C | S016:11 |
| `is_late` | TINYINT(1) | ? | 0 | — | C | S016:11 |
| `early_departure_minutes` | INT | ? | 0 | — | C | S016:11 |
| `is_absent` | TINYINT(1) | ? | 0 | — | C | S016:11 |
| `absence_type` | VARCHAR(50) | ? | — | — | C | S016:11 |
| `is_working_day` | TINYINT(1) | ? | 1 | — | C | S016:11 |
| `is_holiday` | TINYINT(1) | ? | 0 | — | C | S016:11 |
| `is_weekend` | TINYINT(1) | ? | 0 | — | C | S016:11 |
| `day_type` | VARCHAR(50) | ? | — | — | C | S016:11 |
| `lunch_time_minutes` | INT | ? | 60 | — | C | S016:11 |
| `is_perfect_attendance` | TINYINT(1) | ? | 0 | — | C | S016:11 |
| `punctuality_score` | DECIMAL(5,2) | ? | — | — | C | S016:11 |
| `notes` | TEXT | ? | — | — | C | S016:11 |
| `calculation_details` | JSON | ? | — | — | C | S016:11 |
| `calculation_version` | VARCHAR(20) | ? | reservado | — | C | S016:11 |
| `calculated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S016:11 |
| `recalculated_at` | TIMESTAMP | SÍ | — | — | C | S016:11 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S016:11 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S016:11 |
| `attendance_detail_id` | INT | NO | — | — | A | S022:29, S070:80 |
| `overtime_status` | ENUM(…) | NO | reservado | — | A | S031:12 |
| `overtime_approved_by` | INT UNSIGNED | SÍ | — | — | A | S031:12 |
| `overtime_approved_at` | TIMESTAMP | SÍ | — | — | A | S031:12 |
| `overtime_rejection_reason` | VARCHAR(500) | SÍ | — | — | A | S031:12 |
| `overtime_notes` | TEXT | SÍ | — | — | A | S031:12 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:244, S016:11 |
| UQ | unique_attendance_detail_calc | `attendance_detail_id` | S009:244, S021:25, S022:38, S070:120 |
| IX | schedule_id | `schedule_id` | S009:244 |
| IX | idx_employee_date | `employee_id,date` | S009:244, S016:11 |
| IX | idx_date | `date` | S009:244, S016:11 |
| IX | idx_is_late | `is_late` | S009:244, S016:11 |
| IX | idx_is_absent | `is_absent` | S009:244, S016:11 |
| IX | idx_is_holiday | `is_holiday` | S009:244, S016:11 |
| IX | idx_overtime | `overtime_hours` | S009:244, S016:11 |
| IX | idx_calculated_at | `calculated_at` | S009:244, S016:11 |
| IX | idx_overtime_pending | `overtime_status,date,employee_id` | S009:244, S031:51, S035:8 |
| IX | idx_overtime_approved_by | `overtime_approved_by,overtime_approved_at` | S009:244, S031:56, S035:12 |
| IX | idx_overtime_status_date | `overtime_status,date,overtime_hours` | S009:244, S031:60, S035:16 |
| UQ | unique_attendance_calc | `attendance_id` | S016:11 |
| IX | idx_calc_overtime_eligible | `employee_id,date,overtime_25_hours,overtime_50_hours` | S042:162 |

### attendance_concepts_mapping

Mapeo a conceptos. Empresa · Asistencia · Instalador S009 · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S009:309, S020:14)
- ALTER · ?
- Evidencia PHP · P360:44
- Dependencias FK · concepto_id → concepto.id, situacion_id → situaciones.id, tipo_planilla_id → tipos_planilla.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:309, S020:14 |
| `mapping_name` | VARCHAR(100) | NO | — | — | C | S009:309, S020:14 |
| `mapping_type` | ENUM(…) | NO | — | — | C | S009:309, S020:14 |
| `concepto_id` | INT | NO | — | — | C | S009:309, S020:14 |
| `formula_multiplicador` | VARCHAR(255) | SÍ | NULL | — | C | S009:309 |
| `valor_fijo` | DECIMAL(10,2) | SÍ | NULL | — | C | S009:309 |
| `usar_referencia_valor` | TINYINT(1) | SÍ | 1 | — | C | S009:309 |
| `tipo_planilla_id` | INT | SÍ | NULL | — | C | S009:309 |
| `situacion_id` | INT | SÍ | NULL | — | C | S009:309 |
| `requiere_aprobacion` | TINYINT(1) | SÍ | 0 | — | C | S009:309 |
| `descripcion` | TEXT | SÍ | — | — | C | S009:309 |
| `notas` | TEXT | SÍ | — | — | C | S009:309 |
| `is_active` | TINYINT(1) | SÍ | 1 | — | C | S009:309 |
| `priority` | INT | SÍ | 100 | — | C | S009:309 |
| `created_by` | INT | SÍ | NULL | — | C | S009:309 |
| `created_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:309 |
| `updated_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:309 |
| `formula_multiplicador` | VARCHAR(255) | ? | NULL | — | C | S020:14 |
| `valor_fijo` | DECIMAL(10,2) | ? | NULL | — | C | S020:14 |
| `usar_referencia_valor` | TINYINT(1) | ? | 1 | — | C | S020:14 |
| `tipo_planilla_id` | INT | ? | NULL | — | C | S020:14 |
| `situacion_id` | INT | ? | NULL | — | C | S020:14 |
| `requiere_aprobacion` | TINYINT(1) | ? | 0 | — | C | S020:14 |
| `descripcion` | TEXT | ? | NULL | — | C | S020:14 |
| `notas` | TEXT | ? | NULL | — | C | S020:14 |
| `is_active` | TINYINT(1) | ? | 1 | — | C | S020:14 |
| `priority` | INT | ? | 100 | — | C | S020:14 |
| `created_by` | INT | ? | NULL | — | C | S020:14 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S020:14 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S020:14 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:309, S020:14 |
| IX | idx_mapping_type | `mapping_type` | S009:309, S020:14 |
| IX | idx_concepto | `concepto_id` | S009:309, S020:14 |
| IX | idx_tipo_planilla | `tipo_planilla_id` | S009:309, S020:14 |
| IX | idx_active_priority | `is_active,priority` | S009:309, S020:14 |
| IX | fk_mapping_situacion | `situacion_id` | S009:309 |

### attendance_detail

Detalle de marcación. Empresa · Asistencia · Instalador S009 · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S009:346, S018:90)
- ALTER · S024:10, S025:15, S025:27, S025:39, S025:51, S025:63, S025:75, S025:88, S025:100, S025:108
- Evidencia PHP · P312:11, P314:279, P316:115, P375:448, P552:210 y 2 más
- Dependencias FK · header_id → attendance_header.id, employee_id → employees.id, schedule_id → schedules.id, device_id → attendance_devices.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:346, S018:90 |
| `header_id` | INT | NO | — | — | C | S009:346, S018:90 |
| `employee_id` | INT | NO | — | — | C | S009:346, S018:90 |
| `schedule_id` | INT | SÍ | NULL | — | C | S009:346 |
| `time_in` | TIME | SÍ | NULL | — | C | S009:346 |
| `time_out` | TIME | SÍ | NULL | — | C | S009:346 |
| `lunch_out` | DATETIME | SÍ | NULL | — | C | S009:346 |
| `lunch_in` | DATETIME | SÍ | NULL | — | C | S009:346 |
| `scheduled_lunch_out` | TIME | SÍ | NULL | — | C | S009:346 |
| `scheduled_lunch_in` | TIME | SÍ | NULL | — | C | S009:346 |
| `lunch_duration_minutes` | INT | SÍ | 0 | — | C | S009:346 |
| `lunch_exceeded_minutes` | INT | SÍ | 0 | — | C | S009:346 |
| `scheduled_time_in` | TIME | SÍ | NULL | — | C | S009:346 |
| `scheduled_time_out` | TIME | SÍ | NULL | — | C | S009:346 |
| `device_id` | INT | SÍ | NULL | — | C | S009:346 |
| `external_id` | VARCHAR(100) | SÍ | NULL | — | C | S009:346 |
| `tardiness_minutes` | INT | SÍ | 0 | — | C | S009:346 |
| `is_late` | TINYINT(1) | SÍ | 0 | — | C | S009:346 |
| `early_departure_minutes` | INT | SÍ | 0 | — | C | S009:346 |
| `hours_worked` | DECIMAL(5,2) | SÍ | 0.00 | — | C | S009:346 |
| `status` | ENUM(…) | SÍ | reservado | — | C | S009:346 |
| `justification_type` | ENUM(…) | SÍ | NULL | — | C | S009:346 |
| `justification_notes` | TEXT | SÍ | — | — | C | S009:346 |
| `justification_document` | VARCHAR(255) | SÍ | NULL | — | C | S009:346 |
| `notes` | TEXT | SÍ | — | — | C | S009:346 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:346 |
| `updated_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:346 |
| `schedule_id` | INT | ? | — | — | C | S018:90 |
| `time_in` | TIME | ? | — | — | C | S018:90 |
| `time_out` | TIME | ? | — | — | C | S018:90 |
| `scheduled_time_in` | TIME | ? | — | — | C | S018:90 |
| `scheduled_time_out` | TIME | ? | — | — | C | S018:90 |
| `device_id` | INT | ? | — | — | C | S018:90 |
| `external_id` | VARCHAR(100) | ? | — | — | C | S018:90 |
| `tardiness_minutes` | INT | ? | 0 | — | C | S018:90 |
| `is_late` | TINYINT(1) | ? | 0 | — | C | S018:90 |
| `early_departure_minutes` | INT | ? | 0 | — | C | S018:90 |
| `hours_worked` | DECIMAL(5,2) | ? | 0 | — | C | S018:90 |
| `status` | ENUM(…) | ? | reservado | — | C | S018:90 |
| `justification_type` | ENUM(…) | ? | — | — | C | S018:90 |
| `justification_notes` | TEXT | ? | — | — | C | S018:90 |
| `justification_document` | VARCHAR(255) | ? | — | — | C | S018:90 |
| `notes` | TEXT | ? | — | — | C | S018:90 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S018:90 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S018:90 |
| `lunch_out` | DATETIME | SÍ | — | — | A | S024:10, S025:108 |
| `lunch_in` | DATETIME | SÍ | — | — | A | S024:10, S025:108 |
| `scheduled_lunch_out` | TIME | SÍ | — | — | A | S024:10, S025:108 |
| `scheduled_lunch_in` | TIME | SÍ | — | — | A | S024:10, S025:108 |
| `lunch_duration_minutes` | INT | ? | 0 | — | A | S024:10, S025:108 |
| `lunch_exceeded_minutes` | INT | ? | 0 | — | A | S024:10, S025:108 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:346, S018:90 |
| UQ | unique_header_employee | `header_id,employee_id` | S009:346, S018:90 |
| IX | idx_header | `header_id` | S009:346, S018:90 |
| IX | idx_employee | `employee_id` | S009:346, S018:90 |
| IX | idx_device | `device_id` | S009:346, S018:90 |
| IX | idx_status | `status` | S009:346, S018:90 |
| IX | idx_is_late | `is_late` | S009:346, S018:90 |
| IX | schedule_id | `schedule_id` | S009:346 |
| IX | idx_detail_composite | `header_id,employee_id,status` | S009:346, S018:188 |
| IX | idx_employee_date | `employee_id,header_id` | S009:346, S018:191 |
| IX | idx_lunch_times | `lunch_out,lunch_in` | S009:346, S024:31, S025:129 |
| IX | idx_lunch_duration | `lunch_duration_minutes` | S009:346, S024:32, S025:130 |

### attendance_devices

Dispositivos. Empresa · Asistencia · Instalador S009 · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S009:396, S018:13)
- ALTER · ?
- Evidencia PHP · P312:32, P312:70, P313:11, P314:25, P314:90 y 5 más
- Dependencias FK · created_by → admin.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:396, S018:13 |
| `device_code` | VARCHAR(50) | NO | — | — | C | S009:396, S018:13 |
| `device_name` | VARCHAR(100) | NO | — | — | C | S009:396, S018:13 |
| `device_type` | ENUM(…) | SÍ | reservado | — | C | S009:396 |
| `location` | VARCHAR(100) | SÍ | NULL | — | C | S009:396 |
| `is_active` | TINYINT(1) | SÍ | 1 | — | C | S009:396 |
| `config_json` | TEXT | SÍ | — | — | C | S009:396 |
| `api_url` | VARCHAR(255) | SÍ | NULL | — | C | S009:396 |
| `api_key` | VARCHAR(255) | SÍ | NULL | — | C | S009:396 |
| `file_format` | VARCHAR(50) | SÍ | NULL | — | C | S009:396 |
| `delimiter` | VARCHAR(10) | SÍ | reservado | — | C | S009:396 |
| `date_format` | VARCHAR(20) | SÍ | reservado | — | C | S009:396 |
| `time_format` | VARCHAR(20) | SÍ | reservado | — | C | S009:396 |
| `column_mapping` | TEXT | SÍ | — | — | C | S009:396 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:396 |
| `updated_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:396 |
| `created_by` | INT | SÍ | NULL | — | C | S009:396 |
| `device_type` | ENUM(…) | ? | reservado | — | C | S018:13 |
| `location` | VARCHAR(100) | ? | — | — | C | S018:13 |
| `is_active` | TINYINT(1) | ? | 1 | — | C | S018:13 |
| `config_json` | TEXT | ? | — | — | C | S018:13 |
| `api_url` | VARCHAR(255) | ? | — | — | C | S018:13 |
| `api_key` | VARCHAR(255) | ? | — | — | C | S018:13 |
| `file_format` | VARCHAR(50) | ? | — | — | C | S018:13 |
| `delimiter` | VARCHAR(10) | ? | reservado | — | C | S018:13 |
| `date_format` | VARCHAR(20) | ? | reservado | — | C | S018:13 |
| `time_format` | VARCHAR(20) | ? | reservado | — | C | S018:13 |
| `column_mapping` | TEXT | ? | — | — | C | S018:13 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S018:13 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S018:13 |
| `created_by` | INT | ? | — | — | C | S018:13 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:396, S018:13 |
| UQ | device_code | `device_code` | S009:396 |
| IX | idx_device_code | `device_code` | S009:396, S018:13 |
| IX | idx_device_type | `device_type` | S009:396, S018:13 |
| IX | idx_is_active | `is_active` | S009:396, S018:13 |
| IX | created_by | `created_by` | S009:396 |
| IX | idx_device_active | `is_active,device_type` | S009:396, S018:194 |
| UQ | — | `device_code` | S018:13 |

### attendance_file_imports

Importaciones. Empresa · Asistencia · Instalador S009 · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S009:433, S018:144)
- ALTER · ?
- Evidencia PHP · ?
- Dependencias FK · device_id → attendance_devices.id, imported_by → admin.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:433, S018:144 |
| `device_id` | INT | NO | — | — | C | S009:433, S018:144 |
| `filename` | VARCHAR(255) | NO | — | — | C | S009:433, S018:144 |
| `file_path` | VARCHAR(500) | SÍ | NULL | — | C | S009:433 |
| `file_size` | INT | SÍ | NULL | — | C | S009:433 |
| `total_lines` | INT | SÍ | 0 | — | C | S009:433 |
| `successful_imports` | INT | SÍ | reservado | — | C | S009:433 |
| `failed_imports` | INT | SÍ | reservado | — | C | S009:433 |
| `skipped_lines` | INT | SÍ | 0 | — | C | S009:433 |
| `date_from` | DATE | SÍ | NULL | — | C | S009:433 |
| `date_to` | DATE | SÍ | NULL | — | C | S009:433 |
| `status` | ENUM(…) | SÍ | 'PENDING' | — | C | S009:433 |
| `error_log` | TEXT | SÍ | — | — | C | S009:433 |
| `success_log` | TEXT | SÍ | — | — | C | S009:433 |
| `processing_started_at` | TIMESTAMP | SÍ | NULL | — | C | S009:433 |
| `processing_completed_at` | TIMESTAMP | SÍ | NULL | — | C | S009:433 |
| `processing_duration` | INT | SÍ | NULL | — | C | S009:433 |
| `imported_at` | TIMESTAMP | SÍ | reservado | — | C | S009:433 |
| `imported_by` | INT | SÍ | NULL | — | C | S009:433 |
| `file_path` | VARCHAR(500) | ? | — | — | C | S018:144 |
| `file_size` | INT | ? | — | — | C | S018:144 |
| `total_lines` | INT | ? | 0 | — | C | S018:144 |
| `successful_imports` | INT | ? | reservado | — | C | S018:144 |
| `failed_imports` | INT | ? | reservado | — | C | S018:144 |
| `skipped_lines` | INT | ? | 0 | — | C | S018:144 |
| `date_from` | DATE | ? | — | — | C | S018:144 |
| `date_to` | DATE | ? | — | — | C | S018:144 |
| `status` | ENUM(…) | ? | 'PENDING' | — | C | S018:144 |
| `error_log` | TEXT | ? | — | — | C | S018:144 |
| `success_log` | TEXT | ? | — | — | C | S018:144 |
| `processing_started_at` | TIMESTAMP | SÍ | — | — | C | S018:144 |
| `processing_completed_at` | TIMESTAMP | SÍ | — | — | C | S018:144 |
| `processing_duration` | INT | ? | — | — | C | S018:144 |
| `imported_at` | TIMESTAMP | ? | reservado | — | C | S018:144 |
| `imported_by` | INT | ? | — | — | C | S018:144 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:433, S018:144 |
| IX | idx_device | `device_id` | S009:433, S018:144 |
| IX | idx_status | `status` | S009:433, S018:144 |
| IX | idx_imported_at | `imported_at` | S009:433, S018:144 |
| IX | idx_date_range | `date_from,date_to` | S009:433, S018:144 |
| IX | imported_by | `imported_by` | S009:433 |

### attendance_header

Cabecera de jornada. Empresa · Asistencia · Instalador S009 · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S009:471, S018:49)
- ALTER · ?
- Evidencia PHP · P312:69, P312:107, P312:124, P312:462, P312:506 y 7 más
- Dependencias FK · device_id → attendance_devices.id, processed_by → admin.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:471, S018:49 |
| `attendance_date` | DATE | NO | — | — | C | S009:471, S018:49 |
| `device_id` | INT | SÍ | NULL | — | C | S009:471 |
| `total_records` | INT | SÍ | 0 | — | C | S009:471 |
| `total_employees` | INT | SÍ | 0 | — | C | S009:471 |
| `total_on_time` | INT | SÍ | 0 | — | C | S009:471 |
| `total_late` | INT | SÍ | 0 | — | C | S009:471 |
| `total_absent` | INT | SÍ | 0 | — | C | S009:471 |
| `is_processed` | TINYINT(1) | SÍ | 0 | — | C | S009:471 |
| `processed_at` | TIMESTAMP | SÍ | NULL | — | C | S009:471 |
| `processed_by` | INT | SÍ | NULL | — | C | S009:471 |
| `sync_batch_id` | VARCHAR(100) | SÍ | NULL | — | C | S009:471 |
| `synced_from` | ENUM(…) | SÍ | reservado | — | C | S009:471 |
| `file_import_id` | INT | SÍ | NULL | — | C | S009:471 |
| `notes` | TEXT | SÍ | — | — | C | S009:471 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:471 |
| `updated_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:471 |
| `device_id` | INT | ? | — | — | C | S018:49 |
| `total_records` | INT | ? | 0 | — | C | S018:49 |
| `total_employees` | INT | ? | 0 | — | C | S018:49 |
| `total_on_time` | INT | ? | 0 | — | C | S018:49 |
| `total_late` | INT | ? | 0 | — | C | S018:49 |
| `total_absent` | INT | ? | 0 | — | C | S018:49 |
| `is_processed` | TINYINT(1) | ? | 0 | — | C | S018:49 |
| `processed_at` | TIMESTAMP | SÍ | — | — | C | S018:49 |
| `processed_by` | INT | ? | — | — | C | S018:49 |
| `sync_batch_id` | VARCHAR(100) | ? | — | — | C | S018:49 |
| `synced_from` | ENUM(…) | ? | reservado | — | C | S018:49 |
| `file_import_id` | INT | ? | — | — | C | S018:49 |
| `notes` | TEXT | ? | — | — | C | S018:49 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S018:49 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S018:49 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:471, S018:49 |
| UQ | unique_date_device | `attendance_date,device_id` | S009:471, S018:49 |
| IX | idx_attendance_date | `attendance_date` | S009:471, S018:49 |
| IX | idx_processed | `is_processed` | S009:471, S018:49 |
| IX | idx_synced_from | `synced_from` | S009:471, S018:49 |
| IX | idx_sync_batch | `sync_batch_id` | S009:471, S018:49 |
| IX | device_id | `device_id` | S009:471 |
| IX | processed_by | `processed_by` | S009:471 |

### attendance_raw_data

Entrada de eventos. Empresa · Asistencia · Instalador S009 · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S009:505, S015:46)
- ALTER · S212:18
- Evidencia PHP · P271:154, P271:193, P362:587, P362:624, P555:44
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:505, S015:46 |
| `external_id` | VARCHAR(100) | SÍ | NULL | — | C | S009:505 |
| `api_provider` | VARCHAR(50) | NO | reservado | — | C | S009:505, S015:46 |
| `entity_type` | VARCHAR(50) | NO | — | — | C | S009:505, S015:46 |
| `raw_json` | TEXT | NO | — | — | C | S009:505, S015:46 |
| `processed` | TINYINT(1) | NO | 0 | — | C | S009:505, S015:46 |
| `processed_at` | TIMESTAMP | SÍ | NULL | — | C | S009:505 |
| `processing_error` | TEXT | SÍ | — | — | C | S009:505 |
| `received_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:505 |
| `sync_batch_id` | INT | SÍ | NULL | — | C | S009:505 |
| `external_id` | VARCHAR(100) | ? | — | — | C | S015:46 |
| `processed_at` | TIMESTAMP | SÍ | — | — | C | S015:46 |
| `processing_error` | TEXT | ? | — | — | C | S015:46 |
| `received_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S015:46 |
| `sync_batch_id` | INT | ? | — | — | C | S015:46 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:505, S015:46 |
| IX | idx_external_id | `external_id` | S009:505, S015:46 |
| IX | idx_provider | `api_provider` | S009:505, S015:46 |
| IX | idx_entity_type | `entity_type` | S009:505, S015:46 |
| IX | idx_processed | `processed` | S009:505, S015:46 |
| IX | idx_received_at | `received_at` | S009:505, S015:46 |
| IX | idx_sync_batch | `sync_batch_id` | S009:505, S015:46 |

### attendance_records

Registros normalizados. Empresa · Asistencia · Instalador S009 · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S009:529, S023:16)
- ALTER · S122:12, S212:14
- Evidencia PHP · P315:17, P362:1112, P374:614, P374:645, P567:203
- Dependencias FK · detail_id → attendance_detail.id, device_id → attendance_devices.id, duplicate_of → attendance_records.id, employee_id → employees.id, raw_data_id → attendance_raw_data.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:529, S023:16 |
| `raw_data_id` | INT | SÍ | NULL | — | C | S009:529 |
| `external_id` | VARCHAR(100) | SÍ | NULL | — | C | S009:529 |
| `employee_id` | INT | NO | — | — | C | S009:529, S023:16 |
| `timestamp` | DATETIME | NO | — | — | C | S009:529, S023:16 |
| `punch_date` | DATE | NO | — | — | C | S009:529, S023:16 |
| `punch_time` | TIME | NO | — | — | C | S009:529, S023:16 |
| `punch_type` | ENUM(…) | NO | — | — | C | S009:529, S023:16 |
| `device_id` | INT | SÍ | NULL | — | C | S009:529 |
| `device_serial` | VARCHAR(100) | SÍ | NULL | — | C | S009:529 |
| `source` | ENUM(…) | SÍ | reservado | — | C | S009:529 |
| `is_processed` | TINYINT(1) | SÍ | 0 | — | C | S009:529 |
| `processed_at` | TIMESTAMP | SÍ | NULL | — | C | S009:529 |
| `detail_id` | INT | SÍ | NULL | — | C | S009:529 |
| `is_duplicate` | TINYINT(1) | SÍ | 0 | — | C | S009:529 |
| `duplicate_of` | INT | SÍ | NULL | — | C | S009:529 |
| `record_hash` | VARCHAR(64) | SÍ | NULL | — | C | S009:529 |
| `metadata` | JSON | SÍ | — | — | C | S009:529 |
| `notes` | TEXT | SÍ | — | — | C | S009:529 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:529 |
| `updated_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:529 |
| `raw_data_id` | INT | ? | — | — | C | S023:16 |
| `external_id` | VARCHAR(100) | ? | — | — | C | S023:16 |
| `device_id` | INT | ? | — | — | C | S023:16 |
| `device_serial` | VARCHAR(100) | ? | — | — | C | S023:16 |
| `source` | ENUM(…) | ? | reservado | — | C | S023:16 |
| `is_processed` | TINYINT(1) | ? | 0 | — | C | S023:16 |
| `processed_at` | TIMESTAMP | SÍ | — | — | C | S023:16 |
| `detail_id` | INT | ? | — | — | C | S023:16 |
| `is_duplicate` | TINYINT(1) | ? | 0 | — | C | S023:16 |
| `duplicate_of` | INT | ? | — | — | C | S023:16 |
| `record_hash` | VARCHAR(64) | ? | — | — | C | S023:16 |
| `metadata` | JSON | ? | — | — | C | S023:16 |
| `notes` | TEXT | ? | — | — | C | S023:16 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S023:16 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S023:16 |
| `id` | INT | NO | — | AI | A | S122:12 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:529, S023:16, S122:12 |
| UQ | record_hash | `record_hash` | S009:529 |
| IX | idx_employee | `employee_id` | S009:529, S023:16 |
| IX | idx_date | `punch_date` | S009:529, S023:16 |
| IX | idx_timestamp | `timestamp` | S009:529, S023:16 |
| IX | idx_processed | `is_processed` | S009:529, S023:16 |
| IX | idx_duplicate | `is_duplicate` | S009:529, S023:16 |
| IX | idx_external_id | `external_id` | S009:529, S023:16 |
| IX | idx_source | `source` | S009:529, S023:16 |
| IX | idx_device | `device_id` | S009:529, S023:16 |
| IX | idx_detail | `detail_id` | S009:529, S023:16 |
| IX | idx_employee_date | `employee_id,punch_date` | S009:529, S023:16 |
| IX | idx_employee_date_type | `employee_id,punch_date,punch_type` | S009:529, S023:16 |
| IX | idx_date_processed | `punch_date,is_processed` | S009:529, S023:16 |
| IX | fk_records_raw_data | `raw_data_id` | S009:529 |
| IX | fk_records_duplicate | `duplicate_of` | S009:529 |
| UQ | — | `record_hash` | S023:16 |

### attendance_sync_log

Historial de sincronización. Empresa · Asistencia · Instalador S009 · Criticidad media.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S009:578, S015:80)
- ALTER · ?
- Evidencia PHP · P228:52, P228:492, P228:528, P228:560, P228:567 y 4 más
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:578, S015:80 |
| `sync_type` | VARCHAR(50) | NO | — | — | C | S009:578, S015:80 |
| `start_time` | TIMESTAMP | NO | — | — | C | S009:578, S015:80 |
| `end_time` | TIMESTAMP | SÍ | NULL | — | C | S009:578 |
| `duration_seconds` | INT | SÍ | NULL | — | C | S009:578 |
| `records_fetched` | INT | SÍ | 0 | — | C | S009:578 |
| `records_inserted` | INT | SÍ | 0 | — | C | S009:578 |
| `records_updated` | INT | SÍ | 0 | — | C | S009:578 |
| `records_skipped` | INT | SÍ | 0 | — | C | S009:578 |
| `errors_count` | INT | SÍ | 0 | — | C | S009:578 |
| `error_details` | TEXT | SÍ | — | — | C | S009:578 |
| `status` | VARCHAR(20) | NO | reservado | — | C | S009:578, S015:80 |
| `status_message` | TEXT | SÍ | — | — | C | S009:578 |
| `triggered_by` | VARCHAR(100) | SÍ | NULL | — | C | S009:578 |
| `api_provider` | VARCHAR(50) | SÍ | reservado | — | C | S009:578 |
| `filters_json` | TEXT | SÍ | — | — | C | S009:578 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:578 |
| `end_time` | TIMESTAMP | SÍ | — | — | C | S015:80 |
| `duration_seconds` | INT | ? | — | — | C | S015:80 |
| `records_fetched` | INT | ? | 0 | — | C | S015:80 |
| `records_inserted` | INT | ? | 0 | — | C | S015:80 |
| `records_updated` | INT | ? | 0 | — | C | S015:80 |
| `records_skipped` | INT | ? | 0 | — | C | S015:80 |
| `errors_count` | INT | ? | 0 | — | C | S015:80 |
| `error_details` | TEXT | ? | — | — | C | S015:80 |
| `status_message` | TEXT | ? | — | — | C | S015:80 |
| `triggered_by` | VARCHAR(100) | ? | — | — | C | S015:80 |
| `api_provider` | VARCHAR(50) | ? | reservado | — | C | S015:80 |
| `filters_json` | TEXT | ? | — | — | C | S015:80 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S015:80 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:578, S015:80 |
| IX | idx_sync_type | `sync_type` | S009:578, S015:80 |
| IX | idx_status | `status` | S009:578, S015:80 |
| IX | idx_start_time | `start_time` | S009:578, S015:80 |
| IX | idx_api_provider | `api_provider` | S009:578, S015:80 |
| IX | idx_triggered_by | `triggered_by` | S009:578, S015:80 |

### business_calendar

Calendario laboral. Empresa · Asistencia · Instalador S009 · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S009:608, S061:6, S172:6)
- ALTER · S029:9
- Evidencia PHP · P222:63, P233:29, P233:56, P270:659, P317:11 y 19 más
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:608, S061:6, S172:6 |
| `date_value` | DATE | NO | — | — | C | S009:608, S061:6, S172:6 |
| `day_type` | ENUM(…) | NO | reservado | — | C | S009:608, S061:6, S172:6 |
| `status` | ENUM(…) | NO | reservado | — | C | S009:608, S061:6, S172:6 |
| `is_paid_holiday` | TINYINT(1) | NO | 0 | — | C | S009:608 |
| `description` | VARCHAR(255) | SÍ | NULL | — | C | S009:608 |
| `is_weekend` | TINYINT(1) | SÍ | 0 | — | C | S009:608 |
| `year_value` | YEAR | NO | — | — | C | S009:608, S061:6, S172:6 |
| `month_value` | TINYINT | NO | — | — | C | S009:608, S061:6, S172:6 |
| `day_of_week` | TINYINT | NO | — | — | C | S009:608, S061:6, S172:6 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:608 |
| `updated_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:608 |
| `is_paid_holiday` | TINYINT(1) | NO | 0 | — | A | S029:9 |
| `description` | VARCHAR(255) | SÍ | — | — | C | S061:6, S172:6 |
| `is_weekend` | BOOLEAN | ? | FALSE | — | C | S061:6, S172:6 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S061:6, S172:6 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S061:6, S172:6 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:608, S061:6, S172:6 |
| UQ | date_value | `date_value` | S009:608 |
| IX | idx_date | `date_value` | S009:608, S061:6, S172:6 |
| IX | idx_year_month | `year_value,month_value` | S009:608, S061:6, S172:6 |
| IX | idx_day_type | `day_type` | S009:608, S061:6, S172:6 |
| IX | idx_status | `status` | S009:608, S061:6, S172:6 |
| IX | idx_paid_holiday | `is_paid_holiday,day_type` | S029:15 |
| UQ | — | `date_value` | S061:6, S172:6 |

### calendar_sync_log

Bitácora de calendario. Empresa · Asistencia · Instalador S009 · Criticidad media.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S009:633, S030:8)
- ALTER · ?
- Evidencia PHP · P376:330, P376:365
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | BIGINT UNSIGNED | NO | — | AI | C | S009:633, S030:8 |
| `sync_type` | ENUM(…) | NO | reservado | — | C | S009:633, S030:8 |
| `start_time` | DATETIME | NO | — | — | C | S009:633, S030:8 |
| `end_time` | DATETIME | SÍ | NULL | — | C | S009:633 |
| `duration_seconds` | INT UNSIGNED | SÍ | NULL | — | C | S009:633 |
| `status` | ENUM(…) | NO | reservado | — | C | S009:633, S030:8 |
| `status_message` | TEXT | SÍ | — | — | C | S009:633, S030:8 |
| `triggered_by` | VARCHAR(100) | SÍ | NULL | — | C | S009:633 |
| `records_fetched` | INT UNSIGNED | NO | 0 | — | C | S009:633, S030:8 |
| `records_inserted` | INT UNSIGNED | NO | 0 | — | C | S009:633, S030:8 |
| `records_updated` | INT UNSIGNED | NO | 0 | — | C | S009:633, S030:8 |
| `records_skipped` | INT UNSIGNED | NO | 0 | — | C | S009:633, S030:8 |
| `records_deleted` | INT UNSIGNED | NO | 0 | — | C | S009:633, S030:8 |
| `errors_count` | INT UNSIGNED | NO | 0 | — | C | S009:633, S030:8 |
| `error_details` | JSON | SÍ | — | — | C | S009:633, S030:8 |
| `options_json` | JSON | SÍ | — | — | C | S009:633, S030:8 |
| `created_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:633, S030:8 |
| `end_time` | DATETIME | SÍ | — | — | C | S030:8 |
| `duration_seconds` | INT UNSIGNED | SÍ | — | — | C | S030:8 |
| `triggered_by` | VARCHAR(100) | SÍ | — | — | C | S030:8 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:633, S030:8 |
| IX | idx_sync_type | `sync_type` | S009:633, S030:8 |
| IX | idx_status | `status` | S009:633, S030:8 |
| IX | idx_start_time | `start_time` | S009:633, S030:8 |
| IX | idx_triggered_by | `triggered_by` | S009:633, S030:8 |

### employee_daily_schedules

Turno individual diario. Empresa · Asistencia · Migración tenant · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S095:1)
- ALTER · ?
- Evidencia PHP · P327:10, P362:1037
- Dependencias FK · employee_id → employees.id, schedule_id → schedules.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT(11) | NO | — | AI | C | S095:1 |
| `employee_id` | INT(11) | NO | — | — | C | S095:1 |
| `date` | DATE | NO | — | — | C | S095:1 |
| `schedule_id` | INT(11) | NO | — | — | C | S095:1 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S095:1 |
| `updated_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S095:1 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S095:1 |
| UQ | unique_employee_date | `employee_id,date` | S095:1 |
| IX | fk_employee_daily_schedules_employee | `employee_id` | S095:1 |
| IX | fk_employee_daily_schedules_schedule | `schedule_id` | S095:1 |

### horarios

Horarios previstos por configuración. Empresa · Asistencia · Referencia sin DDL · Criticidad alta.

- Motor, charset e intercalación por definición · ?
- ALTER · ?
- Evidencia PHP · ?
- Dependencias FK · ?
- Referencia · P216:72–106. Columnas, tipos, restricciones, predeterminados y existencia física pendientes.

### overtime

Horas extraordinarias históricas. Empresa · Asistencia · Instalador S009 · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/latin1/latin1_swedish_ci (S007:347, S008:349, S009:1291, S134:401, S190:401)
- ALTER · ?
- Evidencia PHP · ?
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT(11) | NO | — | AI | C | S007:347, S008:349, S134:401, S190:401 |
| `employee_id` | VARCHAR(15) | NO | — | — | C | S007:347, S008:349, S009:1291, S134:401, S190:401 |
| `hours` | DOUBLE | NO | — | — | C | S007:347, S008:349, S009:1291, S134:401, S190:401 |
| `rate` | DOUBLE | NO | — | — | C | S007:347, S008:349, S009:1291, S134:401, S190:401 |
| `date_overtime` | DATE | NO | — | — | C | S007:347, S008:349, S009:1291, S134:401, S190:401 |
| `id` | INT | NO | — | AI | C | S009:1291 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S007:347, S008:349, S009:1291, S134:401, S190:401 |

### overtime_approval_history

Historial de decisiones. Empresa · Asistencia · Migración tenant · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S042:94, S124:44)
- ALTER · ?
- Evidencia PHP · P339:20, P384:267, P559:190
- Dependencias FK · approval_id → overtime_approvals.id, performed_by → admin.id, user_id → admin.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S042:94 |
| `approval_id` | INT | NO | — | — | C | S042:94 |
| `action` | ENUM(…) | NO | — | — | C | S042:94, S124:44 |
| `performed_by` | INT | NO | — | — | C | S042:94 |
| `previous_status` | VARCHAR(50) | ? | NULL | — | C | S042:94 |
| `new_status` | VARCHAR(50) | ? | NULL | — | C | S042:94 |
| `comments` | TEXT | ? | NULL | — | C | S042:94 |
| `changes_summary` | TEXT | ? | NULL | — | C | S042:94 |
| `ip_address` | VARCHAR(45) | ? | NULL | — | C | S042:94 |
| `user_agent` | VARCHAR(255) | ? | NULL | — | C | S042:94 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S042:94 |
| `id` | BIGINT UNSIGNED | NO | — | AI | C | S124:44 |
| `approval_id` | BIGINT UNSIGNED | NO | — | — | C | S124:44 |
| `user_id` | INT | NO | — | — | C | S124:44 |
| `previous_status` | ENUM(…) | SÍ | — | — | C | S124:44 |
| `new_status` | ENUM(…) | NO | — | — | C | S124:44 |
| `comments` | TEXT | SÍ | — | — | C | S124:44 |
| `ip_address` | VARCHAR(45) | SÍ | — | — | C | S124:44 |
| `user_agent` | VARCHAR(255) | SÍ | — | — | C | S124:44 |
| `created_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S124:44 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S042:94, S124:44 |
| IX | idx_approval | `approval_id` | S042:94 |
| IX | idx_action | `action` | S042:94, S124:44 |
| IX | idx_performer | `performed_by` | S042:94 |
| IX | idx_created | `created_at` | S042:94 |
| IX | idx_approval_id | `approval_id` | S124:44 |
| IX | idx_user_id | `user_id` | S124:44 |
| IX | idx_created_at | `created_at` | S124:44 |

### overtime_approvals

Aprobaciones de horas. Empresa · Asistencia · Migración tenant · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S042:14, S124:9)
- ALTER · ?
- Evidencia PHP · P338:20, P339:159, P371:709, P384:200, P559:186
- Dependencias FK · employee_id → employees.id, current_approver_id → admin.id, approved_by_level_1 → admin.id, approved_by_level_2 → admin.id, rejected_by → admin.id, approver_id → admin.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S042:14 |
| `employee_id` | INT | NO | — | — | C | S042:14, S124:9 |
| `period_start` | DATE | NO | — | — | C | S042:14, S124:9 |
| `period_end` | DATE | NO | — | — | C | S042:14, S124:9 |
| `total_overtime_25` | DECIMAL(10,2) | ? | 0 | — | C | S042:14 |
| `total_overtime_50` | DECIMAL(10,2) | ? | 0 | — | C | S042:14 |
| `total_hours` | DECIMAL(10,2) | ? | 0 | — | C | S042:14 |
| `hourly_rate` | DECIMAL(10,2) | ? | reservado | — | C | S042:14 |
| `total_amount` | DECIMAL(10,2) | ? | 0 | — | C | S042:14 |
| `approval_level` | INT | ? | 1 | — | C | S042:14 |
| `requires_two_levels` | TINYINT(1) | ? | 0 | — | C | S042:14 |
| `current_approver_id` | INT | ? | NULL | — | C | S042:14 |
| `status` | ENUM(…) | ? | 'PENDIENTE' | — | C | S042:14 |
| `approved_by_level_1` | INT | ? | NULL | — | C | S042:14 |
| `approved_at_level_1` | TIMESTAMP | SÍ | NULL | — | C | S042:14 |
| `comments_level_1` | TEXT | ? | NULL | — | C | S042:14 |
| `approved_by_level_2` | INT | ? | NULL | — | C | S042:14 |
| `approved_at_level_2` | TIMESTAMP | SÍ | NULL | — | C | S042:14 |
| `comments_level_2` | TEXT | ? | NULL | — | C | S042:14 |
| `rejected_by` | INT | ? | NULL | — | C | S042:14 |
| `rejected_at` | TIMESTAMP | SÍ | NULL | — | C | S042:14 |
| `rejection_reason` | TEXT | ? | NULL | — | C | S042:14 |
| `rejection_level` | VARCHAR(20) | ? | NULL | — | C | S042:14 |
| `notes` | TEXT | ? | NULL | — | C | S042:14 |
| `details` | JSON | ? | NULL | — | C | S042:14 |
| `created_by` | INT | ? | NULL | — | C | S042:14 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S042:14 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S042:14 |
| `id` | BIGINT UNSIGNED | NO | — | AI | C | S124:9 |
| `approver_id` | INT | SÍ | — | — | C | S124:9 |
| `total_overtime_25` | DECIMAL(10,2) | NO | 0.00 | — | C | S124:9 |
| `total_overtime_50` | DECIMAL(10,2) | NO | 0.00 | — | C | S124:9 |
| `total_hours` | DECIMAL(10,2) | NO | 0.00 | — | C | S124:9 |
| `hourly_rate` | DECIMAL(10,2) | NO | reservado | — | C | S124:9 |
| `total_amount` | DECIMAL(10,2) | NO | 0.00 | — | C | S124:9 |
| `status` | ENUM(…) | NO | 'PENDIENTE' | — | C | S124:9 |
| `approval_level` | TINYINT UNSIGNED | NO | 1 | — | C | S124:9 |
| `rejection_reason` | TEXT | SÍ | — | — | C | S124:9 |
| `comments` | TEXT | SÍ | — | — | C | S124:9 |
| `approved_at` | DATETIME | SÍ | — | — | C | S124:9 |
| `created_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S124:9 |
| `updated_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S124:9 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S042:14, S124:9 |
| UQ | idx_unique_period | `employee_id,period_start,period_end` | S042:14 |
| IX | idx_status | `status` | S042:14, S124:9 |
| IX | idx_approver | `current_approver_id` | S042:14 |
| IX | idx_employee | `employee_id` | S042:14 |
| IX | idx_period | `period_start,period_end` | S042:14, S124:9 |
| IX | idx_approval_level | `approval_level` | S042:14 |
| IX | idx_created_at | `created_at` | S042:14, S124:9 |
| IX | idx_employee_id | `employee_id` | S124:9 |
| IX | idx_approver_id | `approver_id` | S124:9 |
| IX | idx_employee_period | `employee_id,period_start,period_end` | S124:9 |

### payroll_attendance_details

Detalle imputado a planilla. Empresa · Asistencia · Instalador S009 · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S009:1351, S020:178, S070:242)
- ALTER · ?
- Evidencia PHP · P372:324, P372:392
- Dependencias FK · attendance_id → attendance.id, calculation_id → attendance_calculations.id, summary_id → payroll_attendance_summary.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:1351, S020:178, S070:242 |
| `summary_id` | INT | NO | — | — | C | S009:1351, S020:178, S070:242 |
| `attendance_id` | INT | SÍ | NULL | — | C | S009:1351 |
| `calculation_id` | INT | SÍ | NULL | — | C | S009:1351 |
| `attendance_date` | DATE | NO | — | — | C | S009:1351, S020:178, S070:242 |
| `day_of_week` | VARCHAR(20) | SÍ | NULL | — | C | S009:1351 |
| `day_type` | ENUM(…) | SÍ | reservado | — | C | S009:1351 |
| `time_in` | TIME | SÍ | NULL | — | C | S009:1351 |
| `time_out` | TIME | SÍ | NULL | — | C | S009:1351 |
| `scheduled_in` | TIME | SÍ | NULL | — | C | S009:1351 |
| `scheduled_out` | TIME | SÍ | NULL | — | C | S009:1351 |
| `hours_worked` | DECIMAL(5,2) | SÍ | 0.00 | — | C | S009:1351 |
| `overtime_hours` | DECIMAL(5,2) | SÍ | 0.00 | — | C | S009:1351 |
| `night_hours` | DECIMAL(5,2) | SÍ | 0.00 | — | C | S009:1351 |
| `tardiness_minutes` | INT | SÍ | 0 | — | C | S009:1351 |
| `early_departure_minutes` | INT | SÍ | 0 | — | C | S009:1351 |
| `lunch_time_minutes` | INT | SÍ | 0 | — | C | S009:1351 |
| `status` | ENUM(…) | SÍ | reservado | — | C | S009:1351 |
| `is_perfect_attendance` | TINYINT(1) | SÍ | 0 | — | C | S009:1351 |
| `concepts_applied` | JSON | SÍ | — | — | C | S009:1351 |
| `notes` | TEXT | SÍ | — | — | C | S009:1351 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:1351 |
| `updated_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:1351 |
| `attendance_id` | INT | ? | NULL | — | C | S020:178, S070:242 |
| `calculation_id` | INT | ? | NULL | — | C | S020:178, S070:242 |
| `day_of_week` | VARCHAR(20) | ? | NULL | — | C | S020:178, S070:242 |
| `day_type` | ENUM(…) | ? | reservado | — | C | S020:178, S070:242 |
| `time_in` | TIME | ? | NULL | — | C | S020:178, S070:242 |
| `time_out` | TIME | ? | NULL | — | C | S020:178, S070:242 |
| `scheduled_in` | TIME | ? | NULL | — | C | S020:178, S070:242 |
| `scheduled_out` | TIME | ? | NULL | — | C | S020:178, S070:242 |
| `hours_worked` | DECIMAL(5,2) | ? | 0 | — | C | S020:178, S070:242 |
| `overtime_hours` | DECIMAL(5,2) | ? | 0 | — | C | S020:178, S070:242 |
| `night_hours` | DECIMAL(5,2) | ? | 0 | — | C | S020:178, S070:242 |
| `tardiness_minutes` | INT | ? | 0 | — | C | S020:178, S070:242 |
| `early_departure_minutes` | INT | ? | 0 | — | C | S020:178, S070:242 |
| `lunch_time_minutes` | INT | ? | 0 | — | C | S020:178, S070:242 |
| `status` | ENUM(…) | ? | reservado | — | C | S020:178, S070:242 |
| `is_perfect_attendance` | TINYINT(1) | ? | 0 | — | C | S020:178, S070:242 |
| `concepts_applied` | JSON | ? | NULL | — | C | S020:178, S070:242 |
| `notes` | TEXT | ? | NULL | — | C | S020:178, S070:242 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S020:178, S070:242 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S020:178, S070:242 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:1351, S020:178, S070:242 |
| IX | idx_summary | `summary_id` | S009:1351, S020:178, S070:242 |
| IX | idx_attendance | `attendance_id` | S009:1351, S020:178, S070:242 |
| IX | idx_calculation | `calculation_id` | S009:1351, S020:178, S070:242 |
| IX | idx_date | `attendance_date` | S009:1351, S020:178, S070:242 |
| IX | idx_status | `status` | S009:1351, S020:178, S070:242 |

### payroll_attendance_summary

Resumen imputado a planilla. Empresa · Asistencia · Instalador S009 · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S009:1394, S020:81, S070:145)
- ALTER · ?
- Evidencia PHP · P372:190, P372:259, P372:272, P372:372, P372:393 y 1 más
- Dependencias FK · employee_id → employees.id, planilla_cabecera_id → planilla_cabecera.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:1394, S020:81, S070:145 |
| `planilla_cabecera_id` | INT | NO | — | — | C | S009:1394, S020:81, S070:145 |
| `employee_id` | INT | NO | — | — | C | S009:1394, S020:81, S070:145 |
| `period_start` | DATE | NO | — | — | C | S009:1394, S020:81, S070:145 |
| `period_end` | DATE | NO | — | — | C | S009:1394, S020:81, S070:145 |
| `total_hours_worked` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:1394 |
| `regular_hours` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:1394 |
| `overtime_hours_25` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:1394 |
| `overtime_hours_50` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:1394 |
| `night_hours` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:1394 |
| `holiday_hours` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:1394 |
| `sunday_hours` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:1394 |
| `total_days_worked` | INT | SÍ | 0 | — | C | S009:1394 |
| `total_absences` | INT | SÍ | 0 | — | C | S009:1394 |
| `justified_absences` | INT | SÍ | 0 | — | C | S009:1394 |
| `unjustified_absences` | INT | SÍ | 0 | — | C | S009:1394 |
| `pending_absences` | INT | SÍ | 0 | — | C | S009:1394 |
| `perfect_attendance_days` | INT | SÍ | 0 | — | C | S009:1394 |
| `total_tardiness_minutes` | INT | SÍ | 0 | — | C | S009:1394 |
| `tardiness_count` | INT | SÍ | 0 | — | C | S009:1394 |
| `early_departures_count` | INT | SÍ | 0 | — | C | S009:1394 |
| `punctuality_score` | DECIMAL(5,2) | SÍ | 100.00 | — | C | S009:1394 |
| `total_lunch_time_minutes` | INT | SÍ | 0 | — | C | S009:1394 |
| `lunch_violations` | INT | SÍ | 0 | — | C | S009:1394 |
| `total_regular_pay` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:1394 |
| `total_overtime_pay` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:1394 |
| `total_night_pay` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:1394 |
| `total_holiday_pay` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:1394 |
| `total_deductions` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:1394 |
| `total_bonuses` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:1394 |
| `net_attendance_pay` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:1394 |
| `legal_compliant` | TINYINT(1) | SÍ | 1 | — | C | S009:1394 |
| `legal_violations_count` | INT | SÍ | 0 | — | C | S009:1394 |
| `legal_warnings_count` | INT | SÍ | 0 | — | C | S009:1394 |
| `legal_risk_level` | ENUM(…) | SÍ | reservado | — | C | S009:1394 |
| `legal_compliance_notes` | TEXT | SÍ | — | — | C | S009:1394 |
| `alerts_generated` | INT | SÍ | 0 | — | C | S009:1394 |
| `critical_alerts` | INT | SÍ | 0 | — | C | S009:1394 |
| `pending_alerts` | INT | SÍ | 0 | — | C | S009:1394 |
| `processing_status` | ENUM(…) | SÍ | 'PENDING' | — | C | S009:1394 |
| `error_message` | TEXT | SÍ | — | — | C | S009:1394 |
| `metadata` | JSON | SÍ | — | — | C | S009:1394 |
| `processed_by` | INT | SÍ | NULL | — | C | S009:1394 |
| `processed_at` | TIMESTAMP | SÍ | NULL | — | C | S009:1394, S020:81, S070:145 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:1394 |
| `updated_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:1394 |
| `total_hours_worked` | DECIMAL(10,2) | ? | 0 | — | C | S020:81, S070:145 |
| `regular_hours` | DECIMAL(10,2) | ? | 0 | — | C | S020:81, S070:145 |
| `overtime_hours_25` | DECIMAL(10,2) | ? | 0 | — | C | S020:81, S070:145 |
| `overtime_hours_50` | DECIMAL(10,2) | ? | 0 | — | C | S020:81, S070:145 |
| `night_hours` | DECIMAL(10,2) | ? | 0 | — | C | S020:81, S070:145 |
| `holiday_hours` | DECIMAL(10,2) | ? | 0 | — | C | S020:81, S070:145 |
| `sunday_hours` | DECIMAL(10,2) | ? | 0 | — | C | S020:81, S070:145 |
| `total_days_worked` | INT | ? | 0 | — | C | S020:81, S070:145 |
| `total_absences` | INT | ? | 0 | — | C | S020:81, S070:145 |
| `justified_absences` | INT | ? | 0 | — | C | S020:81, S070:145 |
| `unjustified_absences` | INT | ? | 0 | — | C | S020:81, S070:145 |
| `pending_absences` | INT | ? | 0 | — | C | S020:81, S070:145 |
| `perfect_attendance_days` | INT | ? | 0 | — | C | S020:81, S070:145 |
| `total_tardiness_minutes` | INT | ? | 0 | — | C | S020:81, S070:145 |
| `tardiness_count` | INT | ? | 0 | — | C | S020:81, S070:145 |
| `early_departures_count` | INT | ? | 0 | — | C | S020:81, S070:145 |
| `punctuality_score` | DECIMAL(5,2) | ? | 100 | — | C | S020:81, S070:145 |
| `total_lunch_time_minutes` | INT | ? | 0 | — | C | S020:81, S070:145 |
| `lunch_violations` | INT | ? | 0 | — | C | S020:81, S070:145 |
| `total_regular_pay` | DECIMAL(10,2) | ? | 0 | — | C | S020:81, S070:145 |
| `total_overtime_pay` | DECIMAL(10,2) | ? | 0 | — | C | S020:81, S070:145 |
| `total_night_pay` | DECIMAL(10,2) | ? | 0 | — | C | S020:81, S070:145 |
| `total_holiday_pay` | DECIMAL(10,2) | ? | 0 | — | C | S020:81, S070:145 |
| `total_deductions` | DECIMAL(10,2) | ? | 0 | — | C | S020:81, S070:145 |
| `total_bonuses` | DECIMAL(10,2) | ? | 0 | — | C | S020:81, S070:145 |
| `net_attendance_pay` | DECIMAL(10,2) | ? | 0 | — | C | S020:81, S070:145 |
| `legal_compliant` | TINYINT(1) | ? | 1 | — | C | S020:81, S070:145 |
| `legal_violations_count` | INT | ? | 0 | — | C | S020:81, S070:145 |
| `legal_warnings_count` | INT | ? | 0 | — | C | S020:81, S070:145 |
| `legal_risk_level` | ENUM(…) | ? | reservado | — | C | S020:81, S070:145 |
| `legal_compliance_notes` | TEXT | ? | NULL | — | C | S020:81, S070:145 |
| `alerts_generated` | INT | ? | 0 | — | C | S020:81, S070:145 |
| `critical_alerts` | INT | ? | 0 | — | C | S020:81, S070:145 |
| `pending_alerts` | INT | ? | 0 | — | C | S020:81, S070:145 |
| `processing_status` | ENUM(…) | ? | 'PENDING' | — | C | S020:81, S070:145 |
| `error_message` | TEXT | ? | NULL | — | C | S020:81, S070:145 |
| `metadata` | JSON | ? | NULL | — | C | S020:81, S070:145 |
| `processed_by` | INT | ? | NULL | — | C | S020:81, S070:145 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S020:81, S070:145 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S020:81, S070:145 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:1394, S020:81, S070:145 |
| UQ | idx_unique_planilla_employee | `planilla_cabecera_id,employee_id` | S009:1394, S020:81, S070:145 |
| IX | idx_employee | `employee_id` | S009:1394, S020:81, S070:145 |
| IX | idx_period | `period_start,period_end` | S009:1394, S020:81, S070:145 |
| IX | idx_status | `processing_status` | S009:1394, S020:81, S070:145 |
| IX | idx_legal_risk | `legal_risk_level` | S009:1394, S020:81, S070:145 |
| IX | idx_processed_at | `processed_at` | S009:1394, S020:81, S070:145 |

### schedules

Horarios. Empresa · Asistencia · Instalador S009 · Criticidad alta.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S005:83, S006:83, S133:151, S186:151) · CREATE · InnoDB/latin1/latin1_swedish_ci (S007:503, S008:505, S009:1733, S134:587, S190:587)
- ALTER · S026:10, S034:12, S127:24, S127:43
- Evidencia PHP · P222:32, P222:316, P229:1041, P229:1798, P229:1901 y 24 más
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S005:83, S006:83, S009:1733, S133:151, S186:151 |
| `name` | VARCHAR(100) | NO | — | — | C | S005:83, S006:83, S133:151, S186:151 |
| `time_in` | TIME | NO | — | — | C | S005:83, S006:83, S007:503, S008:505, S009:1733, S133:151, S134:587, S186:151, S190:587 |
| `time_out` | TIME | NO | — | — | C | S005:83, S006:83, S007:503, S008:505, S009:1733, S133:151, S134:587, S186:151, S190:587 |
| `break_time` | INT | ? | reservado | — | C | S005:83, S006:83, S133:151, S186:151 |
| `active` | TINYINT(1) | ? | '1' | — | C | S005:83, S006:83, S133:151, S186:151 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S005:83, S006:83, S133:151, S186:151 |
| `id` | INT(11) | NO | — | AI | C | S007:503, S008:505, S134:587, S190:587 |
| `schedule` | VARCHAR(10) | NO | — | — | C | S007:503, S008:505 |
| `codigo` | VARCHAR(20) | NO | — | — | C | S009:1733, S134:587, S190:587 |
| `nombre` | VARCHAR(100) | NO | — | — | C | S009:1733, S134:587, S190:587 |
| `descripcion` | VARCHAR(500) | SÍ | NULL | — | C | S009:1733 |
| `salida_almuerzo` | TIME | SÍ | NULL | — | C | S009:1733 |
| `entrada_almuerzo` | TIME | SÍ | NULL | — | C | S009:1733 |
| `time_in_tolerance_before` | SMALLINT UNSIGNED | NO | 0 | — | C | S009:1733 |
| `time_in_tolerance_after` | SMALLINT UNSIGNED | NO | 0 | — | C | S009:1733 |
| `time_out_tolerance_before` | SMALLINT UNSIGNED | NO | 0 | — | C | S009:1733 |
| `time_out_tolerance_after` | SMALLINT UNSIGNED | NO | 0 | — | C | S009:1733 |
| `lunch_out_tolerance_before` | SMALLINT UNSIGNED | NO | 0 | — | C | S009:1733 |
| `lunch_out_tolerance_after` | SMALLINT UNSIGNED | NO | 0 | — | C | S009:1733 |
| `lunch_in_tolerance_before` | SMALLINT UNSIGNED | NO | 0 | — | C | S009:1733 |
| `lunch_in_tolerance_after` | SMALLINT UNSIGNED | NO | 0 | — | C | S009:1733 |
| `activo` | TINYINT(1) | NO | 1 | — | C | S009:1733, S134:587, S190:587 |
| `created_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:1733 |
| `updated_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:1733 |
| `salida_almuerzo` | TIME | SÍ | — | — | A | S026:10 |
| `entrada_almuerzo` | TIME | SÍ | — | — | A | S026:10 |
| `time_in_tolerance_before` | SMALLINT UNSIGNED | NO | 0 | — | A | S034:12 |
| `time_in_tolerance_after` | SMALLINT UNSIGNED | NO | 0 | — | A | S034:12 |
| `time_out_tolerance_before` | SMALLINT UNSIGNED | NO | 0 | — | A | S034:12 |
| `time_out_tolerance_after` | SMALLINT UNSIGNED | NO | 0 | — | A | S034:12 |
| `lunch_out_tolerance_before` | SMALLINT UNSIGNED | NO | 0 | — | A | S034:12 |
| `lunch_out_tolerance_after` | SMALLINT UNSIGNED | NO | 0 | — | A | S034:12 |
| `lunch_in_tolerance_before` | SMALLINT UNSIGNED | NO | 0 | — | A | S034:12 |
| `lunch_in_tolerance_after` | SMALLINT UNSIGNED | NO | 0 | — | A | S034:12 |
| `lunch_flexible` | TINYINT(1) | NO | 0 | — | A | S127:24 |
| `lunch_flexible_minutes` | SMALLINT UNSIGNED | NO | 0 | — | A | S127:43 |
| `descripcion` | VARCHAR(500) | ? | NULL | — | C | S134:587, S190:587 |
| `created_at` | TIMESTAMP | NO | current_timestamp() | — | C | S134:587, S190:587 |
| `updated_at` | TIMESTAMP | NO | current_timestamp() | — | C | S134:587, S190:587 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S005:83, S006:83, S007:503, S008:505, S009:1733, S133:151, S134:587, S186:151, S190:587 |
| IX | idx_active | `active` | S005:83, S006:83, S133:151, S186:151 |
| UQ | unique_codigo | `codigo` | S009:1733, S134:587, S190:587 |
| IX | idx_lunch_schedule | `salida_almuerzo,entrada_almuerzo` | S009:1733, S026:19 |
| IX | idx_schedules_active_tolerances | `activo,time_in_tolerance_after,time_out_tolerance_after` | S009:1733, S034:70 |

## Conceptos

### concept_changes

Historial de cambios. Empresa · Conceptos · Referencia sin DDL · Criticidad crítica.

- Motor, charset e intercalación por definición · ?
- ALTER · ?
- Evidencia PHP · P320:775, P320:805
- Dependencias FK · ?
- Referencia · P320:775, P320:805. Columnas, tipos, restricciones, predeterminados y existencia física pendientes.

### concept_types

Tipos de concepto. Empresa · Conceptos · Referencia sin DDL · Criticidad crítica.

- Motor, charset e intercalación por definición · ?
- ALTER · ?
- Evidencia PHP · P544:161
- Dependencias FK · ?
- Referencia · P544:161. Columnas, tipos, restricciones, predeterminados y existencia física pendientes.

### concepto

Fórmulas y valores. Empresa · Conceptos · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S005:216, S006:261, S132:17, S133:237, S184:17, S186:237) · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S007:108, S008:110, S009:739, S134:124, S190:124)
- ALTER · S062:60, S102:6, S102:11, S168:60
- Evidencia PHP · P218:216, P218:368, P218:561, P218:596, P218:719 y 119 más
- Dependencias FK · creditor_id → creditors.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S005:216, S006:261, S009:739, S133:237, S186:237 |
| `concepto` | VARCHAR(50) | ? | NULL | — | C | S005:216, S006:261, S133:237, S186:237 |
| `descripcion` | VARCHAR(200) | NO | — | — | C | S005:216, S006:261, S133:237, S186:237 |
| `cuenta_contable` | VARCHAR(50) | ? | NULL | — | C | S005:216, S006:261, S133:237, S186:237 |
| `tipo_concepto` | VARCHAR(50) | ? | NULL | — | C | S005:216, S006:261, S133:237, S186:237 |
| `unidad` | VARCHAR(20) | ? | NULL | — | C | S005:216, S006:261, S133:237, S186:237 |
| `formula` | TEXT | ? | — | — | C | S005:216, S006:261, S133:237, S186:237 |
| `valor_fijo` | DECIMAL(10,2) | ? | '0.00' | — | C | S005:216, S006:261, S133:237, S186:237 |
| `imprime_detalles` | TINYINT(1) | ? | '0' | — | C | S005:216, S006:261, S133:237, S186:237 |
| `prorratea` | TINYINT(1) | ? | '0' | — | C | S005:216, S006:261, S133:237, S186:237 |
| `modifica_valor` | TINYINT(1) | ? | '0' | — | C | S005:216, S006:261, S133:237, S186:237 |
| `valor_referencia` | TINYINT(1) | ? | '0' | — | C | S005:216, S006:261, S133:237, S186:237 |
| `monto_calculo` | TINYINT(1) | ? | '0' | — | C | S005:216, S006:261, S133:237, S186:237 |
| `monto_cero` | TINYINT(1) | ? | '0' | — | C | S005:216, S006:261, S133:237, S186:237 |
| `incluir_reporte` | TINYINT(1) | ? | reservado | — | C | S005:216, S006:261, S007:108, S008:110, S133:237, S134:124, S186:237, S190:124 |
| `categoria_reporte` | VARCHAR(100) | ? | NULL | — | C | S005:216, S006:261, S133:237, S186:237 |
| `orden_reporte` | INT | ? | reservado | — | C | S005:216, S006:261, S133:237, S186:237 |
| `active` | TINYINT(1) | ? | '1' | — | C | S005:216, S006:261, S133:237, S186:237 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S005:216, S006:261, S133:237, S186:237 |
| `id` | INT(11) | NO | — | AI | C | S007:108, S008:110, S132:17, S134:124, S184:17, S190:124 |
| `concepto` | VARCHAR(10) | NO | — | — | C | S007:108, S008:110 |
| `descripcion` | VARCHAR(100) | NO | — | — | C | S007:108, S008:110 |
| `cuenta_contable` | VARCHAR(20) | ? | NULL | — | C | S007:108, S008:110 |
| `tipo_concepto` | ENUM(…) | NO | reservado | — | C | S007:108, S008:110 |
| `unidad` | ENUM(…) | NO | reservado | — | C | S007:108, S008:110 |
| `formula` | TEXT | ? | NULL | — | C | S007:108, S008:110, S132:17, S134:124, S184:17, S190:124 |
| `valor_fijo` | DECIMAL(10,2) | ? | 0.00 | — | C | S007:108, S008:110 |
| `imprime_detalles` | INT(11) | ? | NULL | — | C | S007:108, S008:110, S134:124, S190:124 |
| `prorratea` | INT(11) | ? | NULL | — | C | S007:108, S008:110, S134:124, S190:124 |
| `modifica_valor` | INT(11) | ? | NULL | — | C | S007:108, S008:110, S134:124, S190:124 |
| `valor_referencia` | INT(11) | ? | NULL | — | C | S007:108, S008:110, S134:124, S190:124 |
| `monto_calculo` | INT(11) | ? | NULL | — | C | S007:108, S008:110, S134:124, S190:124 |
| `monto_cero` | INT(11) | ? | NULL | — | C | S007:108, S008:110, S134:124, S190:124 |
| `categoria_reporte` | ENUM(…) | ? | reservado | — | C | S007:108, S008:110, S134:124, S190:124 |
| `orden_reporte` | INT(11) | ? | reservado | — | C | S007:108, S008:110, S134:124, S190:124 |
| `concepto` | VARCHAR(255) | SÍ | NULL | — | C | S009:739 |
| `descripcion` | VARCHAR(255) | SÍ | NULL | — | C | S009:739 |
| `cuenta_contable` | VARCHAR(255) | SÍ | NULL | — | C | S009:739 |
| `tipo_concepto` | VARCHAR(255) | SÍ | NULL | — | C | S009:739 |
| `unidad` | VARCHAR(255) | SÍ | NULL | — | C | S009:739 |
| `tipos_planilla` | VARCHAR(255) | SÍ | NULL | — | C | S009:739 |
| `frecuencias` | VARCHAR(255) | SÍ | NULL | — | C | S009:739 |
| `situaciones` | VARCHAR(255) | SÍ | NULL | — | C | S009:739 |
| `formula` | TEXT | SÍ | — | — | C | S009:739 |
| `valor_fijo` | DECIMAL(10,2) | SÍ | NULL | — | C | S009:739 |
| `imprime_detalles` | INT | SÍ | NULL | — | C | S009:739 |
| `prorratea` | INT | SÍ | NULL | — | C | S009:739 |
| `modifica_valor` | INT | SÍ | NULL | — | C | S009:739 |
| `valor_referencia` | INT | SÍ | NULL | — | C | S009:739 |
| `monto_calculo` | INT | SÍ | NULL | — | C | S009:739 |
| `monto_cero` | INT | SÍ | NULL | — | C | S009:739 |
| `incluir_reporte` | TINYINT(1) | SÍ | reservado | — | C | S009:739 |
| `categoria_reporte` | ENUM(…) | SÍ | reservado | — | C | S009:739 |
| `orden_reporte` | INT | SÍ | reservado | — | C | S009:739 |
| `categoria_reporte` | ENUM(…) | ? | reservado | — | A | S062:60, S168:60 |
| `creditor_id` | INT | SÍ | — | — | A | S102:6 |
| `descripcion` | VARCHAR(255) | NO | — | — | C | S132:17, S184:17 |
| `tipo` | ENUM(…) | NO | reservado | — | C | S132:17, S184:17 |
| `monto_cero` | TINYINT(1) | ? | 0 | — | C | S132:17, S184:17 |
| `activo` | TINYINT(1) | ? | 1 | — | C | S132:17, S184:17 |
| `created_on` | TIMESTAMP | NO | current_timestamp() | — | C | S132:17, S184:17 |
| `concepto` | VARCHAR(255) | ? | NULL | — | C | S134:124, S190:124 |
| `descripcion` | VARCHAR(255) | ? | NULL | — | C | S134:124, S190:124 |
| `cuenta_contable` | VARCHAR(255) | ? | NULL | — | C | S134:124, S190:124 |
| `tipo_concepto` | VARCHAR(255) | ? | NULL | — | C | S134:124, S190:124 |
| `unidad` | VARCHAR(255) | ? | NULL | — | C | S134:124, S190:124 |
| `tipos_planilla` | VARCHAR(255) | ? | NULL | — | C | S134:124, S190:124 |
| `frecuencias` | VARCHAR(255) | ? | NULL | — | C | S134:124, S190:124 |
| `situaciones` | VARCHAR(255) | ? | NULL | — | C | S134:124, S190:124 |
| `valor_fijo` | DECIMAL(10,2) | ? | NULL | — | C | S134:124, S190:124 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S005:216, S006:261, S007:108, S008:110, S009:739, S132:17, S133:237, S134:124, S184:17, S186:237, S190:124 |
| IX | idx_active | `active` | S005:216, S006:261, S133:237, S186:237 |
| IX | idx_tipo_concepto | `tipo_concepto` | S005:216, S006:261, S133:237, S186:237 |
| IX | idx_categoria_reporte | `categoria_reporte` | S005:216, S006:261, S133:237, S186:237 |
| IX | idx_concepto_active_tipo | `active,tipo_concepto` | S005:513, S006:513, S133:491, S186:491 |
| IX | idx_creditor_id | `creditor_id` | S102:6 |
| IX | idx_concepto_tipo | `tipo` | S132:300, S184:300 |
| IX | idx_concepto_activo | `activo` | S132:301, S184:301 |

### concepto_frecuencias

Frecuencias elegibles. Empresa · Conceptos · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S005:260, S006:305, S133:281, S186:281) · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S007:133, S008:135, S009:804, S134:156, S144:122, S190:156, S199:122)
- ALTER · S012:33, S012:35
- Evidencia PHP · P237:499, P251:332, P251:344, P251:489, P251:501 y 7 más
- Dependencias FK · concepto_id → concepto.id, frecuencia_id → frecuencias.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S005:260, S006:305, S009:804, S133:281, S186:281 |
| `concepto_id` | INT | NO | — | — | C | S005:260, S006:305, S009:804, S133:281, S186:281 |
| `frecuencia_id` | INT | NO | — | — | C | S005:260, S006:305, S009:804, S133:281, S186:281 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S005:260, S006:305, S133:281, S186:281 |
| `id` | INT(11) | NO | — | AI | C | S007:133, S008:135, S134:156, S144:122, S190:156, S199:122 |
| `concepto_id` | INT(11) | NO | — | — | C | S007:133, S008:135, S134:156, S144:122, S190:156, S199:122 |
| `frecuencia_id` | INT(11) | NO | — | — | C | S007:133, S008:135, S134:156, S144:122, S190:156, S199:122 |
| `created_at` | TIMESTAMP | NO | current_timestamp() | — | C | S007:133, S008:135, S134:156, S144:122, S190:156, S199:122 |
| `created_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:804 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S005:260, S006:305, S007:133, S008:135, S009:804, S133:281, S134:156, S144:122, S186:281, S190:156, S199:122 |
| UQ | unique_concepto_frecuencia | `concepto_id,frecuencia_id` | S005:260, S006:305, S007:133, S008:135, S009:804, S133:281, S134:156, S144:122, S186:281, S190:156, S199:122 |
| IX | fk_cf_frecuencia | `frecuencia_id` | S005:260, S006:305, S133:281, S186:281 |
| IX | frecuencia_id | `frecuencia_id` | S007:133, S008:135, S009:804, S134:156, S144:122, S190:156, S199:122 |

### concepto_situaciones

Situaciones elegibles. Empresa · Conceptos · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S005:273, S006:318, S133:294, S186:294) · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S007:149, S008:151, S009:821, S134:176, S144:103, S190:176, S199:103)
- ALTER · S012:43, S012:45
- Evidencia PHP · P237:508, P240:1117, P253:651, P259:1479, P320:159 y 5 más
- Dependencias FK · concepto_id → concepto.id, situacion_id → situaciones.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S005:273, S006:318, S009:821, S133:294, S186:294 |
| `concepto_id` | INT | NO | — | — | C | S005:273, S006:318, S009:821, S133:294, S186:294 |
| `situacion_id` | INT | NO | — | — | C | S005:273, S006:318, S009:821, S133:294, S186:294 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S005:273, S006:318, S133:294, S186:294 |
| `id` | INT(11) | NO | — | AI | C | S007:149, S008:151, S134:176, S144:103, S190:176, S199:103 |
| `concepto_id` | INT(11) | NO | — | — | C | S007:149, S008:151, S134:176, S144:103, S190:176, S199:103 |
| `situacion_id` | INT(11) | NO | — | — | C | S007:149, S008:151, S134:176, S144:103, S190:176, S199:103 |
| `created_at` | TIMESTAMP | NO | current_timestamp() | — | C | S007:149, S008:151, S134:176, S144:103, S190:176, S199:103 |
| `created_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:821 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S005:273, S006:318, S007:149, S008:151, S009:821, S133:294, S134:176, S144:103, S186:294, S190:176, S199:103 |
| UQ | unique_concepto_situacion | `concepto_id,situacion_id` | S005:273, S006:318, S007:149, S008:151, S009:821, S133:294, S134:176, S144:103, S186:294, S190:176, S199:103 |
| IX | fk_cs_situacion | `situacion_id` | S005:273, S006:318, S133:294, S186:294 |
| IX | situacion_id | `situacion_id` | S007:149, S008:151, S009:821, S134:176, S144:103, S190:176, S199:103 |

### concepto_tipos_planilla

Tipos elegibles. Empresa · Conceptos · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S005:247, S006:292, S133:268, S186:268) · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S007:165, S008:167, S009:838, S134:196, S144:84, S190:196, S199:84)
- ALTER · S012:53, S012:55
- Evidencia PHP · P218:191, P218:343, P218:1023, P218:1301, P218:1394 y 14 más
- Dependencias FK · concepto_id → concepto.id, tipo_planilla_id → tipos_planilla.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S005:247, S006:292, S009:838, S133:268, S186:268 |
| `concepto_id` | INT | NO | — | — | C | S005:247, S006:292, S009:838, S133:268, S186:268 |
| `tipo_planilla_id` | INT | NO | — | — | C | S005:247, S006:292, S009:838, S133:268, S186:268 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S005:247, S006:292, S133:268, S186:268 |
| `id` | INT(11) | NO | — | AI | C | S007:165, S008:167, S134:196, S144:84, S190:196, S199:84 |
| `concepto_id` | INT(11) | NO | — | — | C | S007:165, S008:167, S134:196, S144:84, S190:196, S199:84 |
| `tipo_planilla_id` | INT(11) | NO | — | — | C | S007:165, S008:167, S134:196, S144:84, S190:196, S199:84 |
| `created_at` | TIMESTAMP | NO | current_timestamp() | — | C | S007:165, S008:167, S134:196, S144:84, S190:196, S199:84 |
| `created_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:838 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S005:247, S006:292, S007:165, S008:167, S009:838, S133:268, S134:196, S144:84, S186:268, S190:196, S199:84 |
| UQ | unique_concepto_tipo | `concepto_id,tipo_planilla_id` | S005:247, S006:292, S007:165, S008:167, S009:838, S133:268, S134:196, S144:84, S186:268, S190:196, S199:84 |
| IX | fk_ctp_tipo_planilla | `tipo_planilla_id` | S005:247, S006:292, S133:268, S186:268 |
| IX | tipo_planilla_id | `tipo_planilla_id` | S007:165, S008:167, S009:838, S134:196, S144:84, S190:196, S199:84 |

### conceptos

Catálogo alternativo. Empresa · Conceptos · Referencia sin DDL · Criticidad crítica.

- Motor, charset e intercalación por definición · ?
- ALTER · ?
- Evidencia PHP · P322:41, P322:63
- Dependencias FK · ?
- Referencia · P322:41, P322:63, S143:8, S198:8. Columnas, tipos, restricciones, predeterminados y existencia física pendientes.

### concepts

Catálogo alternativo. Empresa · Conceptos · Referencia sin DDL · Criticidad crítica.

- Motor, charset e intercalación por definición · ?
- ALTER · ?
- Evidencia PHP · P348:84, P348:108, P348:132, P544:170
- Dependencias FK · ?
- Referencia · P348:84, P348:108, P348:132, S207:48. Columnas, tipos, restricciones, predeterminados y existencia física pendientes.

### employee_manual_concepts

Conceptos individuales y vigencia. Empresa · Conceptos · Migración tenant · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S113:10)
- ALTER · S114:9
- Evidencia PHP · P330:21
- Dependencias FK · employee_id → employees.id, concepto_id → concepto.id, tipo_planilla_id → tipos_planilla.id, frecuencia_id → frecuencias.id, planilla_id → planilla_cabecera.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT UNSIGNED | NO | — | AI | C | S113:10 |
| `employee_id` | INT | NO | — | — | C | S113:10 |
| `concepto_id` | INT | NO | — | — | C | S113:10 |
| `tipo_planilla_id` | INT | SÍ | — | — | C | S113:10 |
| `frecuencia_id` | INT | SÍ | — | — | C | S113:10 |
| `unidad` | DECIMAL(10,2) | ? | 1.00 | — | C | S113:10 |
| `monto_fijo` | DECIMAL(10,2) | SÍ | — | — | C | S113:10 |
| `observaciones` | TEXT | ? | — | — | C | S113:10 |
| `fecha_inicio` | DATE | NO | — | — | C | S113:10 |
| `fecha_fin` | DATE | SÍ | — | — | C | S113:10 |
| `aplica_una_vez` | TINYINT(1) | ? | 0 | — | C | S113:10 |
| `estado` | ENUM(…) | ? | 'ACTIVO' | — | C | S113:10 |
| `planilla_id` | INT | SÍ | — | — | C | S113:10 |
| `fecha_aplicacion` | DATETIME | SÍ | — | — | C | S113:10 |
| `created_by` | INT UNSIGNED | SÍ | — | — | C | S113:10 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S113:10 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S113:10 |
| `hora` | DECIMAL(10,2) | SÍ | — | — | A | S114:9 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S113:10 |
| IX | idx_employee | `employee_id` | S113:10 |
| IX | idx_concepto | `concepto_id` | S113:10 |
| IX | idx_estado | `estado` | S113:10 |
| IX | idx_fecha_inicio | `fecha_inicio` | S113:10 |
| IX | idx_fecha_fin | `fecha_fin` | S113:10 |
| IX | idx_tipo_planilla | `tipo_planilla_id` | S113:10 |
| IX | idx_frecuencia | `frecuencia_id` | S113:10 |

### employment_situations

Situaciones de instalación. Empresa · Conceptos · Referencia sin DDL · Criticidad crítica.

- Motor, charset e intercalación por definición · ?
- ALTER · ?
- Evidencia PHP · P544:180
- Dependencias FK · ?
- Referencia · P544:180. Columnas, tipos, restricciones, predeterminados y existencia física pendientes.

### frecuencias

Periodicidad. Empresa · Conceptos · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S005:191, S006:190, S133:210, S186:210) · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S007:275, S008:277, S009:1109, S134:327, S190:327)
- ALTER · ?
- Evidencia PHP · P218:1447, P224:88, P226:973, P250:62, P251:40 y 12 más
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S005:191, S006:190, S009:1109, S133:210, S186:210 |
| `descripcion` | VARCHAR(100) | NO | — | — | C | S005:191, S006:190, S007:275, S008:277, S133:210, S186:210 |
| `codigo` | VARCHAR(20) | ? | NULL | — | C | S005:191, S006:190, S007:275, S008:277, S133:210, S186:210 |
| `dias` | INT | ? | reservado | — | C | S005:191, S006:190, S133:210, S186:210 |
| `active` | TINYINT(1) | ? | '1' | — | C | S005:191, S006:190, S133:210, S186:210 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S005:191, S006:190, S133:210, S186:210 |
| `id` | INT(11) | NO | — | AI | C | S007:275, S008:277, S134:327, S190:327 |
| `dias` | INT(11) | ? | 30 | — | C | S007:275, S008:277 |
| `active` | TINYINT(1) | ? | 1 | — | C | S007:275, S008:277 |
| `created_at` | TIMESTAMP | NO | current_timestamp() | — | C | S007:275, S008:277, S134:327, S190:327 |
| `codigo` | VARCHAR(20) | NO | — | — | C | S009:1109, S134:327, S190:327 |
| `nombre` | VARCHAR(100) | NO | — | — | C | S009:1109, S134:327, S190:327 |
| `descripcion` | TEXT | SÍ | — | — | C | S009:1109 |
| `activo` | TINYINT(1) | SÍ | 1 | — | C | S009:1109 |
| `created_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:1109 |
| `updated_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:1109 |
| `descripcion` | TEXT | ? | NULL | — | C | S134:327, S190:327 |
| `activo` | TINYINT(1) | ? | 1 | — | C | S134:327, S190:327 |
| `updated_at` | TIMESTAMP | NO | current_timestamp() | — | C | S134:327, S190:327 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S005:191, S006:190, S007:275, S008:277, S009:1109, S133:210, S134:327, S186:210, S190:327 |
| IX | idx_active | `active` | S005:191, S006:190, S133:210, S186:210 |
| UQ | codigo | `codigo` | S009:1109, S134:327, S190:327 |

### monedas

Monedas de configuración. Empresa · Conceptos · Referencia sin DDL · Criticidad crítica.

- Motor, charset e intercalación por definición · ?
- ALTER · ?
- Evidencia PHP · ?
- Dependencias FK · ?
- Referencia · P216:72–106. Columnas, tipos, restricciones, predeterminados y existencia física pendientes.

### payment_frequencies

Periodicidad de instalación. Empresa · Conceptos · Referencia sin DDL · Criticidad crítica.

- Motor, charset e intercalación por definición · ?
- ALTER · ?
- Evidencia PHP · P544:190
- Dependencias FK · ?
- Referencia · P544:190. Columnas, tipos, restricciones, predeterminados y existencia física pendientes.

### situaciones

Situaciones laborales. Empresa · Conceptos · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S005:203, S006:202, S133:224, S186:224) · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S007:515, S008:517, S009:1769, S134:609, S190:609)
- ALTER · ?
- Evidencia PHP · P251:91, P251:140, P259:2059, P270:118, P270:198 y 17 más
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S005:203, S006:202, S009:1769, S133:224, S186:224 |
| `descripcion` | VARCHAR(100) | NO | — | — | C | S005:203, S006:202, S007:515, S008:517, S133:224, S186:224 |
| `codigo` | VARCHAR(20) | ? | NULL | — | C | S005:203, S006:202, S007:515, S008:517, S133:224, S186:224 |
| `active` | TINYINT(1) | ? | '1' | — | C | S005:203, S006:202, S133:224, S186:224 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S005:203, S006:202, S133:224, S186:224 |
| `id` | INT(11) | NO | — | AI | C | S007:515, S008:517, S134:609, S190:609 |
| `active` | TINYINT(1) | ? | 1 | — | C | S007:515, S008:517 |
| `created_at` | TIMESTAMP | NO | current_timestamp() | — | C | S007:515, S008:517, S134:609, S190:609 |
| `codigo` | VARCHAR(20) | NO | — | — | C | S009:1769, S134:609, S190:609 |
| `nombre` | VARCHAR(100) | NO | — | — | C | S009:1769, S134:609, S190:609 |
| `descripcion` | TEXT | SÍ | — | — | C | S009:1769 |
| `activo` | TINYINT(1) | SÍ | 1 | — | C | S009:1769 |
| `created_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:1769 |
| `updated_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:1769 |
| `descripcion` | TEXT | ? | NULL | — | C | S134:609, S190:609 |
| `activo` | TINYINT(1) | ? | 1 | — | C | S134:609, S190:609 |
| `updated_at` | TIMESTAMP | NO | current_timestamp() | — | C | S134:609, S190:609 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S005:203, S006:202, S007:515, S008:517, S009:1769, S133:224, S134:609, S186:224, S190:609 |
| IX | idx_active | `active` | S005:203, S006:202, S133:224, S186:224 |
| UQ | codigo | `codigo` | S009:1769, S134:609, S190:609 |

### tipos_planilla

Modalidades de nómina. Empresa · Conceptos · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S005:180, S006:179, S133:197, S186:197) · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S007:528, S008:530, S009:1855, S134:629, S190:629)
- ALTER · ?
- Evidencia PHP · P218:219, P218:220, P218:371, P218:372, P218:1160 y 47 más
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S005:180, S006:179, S009:1855, S133:197, S186:197 |
| `descripcion` | VARCHAR(100) | NO | — | — | C | S005:180, S006:179, S007:528, S008:530, S133:197, S186:197 |
| `codigo` | VARCHAR(20) | ? | NULL | — | C | S005:180, S006:179, S007:528, S008:530, S133:197, S186:197 |
| `active` | TINYINT(1) | ? | '1' | — | C | S005:180, S006:179, S133:197, S186:197 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S005:180, S006:179, S133:197, S186:197 |
| `id` | INT(11) | NO | — | AI | C | S007:528, S008:530, S134:629, S190:629 |
| `active` | TINYINT(1) | ? | 1 | — | C | S007:528, S008:530 |
| `created_at` | TIMESTAMP | NO | current_timestamp() | — | C | S007:528, S008:530, S134:629, S190:629 |
| `codigo` | VARCHAR(20) | NO | — | — | C | S009:1855, S134:629, S190:629 |
| `nombre` | VARCHAR(100) | NO | — | — | C | S009:1855, S134:629, S190:629 |
| `descripcion` | TEXT | SÍ | — | — | C | S009:1855 |
| `activo` | TINYINT(1) | SÍ | 1 | — | C | S009:1855 |
| `created_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:1855 |
| `updated_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:1855 |
| `descripcion` | TEXT | ? | NULL | — | C | S134:629, S190:629 |
| `activo` | TINYINT(1) | ? | 1 | — | C | S134:629, S190:629 |
| `updated_at` | TIMESTAMP | NO | current_timestamp() | — | C | S134:629, S190:629 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S005:180, S006:179, S007:528, S008:530, S009:1855, S133:197, S134:629, S186:197, S190:629 |
| IX | idx_active | `active` | S005:180, S006:179, S133:197, S186:197 |
| UQ | codigo | `codigo` | S009:1855, S134:629, S190:629 |

## Descuentos

### cashadvance

Anticipos. Empresa · Descuentos · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/latin1/latin1_swedish_ci (S007:78, S008:80, S009:688, S134:85, S190:85)
- ALTER · ?
- Evidencia PHP · P385:453
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT(11) | NO | — | AI | C | S007:78, S008:80, S134:85, S190:85 |
| `date_advance` | DATE | NO | — | — | C | S007:78, S008:80, S009:688, S134:85, S190:85 |
| `employee_id` | VARCHAR(15) | NO | — | — | C | S007:78, S008:80, S009:688, S134:85, S190:85 |
| `amount` | DOUBLE | NO | — | — | C | S007:78, S008:80, S009:688, S134:85, S190:85 |
| `id` | INT | NO | — | AI | C | S009:688 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S007:78, S008:80, S009:688, S134:85, S190:85 |

### creditors

Acreedores. Empresa · Descuentos · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S005:335, S006:335, S132:32, S133:309, S184:32, S186:309) · CREATE · InnoDB/latin1/latin1_swedish_ci (S007:181, S008:183, S009:875, S134:216, S190:216)
- ALTER · ?
- Evidencia PHP · P259:3451, P262:1271, P262:1300, P321:16, P323:58 y 6 más
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S005:335, S006:335, S009:875, S133:309, S186:309 |
| `description` | VARCHAR(200) | NO | — | — | C | S005:335, S006:335, S133:309, S186:309 |
| `amount` | DECIMAL(10,2) | ? | '0.00' | — | C | S005:335, S006:335, S133:309, S186:309 |
| `creditor_id` | VARCHAR(50) | ? | NULL | — | C | S005:335, S006:335, S133:309, S186:309 |
| `employee_id` | VARCHAR(20) | ? | NULL | — | C | S005:335, S006:335, S133:309, S186:309 |
| `tipo` | VARCHAR(50) | ? | NULL | — | C | S005:335, S006:335, S133:309, S186:309 |
| `observaciones` | TEXT | ? | — | — | C | S005:335, S006:335, S133:309, S186:309 |
| `activo` | TINYINT(1) | ? | '1' | — | C | S005:335, S006:335, S133:309, S186:309 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S005:335, S006:335, S133:309, S186:309 |
| `id` | INT(11) | NO | — | AI | C | S007:181, S008:183, S132:32, S134:216, S184:32, S190:216 |
| `description` | VARCHAR(100) | NO | — | — | C | S007:181, S008:183, S009:875, S134:216, S190:216 |
| `amount` | DOUBLE | NO | — | — | C | S007:181, S008:183, S009:875, S134:216, S190:216 |
| `creditor_id` | VARCHAR(11) | NO | — | — | C | S007:181, S008:183, S009:875, S134:216, S190:216 |
| `tipo` | VARCHAR(20) | ? | reservado | — | C | S007:181, S008:183, S134:216, S190:216 |
| `activo` | TINYINT(1) | ? | 1 | — | C | S007:181, S008:183, S132:32, S134:216, S184:32, S190:216 |
| `observaciones` | TEXT | ? | NULL | — | C | S007:181, S008:183, S134:216, S190:216 |
| `created_at` | TIMESTAMP | NO | current_timestamp() | — | C | S007:181, S008:183, S134:216, S190:216 |
| `updated_at` | TIMESTAMP | NO | current_timestamp() | — | C | S007:181, S008:183, S134:216, S190:216 |
| `employee_id` | VARCHAR(11) | NO | — | — | C | S007:181, S008:183, S009:875, S134:216, S190:216 |
| `tipo` | VARCHAR(20) | SÍ | reservado | — | C | S009:875 |
| `activo` | TINYINT(1) | SÍ | 1 | — | C | S009:875 |
| `observaciones` | TEXT | SÍ | — | — | C | S009:875 |
| `created_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:875 |
| `updated_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:875 |
| `name` | VARCHAR(255) | NO | — | — | C | S132:32, S184:32 |
| `contact_info` | TEXT | ? | NULL | — | C | S132:32, S184:32 |
| `tipo` | ENUM(…) | ? | reservado | — | C | S132:32, S184:32 |
| `created_on` | TIMESTAMP | NO | current_timestamp() | — | C | S132:32, S184:32 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S005:335, S006:335, S007:181, S008:183, S009:875, S132:32, S133:309, S134:216, S184:32, S186:309, S190:216 |
| IX | idx_activo | `activo` | S005:335, S006:335, S133:309, S186:309 |
| IX | idx_employee_id | `employee_id` | S005:335, S006:335, S133:309, S186:309 |
| IX | idx_creditor_id | `creditor_id` | S005:335, S006:335, S133:309, S186:309 |
| IX | idx_creditors_tipo | `tipo` | S132:302, S184:302 |

### creditors_table

Variante de acreedores. Empresa · Descuentos · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S007:199, S008:201, S009:900, S134:238, S190:238)
- ALTER · ?
- Evidencia PHP · ?
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT(11) | NO | — | AI | C | S007:199, S008:201, S134:238, S190:238 |
| `creditor_id` | VARCHAR(12) | NO | — | — | C | S007:199, S008:201, S009:900, S134:238, S190:238 |
| `description` | TEXT | ? | NULL | — | C | S007:199, S008:201, S134:238, S190:238 |
| `id` | INT | NO | — | AI | C | S009:900 |
| `description` | TEXT | SÍ | — | — | C | S009:900 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S007:199, S008:201, S009:900, S134:238, S190:238 |
| UQ | creditor_id | `creditor_id` | S007:199, S008:201, S009:900, S134:238, S190:238 |

### deductions

Descuentos asignados. Empresa · Descuentos · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S005:352, S006:352, S132:46, S133:328, S184:46, S186:328) · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S007:211, S008:213, S009:916, S134:254, S190:254)
- ALTER · ?
- Evidencia PHP · P239:600, P262:1272, P262:1301, P302:336, P321:78 y 10 más
- Dependencias FK · creditor_id → creditors.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S005:352, S006:352, S009:916, S133:328, S186:328 |
| `employee_id` | VARCHAR(20) | NO | — | — | C | S005:352, S006:352, S133:328, S186:328 |
| `creditor_id` | INT | NO | — | — | C | S005:352, S006:352, S009:916, S133:328, S186:328 |
| `amount` | DECIMAL(10,2) | NO | '0.00' | — | C | S005:352, S006:352, S133:328, S186:328 |
| `description` | VARCHAR(200) | ? | NULL | — | C | S005:352, S006:352, S133:328, S186:328 |
| `start_date` | DATE | ? | NULL | — | C | S005:352, S006:352, S133:328, S186:328 |
| `end_date` | DATE | ? | NULL | — | C | S005:352, S006:352, S133:328, S186:328 |
| `active` | TINYINT(1) | ? | '1' | — | C | S005:352, S006:352, S133:328, S186:328 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S005:352, S006:352, S133:328, S186:328 |
| `id` | INT(11) | NO | — | AI | C | S007:211, S008:213, S132:46, S134:254, S184:46, S190:254 |
| `employee_id` | VARCHAR(12) | NO | — | — | C | S007:211, S008:213, S009:916, S134:254, S190:254 |
| `creditor_id` | INT(11) | NO | — | — | C | S007:211, S008:213, S132:46, S134:254, S184:46, S190:254 |
| `description` | VARCHAR(255) | NO | — | — | C | S007:211, S008:213, S009:916, S134:254, S190:254 |
| `amount` | DECIMAL(10,2) | NO | — | — | C | S007:211, S008:213, S009:916, S134:254, S190:254 |
| `employee_id` | VARCHAR(50) | NO | — | — | C | S132:46, S184:46 |
| `amount` | DECIMAL(10,2) | NO | 0.00 | — | C | S132:46, S184:46 |
| `descripcion` | VARCHAR(255) | ? | NULL | — | C | S132:46, S184:46 |
| `activo` | TINYINT(1) | ? | 1 | — | C | S132:46, S184:46 |
| `fecha_inicio` | DATE | ? | NULL | — | C | S132:46, S184:46 |
| `fecha_fin` | DATE | ? | NULL | — | C | S132:46, S184:46 |
| `created_on` | TIMESTAMP | NO | current_timestamp() | — | C | S132:46, S184:46 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S005:352, S006:352, S007:211, S008:213, S009:916, S132:46, S133:328, S134:254, S184:46, S186:328, S190:254 |
| IX | idx_employee_id | `employee_id` | S005:352, S006:352, S133:328, S186:328 |
| IX | idx_creditor_id | `creditor_id` | S005:352, S006:352, S133:328, S186:328 |
| IX | idx_active | `active` | S005:352, S006:352, S133:328, S186:328 |
| IX | idx_deductions_active_employee | `active,employee_id` | S005:512, S006:512, S133:490, S186:490 |
| IX | fk_deductions_creditor | `creditor_id` | S007:211, S008:213, S009:916, S132:46, S134:254, S184:46, S190:254 |
| IX | idx_deductions_employee | `employee_id` | S132:46, S184:46 |
| IX | idx_deductions_active | `activo` | S132:46, S184:46 |

### loan_installments

Cuotas y pago. Empresa · Descuentos · Migración tenant · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · ?/?/? (S093:16)
- ALTER · S097:5, S099:11, S099:24, S099:31, S115:44, S115:65, S115:138, S115:158, S115:179
- Evidencia PHP · P253:169, P253:206, P259:3466, P335:9, P342:1838 y 7 más
- Dependencias FK · loan_id → loans.id, planilla_id → planilla_cabecera.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S093:16 |
| `loan_id` | INT | NO | — | — | C | S093:16 |
| `installment_number` | INT | NO | — | — | C | S093:16 |
| `amount` | DECIMAL(12,2) | NO | — | — | C | S093:16 |
| `due_date` | DATE | NO | — | — | C | S093:16 |
| `status` | ENUM(…) | NO | reservado | — | C | S093:16 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S093:16 |
| `status` | ENUM(…) | NO | reservado | — | A | S097:5, S099:11, S115:44, S115:65 |
| `planilla_id` | INT | SÍ | — | — | A | S099:24, S115:138 |
| `paid_date` | DATE | SÍ | — | — | A | S099:24, S115:158 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S093:16 |
| IX | idx_loan_installment | `loan_id,installment_number` | S093:16 |
| IX | idx_status_loan | `status,loan_id` | S099:18, S115:85 |

### loans

Contratos de préstamo. Empresa · Descuentos · Migración tenant · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · ?/?/? (S093:2)
- ALTER · S096:2, S096:5, S097:2, S099:6, S115:18, S118:5
- Evidencia PHP · P259:3467, P334:10, P342:1839, P342:1968, P342:2002 y 2 más
- Dependencias FK · employee_id → employees.id, creditor_id → creditors.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S093:2 |
| `employee_id` | INT | NO | — | — | C | S093:2 |
| `loan_type` | VARCHAR(100) | NO | — | — | C | S093:2 |
| `frequency` | ENUM(…) | NO | — | — | C | S093:2 |
| `allow_december` | TINYINT(1) | NO | 1 | — | C | S093:2 |
| `total_amount` | DECIMAL(12,2) | NO | — | — | C | S093:2 |
| `installments_count` | INT | NO | — | — | C | S093:2 |
| `start_date` | DATE | NO | — | — | C | S093:2 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S093:2 |
| `creditor_id` | INT | SÍ | — | — | A | S096:2 |
| `status` | ENUM(…) | NO | reservado | — | A | S097:2, S099:6, S115:18, S118:5 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S093:2 |
| IX | idx_loans_creditor_id | `creditor_id` | S096:11 |
| IX | idx_employee_creditor_status | `employee_id,creditor_id,status` | S099:21, S115:115 |

## Planillas

### nomina_transacciones

Movimientos de nómina. Empresa · Planillas · Alternativa o histórica · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S132:132, S184:132)
- ALTER · ?
- Evidencia PHP · ?
- Dependencias FK · employee_id → employees.id, concepto_id → concepto.id, usuario_creacion → admin.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT(11) | NO | — | AI | C | S132:132, S184:132 |
| `employee_id` | INT(11) | NO | — | — | C | S132:132, S184:132 |
| `concepto_id` | INT(11) | NO | — | — | C | S132:132, S184:132 |
| `monto` | DECIMAL(10,2) | NO | 0.00 | — | C | S132:132, S184:132 |
| `tipo` | ENUM(…) | NO | — | — | C | S132:132, S184:132 |
| `organigrama_path` | VARCHAR(255) | ? | NULL | — | C | S132:132, S184:132 |
| `fecha_transaccion` | TIMESTAMP | NO | current_timestamp() | — | C | S132:132, S184:132 |
| `observaciones` | TEXT | ? | NULL | — | C | S132:132, S184:132 |
| `usuario_creacion` | INT(11) | ? | NULL | — | C | S132:132, S184:132 |
| `created_on` | TIMESTAMP | NO | current_timestamp() | — | C | S132:132, S184:132 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S132:132, S184:132 |
| IX | fk_transaccion_employee | `employee_id` | S132:132, S184:132 |
| IX | fk_transaccion_concepto | `concepto_id` | S132:132, S184:132 |
| IX | fk_transaccion_usuario | `usuario_creacion` | S132:132, S184:132 |
| IX | idx_transaccion_fecha | `fecha_transaccion` | S132:132, S184:132 |
| IX | idx_transacciones_tipo | `tipo` | S132:304, S184:304 |

### payroll_concepts

Detalle alternativo de informes. Empresa · Planillas · Referencia sin DDL · Criticidad crítica.

- Motor, charset e intercalación por definición · ?
- ALTER · ?
- Evidencia PHP · P348:56, P348:83, P348:107, P348:131
- Dependencias FK · ?
- Referencia · P348:56, P348:83, P348:107. Columnas, tipos, restricciones, predeterminados y existencia física pendientes.

### payroll_details

Detalle alternativo. Empresa · Planillas · Alternativa o histórica · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S005:422, S006:422, S133:400, S186:400)
- ALTER · ?
- Evidencia PHP · ?
- Dependencias FK · concepto_id → concepto.id, employee_id → employees.id, payroll_id → payrolls.id, payroll_employee_id → payroll_employees.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S005:422, S006:422, S133:400, S186:400 |
| `payroll_id` | INT | NO | — | — | C | S005:422, S006:422, S133:400, S186:400 |
| `payroll_employee_id` | INT | NO | — | — | C | S005:422, S006:422, S133:400, S186:400 |
| `employee_id` | INT | NO | — | — | C | S005:422, S006:422, S133:400, S186:400 |
| `concepto_id` | INT | NO | — | — | C | S005:422, S006:422, S133:400, S186:400 |
| `concepto_descripcion` | VARCHAR(200) | NO | — | — | C | S005:422, S006:422, S133:400, S186:400 |
| `tipo_concepto` | VARCHAR(50) | ? | NULL | — | C | S005:422, S006:422, S133:400, S186:400 |
| `formula_usada` | TEXT | ? | — | — | C | S005:422, S006:422, S133:400, S186:400 |
| `amount` | DECIMAL(10,2) | NO | '0.00' | — | C | S005:422, S006:422, S133:400, S186:400 |
| `categoria_reporte` | VARCHAR(100) | ? | NULL | — | C | S005:422, S006:422, S133:400, S186:400 |
| `orden_reporte` | INT | ? | reservado | — | C | S005:422, S006:422, S133:400, S186:400 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S005:422, S006:422, S133:400, S186:400 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S005:422, S006:422, S133:400, S186:400 |
| IX | idx_payroll_id | `payroll_id` | S005:422, S006:422, S133:400, S186:400 |
| IX | idx_employee_id | `employee_id` | S005:422, S006:422, S133:400, S186:400 |
| IX | idx_concepto_id | `concepto_id` | S005:422, S006:422, S133:400, S186:400 |
| IX | idx_payroll_employee_id | `payroll_employee_id` | S005:422, S006:422, S133:400, S186:400 |
| IX | idx_categoria_reporte | `categoria_reporte` | S005:422, S006:422, S133:400, S186:400 |
| IX | idx_payroll_details_summary | `payroll_id,tipo_concepto,amount` | S005:511, S006:511, S133:489, S186:489 |

### payroll_employees

Empleados de nómina alternativa. Empresa · Planillas · Alternativa o histórica · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S005:400, S006:400, S133:376, S186:376)
- ALTER · ?
- Evidencia PHP · ?
- Dependencias FK · employee_id → employees.id, payroll_id → payrolls.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S005:400, S006:400, S133:376, S186:376 |
| `payroll_id` | INT | NO | — | — | C | S005:400, S006:400, S133:376, S186:376 |
| `employee_id` | INT | NO | — | — | C | S005:400, S006:400, S133:376, S186:376 |
| `employee_code` | VARCHAR(20) | NO | — | — | C | S005:400, S006:400, S133:376, S186:376 |
| `nombre_completo` | VARCHAR(200) | NO | — | — | C | S005:400, S006:400, S133:376, S186:376 |
| `posicion` | VARCHAR(200) | ? | NULL | — | C | S005:400, S006:400, S133:376, S186:376 |
| `salario_base` | DECIMAL(10,2) | ? | '0.00' | — | C | S005:400, S006:400, S133:376, S186:376 |
| `total_ingresos` | DECIMAL(10,2) | ? | '0.00' | — | C | S005:400, S006:400, S133:376, S186:376 |
| `total_deducciones` | DECIMAL(10,2) | ? | '0.00' | — | C | S005:400, S006:400, S133:376, S186:376 |
| `neto_pagar` | DECIMAL(10,2) | ? | '0.00' | — | C | S005:400, S006:400, S133:376, S186:376 |
| `processed_at` | TIMESTAMP | SÍ | NULL | — | C | S005:400, S006:400, S133:376, S186:376 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S005:400, S006:400, S133:376, S186:376 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S005:400, S006:400, S133:376, S186:376 |
| UQ | unique_payroll_employee | `payroll_id,employee_id` | S005:400, S006:400, S133:376, S186:376 |
| IX | idx_employee_id | `employee_id` | S005:400, S006:400, S133:376, S186:376 |
| IX | idx_employee_code | `employee_code` | S005:400, S006:400, S133:376, S186:376 |

### payrolls

Cabecera alternativa. Empresa · Planillas · Alternativa o histórica · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S005:374, S006:374, S133:348, S186:348)
- ALTER · ?
- Evidencia PHP · ?
- Dependencias FK · frecuencia_id → frecuencias.id, situacion_id → situaciones.id, tipo_planilla_id → tipos_planilla.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S005:374, S006:374, S133:348, S186:348 |
| `descripcion` | VARCHAR(200) | NO | — | — | C | S005:374, S006:374, S133:348, S186:348 |
| `fecha_inicio` | DATE | NO | — | — | C | S005:374, S006:374, S133:348, S186:348 |
| `fecha_fin` | DATE | NO | — | — | C | S005:374, S006:374, S133:348, S186:348 |
| `tipo_planilla_id` | INT | ? | NULL | — | C | S005:374, S006:374, S133:348, S186:348 |
| `frecuencia_id` | INT | ? | NULL | — | C | S005:374, S006:374, S133:348, S186:348 |
| `situacion_id` | INT | ? | NULL | — | C | S005:374, S006:374, S133:348, S186:348 |
| `estado` | ENUM(…) | ? | reservado | — | C | S005:374, S006:374, S133:348, S186:348 |
| `total_empleados` | INT | ? | '0' | — | C | S005:374, S006:374, S133:348, S186:348 |
| `total_ingresos` | DECIMAL(12,2) | ? | '0.00' | — | C | S005:374, S006:374, S133:348, S186:348 |
| `total_deducciones` | DECIMAL(12,2) | ? | '0.00' | — | C | S005:374, S006:374, S133:348, S186:348 |
| `total_neto` | DECIMAL(12,2) | ? | '0.00' | — | C | S005:374, S006:374, S133:348, S186:348 |
| `processed_at` | TIMESTAMP | SÍ | NULL | — | C | S005:374, S006:374, S133:348, S186:348 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S005:374, S006:374, S133:348, S186:348 |
| `updated_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S005:374, S006:374, S133:348, S186:348 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S005:374, S006:374, S133:348, S186:348 |
| IX | idx_estado | `estado` | S005:374, S006:374, S133:348, S186:348 |
| IX | idx_tipo_planilla | `tipo_planilla_id` | S005:374, S006:374, S133:348, S186:348 |
| IX | idx_fechas | `fecha_inicio,fecha_fin` | S005:374, S006:374, S133:348, S186:348 |
| IX | idx_payroll_state_dates | `estado,fecha_inicio,fecha_fin` | S005:510, S006:510, S133:488, S186:488 |

### planilla_auditoria

Transiciones de estado. Empresa · Planillas · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · ?/?/? (S001:25) · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S009:1460) · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S141:75, S196:75)
- ALTER · ?
- Evidencia PHP · P259:2829
- Dependencias FK · planilla_id → planilla_cabecera.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S001:25, S009:1460 |
| `planilla_id` | INT | NO | — | — | C | S001:25, S009:1460 |
| `estado_anterior` | VARCHAR(20) | NO | — | — | C | S001:25, S009:1460, S141:75, S196:75 |
| `estado_nuevo` | VARCHAR(20) | NO | — | — | C | S001:25, S009:1460, S141:75, S196:75 |
| `usuario` | VARCHAR(100) | NO | — | — | C | S001:25, S009:1460, S141:75, S196:75 |
| `fecha_cambio` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S001:25, S141:75, S196:75 |
| `motivo` | TEXT | SÍ | — | — | C | S001:25, S009:1460, S141:75, S196:75 |
| `acumulados_afectados` | INT | ? | 0 | — | C | S001:25 |
| `fecha_cambio` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:1460 |
| `acumulados_afectados` | INT | SÍ | 0 | — | C | S009:1460 |
| `id` | INT(11) | NO | — | AI | C | S141:75, S196:75 |
| `planilla_id` | INT(11) | NO | — | — | C | S141:75, S196:75 |
| `acumulados_afectados` | INT(11) | ? | 0 | — | C | S141:75, S196:75 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S001:25, S009:1460, S141:75, S196:75 |
| IX | idx_planilla_fecha | `planilla_id,fecha_cambio` | S001:25, S009:1460 |
| IX | idx_planilla_id | `planilla_id` | S141:75, S196:75 |
| IX | idx_fecha_cambio | `fecha_cambio` | S141:75, S196:75 |
| IX | idx_usuario | `usuario` | S141:75, S196:75 |

### planilla_cabecera

Período y estado. Empresa · Planillas · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S007:373, S008:375, S009:1478, S134:439, S190:439) · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S132:67, S184:67)
- ALTER · S001:11, S001:19, S068:9, S116:22, S141:8, S144:150, S144:162, S144:174, S144:186, S144:198, S144:210, S160:9, S196:8, S199:150, S199:162, S199:174, S199:186, S199:198, S199:210
- Evidencia PHP · P218:218, P218:370, P218:562, P218:1159, P218:1331 y 66 más
- Dependencias FK · tipo_planilla_id → tipos_planilla.id, situacion_id → situaciones.id, usuario_creacion → admin.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `estado` | ENUM(…) | ? | reservado | — | A | S001:11 |
| `fecha_reapertura` | TIMESTAMP | SÍ | — | — | A | S001:19, S144:150, S199:150 |
| `usuario_reapertura` | VARCHAR(100) | SÍ | — | — | A | S001:19, S144:162, S199:162 |
| `motivo_reapertura` | TEXT | SÍ | — | — | A | S001:19, S144:174, S199:174 |
| `id` | INT(11) | NO | — | AI | C | S007:373, S008:375, S132:67, S134:439, S184:67, S190:439 |
| `descripcion` | VARCHAR(255) | NO | — | — | C | S007:373, S008:375, S132:67, S184:67 |
| `fecha_inicio` | DATE | NO | — | — | C | S007:373, S008:375 |
| `fecha_fin` | DATE | NO | — | — | C | S007:373, S008:375 |
| `tipo_planilla_id` | INT(11) | NO | — | — | C | S007:373, S008:375 |
| `situacion_id` | INT(11) | NO | — | — | C | S007:373, S008:375 |
| `estado` | ENUM(…) | NO | reservado | — | C | S007:373, S008:375 |
| `observaciones` | TEXT | ? | NULL | — | C | S007:373, S008:375, S132:67, S184:67 |
| `created_at` | TIMESTAMP | NO | current_timestamp() | — | C | S007:373, S008:375, S134:439, S190:439 |
| `updated_at` | TIMESTAMP | NO | current_timestamp() | — | C | S007:373, S008:375 |
| `id` | INT | NO | — | AI | C | S009:1478 |
| `descripcion` | VARCHAR(100) | NO | — | — | C | S009:1478, S134:439, S190:439 |
| `tipo_planilla_id` | INT | SÍ | NULL | — | C | S009:1478 |
| `frecuencia_id` | INT | SÍ | NULL | — | C | S009:1478 |
| `fecha` | DATE | NO | — | — | C | S009:1478, S132:67, S134:439, S184:67, S190:439 |
| `estado` | ENUM(…) | SÍ | 'PENDIENTE' | — | C | S009:1478 |
| `created_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:1478 |
| `fecha_desde` | DATE | SÍ | NULL | — | C | S009:1478 |
| `fecha_hasta` | DATE | SÍ | NULL | — | C | S009:1478 |
| `fecha_reapertura` | TIMESTAMP | SÍ | NULL | — | C | S009:1478 |
| `usuario_reapertura` | VARCHAR(100) | SÍ | NULL | — | C | S009:1478 |
| `motivo_reapertura` | TEXT | SÍ | — | — | C | S009:1478 |
| `fecha_cierre` | TIMESTAMP | SÍ | NULL | — | C | S009:1478 |
| `usuario_cierre` | VARCHAR(100) | SÍ | NULL | — | C | S009:1478 |
| `acumulados_generados` | TINYINT(1) | SÍ | 0 | — | C | S009:1478 |
| `estado` | ENUM(…) | SÍ | reservado | — | A | S068:9, S160:9 |
| `periodo_inicio` | DATE | NO | — | — | C | S132:67, S184:67 |
| `periodo_fin` | DATE | NO | — | — | C | S132:67, S184:67 |
| `estado` | ENUM(…) | ? | 'PENDIENTE' | — | C | S132:67, S134:439, S184:67, S190:439 |
| `total_ingresos` | DECIMAL(12,2) | ? | 0.00 | — | C | S132:67, S184:67 |
| `total_deducciones` | DECIMAL(12,2) | ? | 0.00 | — | C | S132:67, S184:67 |
| `total_neto` | DECIMAL(12,2) | ? | 0.00 | — | C | S132:67, S184:67 |
| `usuario_creacion` | INT(11) | ? | NULL | — | C | S132:67, S184:67 |
| `fecha_procesamiento` | TIMESTAMP | SÍ | NULL | — | C | S132:67, S184:67 |
| `created_on` | TIMESTAMP | NO | current_timestamp() | — | C | S132:67, S184:67 |
| `tipo_planilla_id` | INT(11) | ? | NULL | — | C | S134:439, S190:439 |
| `frecuencia_id` | INT(11) | ? | NULL | — | C | S134:439, S190:439 |
| `fecha_desde` | DATE | ? | NULL | — | C | S134:439, S190:439 |
| `fecha_hasta` | DATE | ? | NULL | — | C | S134:439, S190:439 |
| `fecha_cierre` | TIMESTAMP | SÍ | — | — | A | S141:8, S144:186, S196:8, S199:186 |
| `usuario_cierre` | VARCHAR(100) | SÍ | — | — | A | S141:8, S144:198, S196:8, S199:198 |
| `acumulados_generados` | TINYINT(1) | ? | 0 | — | A | S141:8, S144:210, S196:8, S199:210 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S007:373, S008:375, S009:1478, S132:67, S134:439, S184:67, S190:439 |
| IX | tipo_planilla_id | `tipo_planilla_id` | S007:373, S008:375 |
| IX | situacion_id | `situacion_id` | S007:373, S008:375 |
| IX | idx_fecha | `fecha` | S009:1478, S134:439, S190:439 |
| IX | fk_planilla_tipo | `tipo_planilla_id` | S009:1478, S134:439, S190:439 |
| IX | fk_planilla_frecuencia | `frecuencia_id` | S009:1478, S134:439, S190:439 |
| IX | fk_planilla_usuario | `usuario_creacion` | S132:67, S184:67 |
| IX | idx_planilla_fecha | `fecha` | S132:67, S184:67 |
| IX | idx_planilla_estado | `estado` | S132:67, S184:67 |
| IX | idx_planilla_estado_fecha | `estado,fecha` | S141:95, S196:95 |
| IX | idx_planilla_cierre | `fecha_cierre,acumulados_generados` | S141:96, S196:96 |

### planilla_conceptos

Valores asociados a detalle alternativo. Empresa · Planillas · Alternativa o histórica · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S132:114, S184:114)
- ALTER · ?
- Evidencia PHP · P342:691, P342:849, P344:14, P344:305, P344:333 y 5 más
- Dependencias FK · detalle_id → planilla_detalle.id, concepto_id → concepto.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT(11) | NO | — | AI | C | S132:114, S184:114 |
| `detalle_id` | INT(11) | NO | — | — | C | S132:114, S184:114 |
| `concepto_id` | INT(11) | NO | — | — | C | S132:114, S184:114 |
| `monto` | DECIMAL(10,2) | NO | 0.00 | — | C | S132:114, S184:114 |
| `observaciones` | TEXT | ? | NULL | — | C | S132:114, S184:114 |
| `created_on` | TIMESTAMP | NO | current_timestamp() | — | C | S132:114, S184:114 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S132:114, S184:114 |
| UQ | unique_detalle_concepto | `detalle_id,concepto_id` | S132:114, S184:114 |
| IX | fk_planilla_concepto | `concepto_id` | S132:114, S184:114 |

### planilla_detalle

Resultados por empleado. Empresa · Planillas · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S007:395, S008:397, S009:1505, S134:464, S190:464) · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S132:92, S184:92)
- ALTER · S055:7, S055:15, S058:6, S058:11, S091:6, S091:23, S091:32, S091:36, S101:11, S161:7, S161:15, S164:6, S164:11
- Evidencia PHP · P226:123, P226:1095, P246:644, P246:748, P250:63 y 75 más
- Dependencias FK · planilla_id → planilla_cabecera.id, employee_id → employees.id, concepto_id → concepto.id, organigrama_id → organigrama.id, cabecera_id → planilla_cabecera.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT(11) | NO | — | AI | C | S007:395, S008:397, S132:92, S134:464, S184:92, S190:464 |
| `planilla_id` | INT(11) | NO | — | — | C | S007:395, S008:397 |
| `employee_id` | INT(11) | NO | — | — | C | S007:395, S008:397, S132:92, S134:464, S184:92, S190:464 |
| `concepto_id` | INT(11) | NO | — | — | C | S007:395, S008:397, S134:464, S190:464 |
| `valor_calculado` | DECIMAL(10,2) | NO | 0.00 | — | C | S007:395, S008:397 |
| `valor_manual` | DECIMAL(10,2) | ? | NULL | — | C | S007:395, S008:397 |
| `usar_manual` | TINYINT(1) | NO | 0 | — | C | S007:395, S008:397 |
| `observaciones` | TEXT | ? | NULL | — | C | S007:395, S008:397, S132:92, S184:92 |
| `created_at` | TIMESTAMP | NO | current_timestamp() | — | C | S007:395, S008:397 |
| `updated_at` | TIMESTAMP | NO | current_timestamp() | — | C | S007:395, S008:397 |
| `id` | INT | NO | — | AI | C | S009:1505 |
| `planilla_cabecera_id` | INT | NO | — | — | C | S009:1505 |
| `employee_id` | INT | NO | — | — | C | S009:1505 |
| `concepto_id` | INT | NO | — | — | C | S009:1505 |
| `monto` | DECIMAL(10,2) | NO | — | — | C | S009:1505, S134:464, S190:464 |
| `tipo` | ENUM(…) | NO | — | — | C | S009:1505, S134:464, S190:464 |
| `organigrama_id` | INT | SÍ | NULL | — | C | S009:1505 |
| `organigrama_path` | VARCHAR(255) | SÍ | NULL | — | C | S009:1505 |
| `position_id` | INT | SÍ | NULL | — | C | S009:1505 |
| `schedule_id` | INT | SÍ | NULL | — | C | S009:1505 |
| `firstname` | VARCHAR(50) | NO | — | — | C | S009:1505, S134:464, S190:464 |
| `lastname` | VARCHAR(50) | NO | — | — | C | S009:1505, S134:464, S190:464 |
| `fecha_transaccion` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:1505 |
| `valores_editados_manual` | TEXT | SÍ | — | — | C | S009:1505 |
| `conceptos_editados_manual` | TEXT | SÍ | — | — | C | S009:1505 |
| `cargo_id` | INT | SÍ | NULL | — | C | S009:1505 |
| `funcion_id` | INT | SÍ | NULL | — | C | S009:1505 |
| `partida_id` | INT | SÍ | NULL | — | C | S009:1505 |
| `referencia_valor` | DECIMAL(10,2) | SÍ | NULL | — | C | S009:1505 |
| `referencia_valor` | DECIMAL(10,2) | ? | NULL | — | A | S055:7, S161:7 |
| `organigrama_id` | INT(11) | SÍ | — | — | A | S058:6, S164:6 |
| `departamento_id` | INT(11) | SÍ | NULL | — | A | S091:6, S091:36 |
| `unidad` | VARCHAR(50) | ? | NULL | — | A | S101:11 |
| `cabecera_id` | INT(11) | NO | — | — | C | S132:92, S184:92 |
| `salario_base` | DECIMAL(10,2) | ? | 0.00 | — | C | S132:92, S184:92 |
| `horas_trabajadas` | DECIMAL(5,2) | ? | 0.00 | — | C | S132:92, S184:92 |
| `total_ingresos` | DECIMAL(10,2) | ? | 0.00 | — | C | S132:92, S184:92 |
| `total_deducciones` | DECIMAL(10,2) | ? | 0.00 | — | C | S132:92, S184:92 |
| `salario_neto` | DECIMAL(10,2) | ? | 0.00 | — | C | S132:92, S184:92 |
| `created_on` | TIMESTAMP | NO | current_timestamp() | — | C | S132:92, S184:92 |
| `planilla_cabecera_id` | INT(11) | NO | — | — | C | S134:464, S190:464 |
| `organigrama_path` | VARCHAR(255) | ? | NULL | — | C | S134:464, S190:464 |
| `position_id` | INT(11) | ? | NULL | — | C | S134:464, S190:464 |
| `schedule_id` | INT(11) | ? | NULL | — | C | S134:464, S190:464 |
| `fecha_transaccion` | TIMESTAMP | NO | current_timestamp() | — | C | S134:464, S190:464 |
| `valores_editados_manual` | TEXT | ? | NULL | — | C | S134:464, S190:464 |
| `conceptos_editados_manual` | TEXT | ? | NULL | — | C | S134:464, S190:464 |
| `cargo_id` | INT(11) | ? | NULL | — | C | S134:464, S190:464 |
| `funcion_id` | INT(11) | ? | NULL | — | C | S134:464, S190:464 |
| `partida_id` | INT(11) | ? | NULL | — | C | S134:464, S190:464 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S007:395, S008:397, S009:1505, S132:92, S134:464, S184:92, S190:464 |
| UQ | unique_planilla_employee_concepto | `planilla_id,employee_id,concepto_id` | S007:395, S008:397 |
| IX | employee_id | `employee_id` | S007:395, S008:397 |
| IX | concepto_id | `concepto_id` | S007:395, S008:397 |
| IX | idx_planilla_cabecera_id | `planilla_cabecera_id` | S009:1505, S134:464, S190:464 |
| IX | idx_employee_id | `employee_id` | S009:1505, S134:464, S190:464 |
| IX | idx_concepto_id | `concepto_id` | S009:1505, S134:464, S190:464 |
| IX | idx_planilla_detalle_referencia | `referencia_valor` | S009:1505, S055:12, S161:12 |
| IX | idx_planilla_detalle_organigrama | `organigrama_id` | S009:1505, S058:26, S164:26 |
| IX | idx_departamento_id | `departamento_id` | S091:32 |
| UQ | unique_cabecera_employee | `cabecera_id,employee_id` | S132:92, S184:92 |
| IX | fk_detalle_employee | `employee_id` | S132:92, S184:92 |
| IX | idx_planilla_detalle_salario | `salario_neto` | S132:303, S184:303 |

### planillas

Referencia histórica de cabecera. Empresa · Planillas · Referencia sin DDL · Criticidad crítica.

- Motor, charset e intercalación por definición · ?
- ALTER · ?
- Evidencia PHP · ?
- Dependencias FK · ?
- Referencia · S060:72, S159:72. Columnas, tipos, restricciones, predeterminados y existencia física pendientes.

### temp_planilla_detalle

Copia persistente para reproceso. Empresa · Planillas · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S009:1796)
- ALTER · ?
- Evidencia PHP · P342:121, P342:137, P342:149, P342:177, P342:186 y 2 más
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | 0 | — | C | S009:1796 |
| `planilla_cabecera_id` | INT | NO | — | — | C | S009:1796 |
| `employee_id` | INT | NO | — | — | C | S009:1796 |
| `concepto_id` | INT | NO | — | — | C | S009:1796 |
| `monto` | DECIMAL(10,2) | NO | — | — | C | S009:1796 |
| `tipo` | ENUM(…) | NO | — | — | C | S009:1796 |
| `organigrama_id` | INT | SÍ | NULL | — | C | S009:1796 |
| `organigrama_path` | VARCHAR(255) | SÍ | NULL | — | C | S009:1796 |
| `position_id` | INT | SÍ | NULL | — | C | S009:1796 |
| `schedule_id` | INT | SÍ | NULL | — | C | S009:1796 |
| `firstname` | VARCHAR(50) | NO | — | — | C | S009:1796 |
| `lastname` | VARCHAR(50) | NO | — | — | C | S009:1796 |
| `fecha_transaccion` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:1796 |
| `valores_editados_manual` | TEXT | SÍ | — | — | C | S009:1796 |
| `conceptos_editados_manual` | TEXT | SÍ | — | — | C | S009:1796 |
| `cargo_id` | INT | SÍ | NULL | — | C | S009:1796 |
| `funcion_id` | INT | SÍ | NULL | — | C | S009:1796 |
| `partida_id` | INT | SÍ | NULL | — | C | S009:1796 |
| `referencia_valor` | DECIMAL(10,2) | SÍ | NULL | — | C | S009:1796 |

Índices, PK y UNIQUE pendientes.

## Acumulados

### acumulados_por_empleado

Historia por concepto. Empresa · Acumulados · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S009:24, S141:42, S143:8, S144:16, S196:42, S198:8, S199:16)
- ALTER · S014:25, S056:6, S057:6, S057:24, S057:28, S057:38, S057:42, S064:47, S067:16, S094:11, S165:6, S166:6, S166:24, S166:28, S166:38, S166:42
- Evidencia PHP · P218:214, P218:366, P218:560, P218:595, P218:618 y 45 más
- Dependencias FK · frecuencia → frecuencias.id, frecuencia_id → frecuencias.id, employee_id → employees.id, concepto_id → concepto.id, planilla_id → planilla_cabecera.id, tipo_acumulado_id → tipos_acumulados.id, concepto_id → conceptos.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:24 |
| `employee_id` | INT | NO | — | — | C | S009:24 |
| `concepto_id` | INT | NO | — | — | C | S009:24 |
| `planilla_id` | INT | NO | — | — | C | S009:24 |
| `monto` | DECIMAL(10,2) | NO | — | — | C | S009:24, S143:8, S144:16, S198:8, S199:16 |
| `mes` | INT | NO | — | — | C | S009:24 |
| `ano` | INT | NO | — | — | C | S009:24 |
| `frecuencia` | INT | NO | — | — | C | S009:24 |
| `tipo_concepto` | ENUM(…) | NO | — | — | C | S009:24, S143:8, S144:16, S198:8, S199:16 |
| `tipo_acumulado` | VARCHAR(50) | SÍ | NULL | — | C | S009:24 |
| `created_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:24 |
| `tipo_concepto` | ENUM(…) | NO | — | — | A | S014:25 |
| `tipo_acumulado` | VARCHAR(50) | SÍ | — | — | A | S056:6, S165:6 |
| `frecuencia_id` | INT | SÍ | — | — | A | S057:6, S166:6 |
| `frecuencia_id` | INT | NO | — | — | A | S057:24, S166:24 |
| `frecuencia` | INT | NO | — | — | A | S057:42, S166:42 |
| `tipo_planilla_id` | INT | SÍ | — | — | A | S094:11 |
| `id` | INT(11) | NO | — | AI | C | S141:42, S143:8, S144:16, S196:42, S198:8, S199:16 |
| `employee_id` | INT(11) | NO | — | — | C | S141:42, S143:8, S144:16, S196:42, S198:8, S199:16 |
| `concepto_id` | INT(11) | NO | — | — | C | S141:42, S143:8, S144:16, S196:42, S198:8, S199:16 |
| `planilla_id` | INT(11) | NO | — | — | C | S141:42, S143:8, S144:16, S196:42, S198:8, S199:16 |
| `tipo_acumulado_id` | INT(11) | NO | — | — | C | S141:42, S196:42 |
| `monto_concepto` | DECIMAL(10,2) | NO | — | — | C | S141:42, S196:42 |
| `factor_acumulacion` | DECIMAL(5,4) | ? | 1.0000 | — | C | S141:42, S196:42 |
| `monto_acumulado` | DECIMAL(10,2) | NO | — | — | C | S141:42, S196:42 |
| `mes` | INT(2) | NO | — | — | C | S141:42, S143:8, S144:16, S196:42, S198:8, S199:16 |
| `ano` | INT(4) | NO | — | — | C | S141:42, S143:8, S144:16, S196:42, S198:8, S199:16 |
| `periodo_inicio` | DATE | NO | — | — | C | S141:42, S196:42 |
| `periodo_fin` | DATE | NO | — | — | C | S141:42, S196:42 |
| `frecuencia` | ENUM(…) | NO | reservado | — | C | S141:42, S143:8, S144:16, S196:42, S198:8, S199:16 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S141:42, S196:42 |
| `fecha_creacion` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S143:8, S198:8 |
| `fecha_actualizacion` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S143:8, S198:8 |
| `created_at` | TIMESTAMP | NO | current_timestamp() | — | C | S144:16, S199:16 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:24, S141:42, S143:8, S144:16, S196:42, S198:8, S199:16 |
| IX | idx_employee_id | `employee_id` | S009:24, S141:42, S143:8, S144:16, S196:42, S198:8, S199:16 |
| IX | idx_concepto_id | `concepto_id` | S009:24, S141:42, S143:8, S144:16, S196:42, S198:8, S199:16 |
| IX | idx_planilla_id | `planilla_id` | S009:24, S141:42, S143:8, S144:16, S196:42, S198:8, S199:16 |
| IX | idx_mes_ano | `mes,ano` | S009:24, S141:42, S143:8, S144:16, S196:42, S198:8, S199:16 |
| IX | idx_employee_concepto_ano | `employee_id,concepto_id,ano` | S009:24, S144:16, S199:16 |
| IX | idx_emp_concepto_periodo | `employee_id,concepto_id,ano,mes` | S009:24, S144:222, S199:222 |
| IX | idx_planilla_tipo_concepto | `planilla_id,tipo_concepto` | S009:24, S144:231, S199:231 |
| IX | idx_tipo_acumulado | `tipo_acumulado` | S009:24, S056:12, S165:12 |
| IX | idx_frecuencia_id | `frecuencia` | S009:24, S067:34 |
| IX | idx_frecuencia_id | `frecuencia_id` | S057:35, S166:35 |
| IX | idx_tipo_planilla_id | `tipo_planilla_id` | S094:27 |
| IX | idx_tipo_acumulado_id | `tipo_acumulado_id` | S141:42, S196:42 |
| IX | idx_employee_periodo | `employee_id,mes,ano` | S141:42, S143:8, S196:42, S198:8 |
| IX | idx_employee_concepto | `employee_id,concepto_id` | S141:42, S143:8, S196:42, S198:8 |
| IX | idx_acum_emp_mes_ano_tipo | `mes,ano,tipo_concepto` | S143:110, S198:110 |

### acumulados_por_planilla

Totales por empleado y planilla. Empresa · Acumulados · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S002:10, S009:53, S143:39, S144:39, S152:89, S198:39, S199:39, P561:89)
- ALTER · S013:10, S013:14, S013:35, S013:39, S013:43
- Evidencia PHP · P218:1940, P218:1983, P218:2017, P259:2727, P259:2894 y 10 más
- Dependencias FK · planilla_id → planilla_cabecera.id, empleado_id → employees.id, concepto_id → concepto.id, tipo_acumulado_id → tipos_acumulados.id, frecuencia_id → frecuencias.id, employee_id → employees.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S002:10, S009:53, S152:89, P561:89 |
| `planilla_id` | INT | NO | — | — | C | S002:10, S009:53, S152:89, P561:89 |
| `empleado_id` | INT | NO | — | — | C | S002:10, S152:89, P561:89 |
| `concepto_id` | INT | NO | — | — | C | S002:10, S152:89, P561:89 |
| `tipo_acumulado_id` | INT | NO | — | — | C | S002:10, S152:89, P561:89 |
| `monto_concepto` | DECIMAL(10,2) | NO | 0.00 | — | C | S002:10, S152:89, P561:89 |
| `factor_acumulacion` | DECIMAL(8,4) | NO | 1.0000 | — | C | S002:10, S152:89, P561:89 |
| `monto_acumulado` | DECIMAL(10,2) | NO | 0.00 | — | C | S002:10, S152:89, P561:89 |
| `periodo_inicio` | DATE | NO | — | — | C | S002:10, S152:89, P561:89 |
| `periodo_fin` | DATE | NO | — | — | C | S002:10, S152:89, P561:89 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S002:10, S152:89, P561:89 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S002:10, S152:89, P561:89 |
| `employee_id` | INT | NO | — | — | C | S009:53 |
| `mes` | INT | NO | — | — | C | S009:53 |
| `ano` | INT | NO | — | — | C | S009:53 |
| `frecuencia_id` | INT | NO | — | — | C | S009:53 |
| `sueldos` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:53 |
| `gastos_representacion` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:53 |
| `otras_asignaciones` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:53 |
| `total_asignaciones` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:53 |
| `seguro_social` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:53 |
| `seguro_educativo` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:53 |
| `impuesto_renta` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:53 |
| `desc_gastos_ss` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:53 |
| `desc_gastos_se` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:53 |
| `desc_gastos_isr` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:53 |
| `otras_deducciones` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:53 |
| `total_deducciones` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:53 |
| `total_neto` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:53 |
| `created_at` | TIMESTAMP | NO | CURRENT_TIMESTAMP | — | C | S009:53 |
| `frecuencia_id` | INT(11) | ? | — | — | A | S013:10 |
| `frecuencia_id` | INT(11) | NO | — | — | A | S013:35 |
| `id` | INT(11) | NO | — | AI | C | S143:39, S144:39, S198:39, S199:39 |
| `employee_id` | INT(11) | NO | — | — | C | S143:39, S144:39, S198:39, S199:39 |
| `planilla_id` | INT(11) | NO | — | — | C | S143:39, S144:39, S198:39, S199:39 |
| `mes` | INT(2) | NO | — | — | C | S143:39, S144:39, S198:39, S199:39 |
| `ano` | INT(4) | NO | — | — | C | S143:39, S144:39, S198:39, S199:39 |
| `frecuencia` | ENUM(…) | NO | reservado | — | C | S143:39, S144:39, S198:39, S199:39 |
| `sueldos` | DECIMAL(10,2) | ? | 0.00 | — | C | S143:39, S144:39, S198:39, S199:39 |
| `gastos_representacion` | DECIMAL(10,2) | ? | 0.00 | — | C | S143:39, S144:39, S198:39, S199:39 |
| `otras_asignaciones` | DECIMAL(10,2) | ? | 0.00 | — | C | S143:39, S144:39, S198:39, S199:39 |
| `total_asignaciones` | DECIMAL(10,2) | ? | 0.00 | — | C | S143:39, S144:39, S198:39, S199:39 |
| `seguro_social` | DECIMAL(10,2) | ? | 0.00 | — | C | S143:39, S144:39, S198:39, S199:39 |
| `seguro_educativo` | DECIMAL(10,2) | ? | 0.00 | — | C | S143:39, S144:39, S198:39, S199:39 |
| `impuesto_renta` | DECIMAL(10,2) | ? | 0.00 | — | C | S143:39, S144:39, S198:39, S199:39 |
| `desc_gastos_ss` | DECIMAL(10,2) | ? | 0.00 | — | C | S143:39, S144:39, S198:39, S199:39 |
| `desc_gastos_se` | DECIMAL(10,2) | ? | 0.00 | — | C | S143:39, S144:39, S198:39, S199:39 |
| `desc_gastos_isr` | DECIMAL(10,2) | ? | 0.00 | — | C | S143:39, S144:39, S198:39, S199:39 |
| `otras_deducciones` | DECIMAL(10,2) | ? | 0.00 | — | C | S143:39, S144:39, S198:39, S199:39 |
| `total_deducciones` | DECIMAL(10,2) | ? | 0.00 | — | C | S143:39, S144:39, S198:39, S199:39 |
| `total_neto` | DECIMAL(10,2) | ? | 0.00 | — | C | S143:39, S144:39, S198:39, S199:39 |
| `fecha_creacion` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S143:39, S198:39 |
| `fecha_actualizacion` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S143:39, S198:39 |
| `created_at` | TIMESTAMP | NO | current_timestamp() | — | C | S144:39, S199:39 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S002:10, S009:53, S143:39, S144:39, S152:89, S198:39, S199:39, P561:89 |
| IX | idx_planilla | `planilla_id` | S002:10, S152:89, P561:89 |
| IX | idx_empleado | `empleado_id` | S002:10, S152:89, P561:89 |
| IX | idx_tipo_acumulado | `tipo_acumulado_id` | S002:10, S152:89, P561:89 |
| IX | idx_concepto | `concepto_id` | S002:10, S152:89, P561:89 |
| IX | idx_planilla_empleado | `planilla_id,empleado_id` | S002:10, S152:89, P561:89 |
| IX | idx_empleado_tipo | `empleado_id,tipo_acumulado_id` | S002:10 |
| UQ | unique_employee_planilla | `employee_id,planilla_id` | S009:53, S143:39, S144:39, S198:39, S199:39 |
| IX | idx_planilla_id | `planilla_id` | S009:53, S143:39, S144:39, S198:39, S199:39 |
| IX | idx_mes_ano | `mes,ano` | S009:53, S143:39, S144:39, S198:39, S199:39 |
| IX | idx_employee_ano | `employee_id,ano` | S009:53, S144:39, S199:39 |
| IX | idx_consolidado_periodo | `ano,mes` | S009:53 |
| IX | idx_consolidado_empleado_periodo | `employee_id,ano` | S009:53 |
| IX | idx_frecuencia_id | `frecuencia_id` | S009:53, S013:14 |
| IX | idx_employee_id | `employee_id` | S143:39, S198:39 |
| IX | idx_employee_periodo | `employee_id,mes,ano` | S143:39, S198:39 |
| IX | idx_acum_planilla_totales | `total_asignaciones,total_deducciones,total_neto` | S143:111, S198:111 |
| IX | idx_consolidado_periodo | `ano,mes,frecuencia` | S144:241, S199:241 |
| IX | idx_consolidado_empleado_periodo | `employee_id,ano,frecuencia` | S144:250, S199:250 |

### concepto_acumulado

Variante usada en informes. Empresa · Acumulados · Referencia sin DDL · Criticidad crítica.

- Motor, charset e intercalación por definición · ?
- ALTER · ?
- Evidencia PHP · P262:3493
- Dependencias FK · ?
- Referencia · P262:3493. Columnas, tipos, restricciones, predeterminados y existencia física pendientes.

### concepto_acumulados

Variante usada en préstamos. Empresa · Acumulados · Referencia sin DDL · Criticidad crítica.

- Motor, charset e intercalación por definición · ?
- ALTER · ?
- Evidencia PHP · P253:660
- Dependencias FK · ?
- Referencia · P253:660. Columnas, tipos, restricciones, predeterminados y existencia física pendientes.

### conceptos_acumulados

Asignación y factor. Empresa · Acumulados · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S009:855, S060:28, S159:28) · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S140:106, S195:106) · CREATE · ?/?/? (S207:48)
- ALTER · S012:23, S012:25, S081:34
- Evidencia PHP · P218:1285, P218:1378, P218:1493, P218:1628, P218:1706 y 15 más
- Dependencias FK · concepto_id → concepto.id, tipo_acumulado_id → tipos_acumulados.id, concepto_id → conceptos.id, concepto_id → concepts.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:855, S060:28, S159:28, S207:48 |
| `concepto_id` | INT | NO | — | — | C | S009:855, S060:28, S159:28, S207:48 |
| `tipo_acumulado_id` | INT | NO | — | — | C | S009:855, S060:28, S159:28, S207:48 |
| `factor_acumulacion` | DECIMAL(8,4) | SÍ | 1.0000 | — | C | S009:855 |
| `observaciones` | TEXT | SÍ | — | — | C | S009:855, S060:28, S159:28, S207:48 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:855 |
| `updated_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:855 |
| `factor_acumulacion` | DECIMAL(10,4) | NO | 1.0000 | — | C | S060:28, S159:28 |
| `incluir_en_acumulado` | TINYINT(1) | NO | 1 | — | C | S060:28, S159:28 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S060:28, S159:28, S207:48 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S060:28, S159:28, S207:48 |
| `id` | INT(11) | NO | — | AI | C | S140:106, S195:106 |
| `tipo_acumulado_id` | INT(11) | NO | — | — | C | S140:106, S195:106 |
| `concepto_id` | INT(11) | NO | — | — | C | S140:106, S195:106 |
| `factor_acumulacion` | DECIMAL(5,4) | NO | 1.0000 | — | C | S140:106, S195:106 |
| `activo` | TINYINT(1) | NO | 1 | — | C | S140:106, S195:106 |
| `created_at` | TIMESTAMP | NO | current_timestamp() | — | C | S140:106, S195:106 |
| `factor_acumulacion` | DECIMAL(8,4) | ? | 1.0000 | — | C | S207:48 |
| `incluir_en_acumulado` | TINYINT(1) | ? | 1 | — | C | S207:48 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:855, S060:28, S140:106, S159:28, S195:106, S207:48 |
| UQ | unique_concepto_tipo | `concepto_id,tipo_acumulado_id` | S009:855, S207:48 |
| IX | tipo_acumulado_id | `tipo_acumulado_id` | S009:855 |
| UQ | uk_concepto_tipo | `concepto_id,tipo_acumulado_id` | S060:28, S159:28 |
| IX | idx_concepto | `concepto_id` | S060:28, S140:106, S159:28, S195:106 |
| IX | idx_tipo_acumulado | `tipo_acumulado_id` | S060:28, S140:106, S159:28, S195:106 |
| IX | idx_concepto_activo | `concepto_id,incluir_en_acumulado` | S060:169, S159:169 |
| UQ | unique_tipo_concepto | `tipo_acumulado_id,concepto_id` | S140:106, S195:106 |

### empleados_acumulados_historicos

Histórico para cálculos. Empresa · Acumulados · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S009:935, S060:72, S159:72) · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S141:14, S196:14) · CREATE · ?/?/? (S207:7)
- ALTER · ?
- Evidencia PHP · P342:1287, P342:1295, P342:1304, P342:1405, P342:1495 y 1 más
- Dependencias FK · empleado_id → employees.id, tipo_acumulado_id → tipos_acumulados.id, ultima_planilla_id → planilla_cabecera.id, empleado_id → empleados.id, planilla_id → planillas.id, concepto_id → conceptos.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:935, S060:72, S159:72, S207:7 |
| `empleado_id` | INT | NO | — | — | C | S009:935, S060:72, S159:72, S207:7 |
| `tipo_acumulado_id` | INT | NO | — | — | C | S009:935, S060:72, S159:72, S207:7 |
| `periodo_inicio` | DATE | NO | — | — | C | S009:935, S141:14, S196:14, S207:7 |
| `periodo_fin` | DATE | NO | — | — | C | S009:935, S141:14, S196:14, S207:7 |
| `total_acumulado` | DECIMAL(10,2) | SÍ | 0.00 | — | C | S009:935 |
| `total_conceptos_incluidos` | INT | SÍ | 0 | — | C | S009:935 |
| `ultima_planilla_id` | INT | SÍ | NULL | — | C | S009:935 |
| `fecha_actualizacion` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:935 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:935 |
| `updated_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:935 |
| `planilla_id` | INT | NO | — | — | C | S060:72, S159:72 |
| `concepto_id` | INT | NO | — | — | C | S060:72, S159:72 |
| `periodo_acumulado` | VARCHAR(20) | NO | — | — | C | S060:72, S159:72 |
| `monto_planilla` | DECIMAL(15,4) | NO | 0.0000 | — | C | S060:72, S159:72 |
| `monto_acumulado_anterior` | DECIMAL(15,4) | NO | 0.0000 | — | C | S060:72, S159:72 |
| `monto_acumulado_actual` | DECIMAL(15,4) | NO | 0.0000 | — | C | S060:72, S159:72 |
| `dias_trabajados` | INT | NO | 0 | — | C | S060:72, S159:72 |
| `fecha_planilla` | DATE | NO | — | — | C | S060:72, S159:72 |
| `observaciones` | TEXT | SÍ | — | — | C | S060:72, S159:72 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S060:72, S141:14, S159:72, S196:14, S207:7 |
| `id` | INT(11) | NO | — | AI | C | S141:14, S196:14 |
| `empleado_id` | INT(11) | NO | — | — | C | S141:14, S196:14 |
| `tipo_acumulado_id` | INT(11) | NO | — | — | C | S141:14, S196:14 |
| `total_acumulado` | DECIMAL(10,2) | NO | 0.00 | — | C | S141:14, S196:14 |
| `total_conceptos_incluidos` | INT(11) | ? | 0 | — | C | S141:14, S196:14 |
| `fecha_ultimo_calculo` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S141:14, S196:14 |
| `ultima_planilla_id` | INT(11) | SÍ | — | — | C | S141:14, S196:14 |
| `activo` | TINYINT(1) | ? | 1 | — | C | S141:14, S196:14 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S141:14, S196:14, S207:7 |
| `total_acumulado` | DECIMAL(10,2) | ? | 0.00 | — | C | S207:7 |
| `total_conceptos_incluidos` | INT | ? | 0 | — | C | S207:7 |
| `ultima_planilla_id` | INT | SÍ | — | — | C | S207:7 |
| `fecha_actualizacion` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S207:7 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:935, S060:72, S141:14, S159:72, S196:14, S207:7 |
| IX | idx_empleado_tipo | `empleado_id,tipo_acumulado_id` | S009:935, S207:7 |
| IX | idx_periodo | `periodo_inicio,periodo_fin` | S009:935, S141:14, S196:14, S207:7 |
| IX | tipo_acumulado_id | `tipo_acumulado_id` | S009:935 |
| IX | ultima_planilla_id | `ultima_planilla_id` | S009:935 |
| IX | idx_empleado | `empleado_id` | S060:72, S159:72 |
| IX | idx_planilla | `planilla_id` | S060:72, S159:72 |
| IX | idx_tipo_acumulado | `tipo_acumulado_id` | S060:72, S159:72 |
| IX | idx_concepto | `concepto_id` | S060:72, S159:72 |
| IX | idx_periodo | `periodo_acumulado` | S060:72, S159:72 |
| IX | idx_fecha_planilla | `fecha_planilla` | S060:72, S159:72 |
| IX | idx_empleado_tipo_periodo | `empleado_id,tipo_acumulado_id,periodo_acumulado` | S060:72, S159:72 |
| UQ | uk_empleado_planilla_tipo_concepto | `empleado_id,planilla_id,tipo_acumulado_id,concepto_id` | S060:72, S159:72 |
| IX | idx_empleado_periodo_tipo | `empleado_id,periodo_acumulado,tipo_acumulado_id` | S060:167, S159:167 |
| UQ | unique_empleado_tipo_periodo | `empleado_id,tipo_acumulado_id,periodo_inicio,periodo_fin` | S141:14, S196:14 |
| IX | idx_empleado_id | `empleado_id` | S141:14, S196:14 |
| IX | idx_tipo_acumulado_id | `tipo_acumulado_id` | S141:14, S196:14 |
| IX | idx_ultima_planilla | `ultima_planilla_id` | S141:14, S196:14 |

### planillas_acumulados_consolidados

Consolidación alternativa. Empresa · Acumulados · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S009:1538, S060:47, S159:47) · CREATE · ?/?/? (S207:27)
- ALTER · ?
- Evidencia PHP · P259:2905, P342:818, P342:1264, P342:1273
- Dependencias FK · planilla_id → planilla_cabecera.id, tipo_acumulado_id → tipos_acumulados.id, empleado_id → employees.id, concepto_id → concepto.id, planilla_id → planillas.id, concepto_id → conceptos.id, concepto_id → concepts.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:1538, S060:47, S159:47, S207:27 |
| `planilla_id` | INT | NO | — | — | C | S009:1538, S060:47, S159:47, S207:27 |
| `tipo_acumulado_id` | INT | NO | — | — | C | S009:1538, S060:47, S159:47, S207:27 |
| `empleado_id` | INT | NO | — | — | C | S009:1538, S207:27 |
| `concepto_id` | INT | NO | — | — | C | S009:1538, S060:47, S159:47, S207:27 |
| `monto_concepto` | DECIMAL(10,2) | NO | — | — | C | S009:1538, S207:27 |
| `factor_acumulacion` | DECIMAL(8,4) | SÍ | 1.0000 | — | C | S009:1538 |
| `monto_acumulado` | DECIMAL(10,2) | NO | — | — | C | S009:1538, S207:27 |
| `periodo_inicio` | DATE | NO | — | — | C | S009:1538, S207:27 |
| `periodo_fin` | DATE | NO | — | — | C | S009:1538, S207:27 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:1538 |
| `periodo_acumulado` | VARCHAR(20) | NO | — | — | C | S060:47, S159:47 |
| `total_empleados` | INT | NO | 0 | — | C | S060:47, S159:47 |
| `monto_total` | DECIMAL(15,4) | NO | 0.0000 | — | C | S060:47, S159:47 |
| `monto_promedio` | DECIMAL(15,4) | NO | 0.0000 | — | C | S060:47, S159:47 |
| `fecha_cierre` | TIMESTAMP | NO | — | — | C | S060:47, S159:47 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S060:47, S159:47, S207:27 |
| `factor_acumulacion` | DECIMAL(8,4) | ? | 1.0000 | — | C | S207:27 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:1538, S060:47, S159:47, S207:27 |
| IX | idx_planilla | `planilla_id` | S009:1538, S060:47, S159:47, S207:27 |
| IX | idx_empleado_tipo | `empleado_id,tipo_acumulado_id` | S009:1538, S207:27 |
| IX | tipo_acumulado_id | `tipo_acumulado_id` | S009:1538 |
| IX | concepto_id | `concepto_id` | S009:1538 |
| IX | idx_tipo_acumulado | `tipo_acumulado_id` | S060:47, S159:47 |
| IX | idx_concepto | `concepto_id` | S060:47, S159:47 |
| IX | idx_periodo | `periodo_acumulado` | S060:47, S159:47 |
| IX | idx_fecha_cierre | `fecha_cierre` | S060:47, S159:47 |
| UQ | uk_planilla_tipo_concepto | `planilla_id,tipo_acumulado_id,concepto_id` | S060:47, S159:47 |
| IX | idx_consolidado_periodo_tipo | `periodo_acumulado,tipo_acumulado_id` | S060:168, S159:168 |

### tipos_acumulados

Clasificación de acumulación. Empresa · Acumulados · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S009:1826, S140:14, S153:63, S195:14, P562:63) · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S060:9, S159:9)
- ALTER · S140:43, S140:56, S140:69, S140:82, S195:43, S195:56, S195:69, S195:82
- Evidencia PHP · P218:221, P218:373, P218:1069, P218:1334, P218:1448 y 22 más
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:1826, S060:9, S153:63, S159:9, P562:63 |
| `codigo` | VARCHAR(50) | NO | — | — | C | S009:1826, S153:63, P562:63 |
| `descripcion` | VARCHAR(200) | NO | — | — | C | S009:1826, S153:63, P562:63 |
| `periodicidad` | ENUM(…) | NO | reservado | — | C | S009:1826, S060:9, S140:14, S153:63, S159:9, S195:14, P562:63 |
| `reinicia_automaticamente` | TINYINT(1) | NO | 1 | — | C | S009:1826, S060:9, S140:14, S153:63, S159:9, S195:14, P562:63 |
| `activo` | TINYINT(1) | NO | 1 | — | C | S009:1826, S060:9, S140:14, S153:63, S159:9, S195:14, P562:63 |
| `observaciones` | TEXT | SÍ | — | — | C | S009:1826, S153:63, P562:63 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:1826 |
| `updated_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:1826 |
| `fecha_inicio_periodo` | DATE | SÍ | NULL | — | C | S009:1826 |
| `fecha_fin_periodo` | DATE | SÍ | NULL | — | C | S009:1826 |
| `codigo` | VARCHAR(20) | NO | — | — | C | S060:9, S140:14, S159:9, S195:14 |
| `descripcion` | VARCHAR(100) | NO | — | — | C | S060:9, S140:14, S159:9, S195:14 |
| `fecha_inicio_periodo` | DATE | SÍ | — | — | C | S060:9, S159:9 |
| `fecha_fin_periodo` | DATE | SÍ | — | — | C | S060:9, S159:9 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S060:9, S153:63, S159:9, P562:63 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S060:9, S153:63, S159:9, P562:63 |
| `id` | INT(11) | NO | — | AI | C | S140:14, S195:14 |
| `fecha_inicio_periodo` | DATE | ? | NULL | — | C | S140:14, S195:14 |
| `fecha_fin_periodo` | DATE | ? | NULL | — | C | S140:14, S195:14 |
| `created_at` | TIMESTAMP | NO | current_timestamp() | — | C | S140:14, S195:14 |
| `updated_at` | TIMESTAMP | NO | current_timestamp() | — | C | S140:14, S195:14 |
| `fecha_inicio_periodo` | DATE | ? | NULL | — | A | S140:43, S195:43 |
| `fecha_fin_periodo` | DATE | ? | NULL | — | A | S140:56, S195:56 |
| `periodicidad` | ENUM(…) | NO | reservado | — | A | S140:69, S195:69 |
| `reinicia_automaticamente` | TINYINT(1) | NO | 1 | — | A | S140:82, S195:82 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:1826, S060:9, S140:14, S153:63, S159:9, S195:14, P562:63 |
| UQ | codigo | `codigo` | S009:1826 |
| IX | idx_codigo | `codigo` | S009:1826, S060:9, S153:63, S159:9, P562:63 |
| IX | idx_activo | `activo` | S009:1826, S060:9, S140:14, S153:63, S159:9, S195:14, P562:63 |
| UQ | — | `codigo` | S060:9, S153:63, S159:9, P562:63 |
| IX | idx_periodicidad | `periodicidad` | S060:9, S140:14, S159:9, S195:14 |
| UQ | unique_codigo | `codigo` | S140:14, S195:14 |

## Liquidaciones

### employee_terminations

Bajas y planilla vinculada. Empresa · Liquidaciones · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S009:994, S062:12, S168:12)
- ALTER · S046:12, S046:18, S046:25, S046:43, S059:9, S073:41, S173:13, S173:19, S173:26, S173:44, S174:10, S175:42
- Evidencia PHP · P240:987, P240:1161, P245:52, P245:278, P251:100 y 19 más
- Dependencias FK · approved_by → admin.id, cancelled_by → admin.id, employee_id → employees.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:994 |
| `employee_id` | INT | NO | — | — | C | S009:994 |
| `termination_date` | DATE | NO | — | — | C | S009:994, S062:12, S168:12 |
| `termination_type` | ENUM(…) | NO | — | — | C | S009:994, S062:12, S168:12 |
| `notice_period_days` | INT | SÍ | 30 | — | C | S009:994 |
| `reason` | TEXT | SÍ | — | — | C | S009:994 |
| `liquidation_payroll_id` | INT | SÍ | NULL | — | C | S009:994 |
| `years_worked` | DECIMAL(6,2) | NO | 0.00 | — | C | S009:994, S062:12, S168:12 |
| `months_worked_current_year` | INT | SÍ | 0 | — | C | S009:994 |
| `accumulated_vacations` | DECIMAL(8,2) | SÍ | 0.00 | — | C | S009:994 |
| `status` | ENUM(…) | SÍ | 'PENDIENTE' | — | C | S009:994 |
| `approved_by` | INT | SÍ | NULL | — | C | S009:994 |
| `approved_at` | TIMESTAMP | SÍ | NULL | — | C | S009:994, S062:12, S168:12 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:994 |
| `updated_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:994 |
| `cancelled_at` | TIMESTAMP | SÍ | NULL | — | C | S009:994 |
| `cancelled_by` | INT | SÍ | NULL | — | C | S009:994 |
| `cancel_reason` | TEXT | SÍ | — | — | C | S009:994 |
| `previous_status` | ENUM(…) | SÍ | NULL | — | C | S009:994 |
| `needs_recalculation` | TINYINT(1) | SÍ | 0 | — | C | S009:994 |
| `status` | ENUM(…) | ? | reservado | — | A | S046:12, S173:13 |
| `cancelled_at` | TIMESTAMP | SÍ | — | — | A | S046:18, S173:19 |
| `cancelled_by` | INT(11) | SÍ | — | — | A | S046:18, S173:19 |
| `cancel_reason` | TEXT | SÍ | — | — | A | S046:18, S173:19 |
| `previous_status` | ENUM(…) | SÍ | — | — | A | S046:18, S173:19 |
| `id` | INT(11) | NO | — | AI | C | S062:12, S168:12 |
| `employee_id` | INT(11) | NO | — | — | C | S062:12, S168:12 |
| `notice_period_days` | INT(11) | ? | 30 | — | C | S062:12, S168:12 |
| `reason` | TEXT | ? | NULL | — | C | S062:12, S168:12 |
| `liquidation_payroll_id` | INT(11) | ? | NULL | — | C | S062:12, S168:12 |
| `months_worked_current_year` | INT(11) | ? | 0 | — | C | S062:12, S168:12 |
| `accumulated_vacations` | DECIMAL(8,2) | ? | 0.00 | — | C | S062:12, S168:12 |
| `status` | ENUM(…) | ? | 'PENDIENTE' | — | C | S062:12, S168:12 |
| `approved_by` | INT(11) | ? | NULL | — | C | S062:12, S168:12 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S062:12, S168:12 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S062:12, S168:12 |
| `needs_recalculation` | TINYINT(1) | ? | 0 | — | A | S073:41, S175:42 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:994, S062:12, S168:12 |
| IX | fk_termination_employee | `employee_id` | S009:994, S062:12, S168:12 |
| IX | fk_termination_payroll | `liquidation_payroll_id` | S009:994, S062:12, S168:12 |
| IX | fk_termination_approved_by | `approved_by` | S009:994, S062:12, S168:12 |
| IX | idx_terminations_date | `termination_date` | S009:994, S062:130, S168:130 |
| IX | idx_terminations_status | `status` | S009:994, S062:131, S168:131 |
| IX | idx_terminations_cancelled | `status,cancelled_at` | S009:994, S046:32, S059:16, S173:33, S174:17 |
| IX | idx_terminations_cancelled_by | `cancelled_by,cancelled_at` | S009:994, S046:33, S059:17, S173:34, S174:18 |
| IX | idx_terminations_recalc | `needs_recalculation,status` | S009:994, S073:45, S175:46 |

### liquidation_calculations

Conceptos de liquidación. Empresa · Liquidaciones · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S009:1158, S062:37, S168:37)
- ALTER · S073:12, S073:16, S175:13, S175:17
- Evidencia PHP · P251:630, P251:771, P251:776, P252:34, P320:547
- Dependencias FK · concept_id → concepto.id, termination_id → employee_terminations.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:1158 |
| `termination_id` | INT | NO | — | — | C | S009:1158 |
| `concept_id` | INT | SÍ | NULL | — | C | S009:1158 |
| `concept_code` | VARCHAR(50) | NO | — | — | C | S009:1158, S062:37, S168:37 |
| `concept_description` | VARCHAR(200) | NO | — | — | C | S009:1158, S062:37, S168:37 |
| `calculation_base` | DECIMAL(12,2) | NO | 0.00 | — | C | S009:1158, S062:37, S168:37 |
| `years_worked` | DECIMAL(6,2) | NO | 0.00 | — | C | S009:1158, S062:37, S168:37 |
| `weeks_entitled` | DECIMAL(6,2) | NO | 0.00 | — | C | S009:1158, S062:37, S168:37 |
| `days_entitled` | DECIMAL(6,2) | NO | 0.00 | — | C | S009:1158, S062:37, S168:37 |
| `calculated_amount` | DECIMAL(12,2) | NO | 0.00 | — | C | S009:1158, S062:37, S168:37 |
| `formula_used` | TEXT | SÍ | — | — | C | S009:1158 |
| `notes` | TEXT | SÍ | — | — | C | S009:1158 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:1158 |
| `updated_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:1158 |
| `id` | INT(11) | NO | — | AI | C | S062:37, S168:37 |
| `termination_id` | INT(11) | NO | — | — | C | S062:37, S168:37 |
| `formula_used` | TEXT | ? | NULL | — | C | S062:37, S168:37 |
| `notes` | TEXT | ? | NULL | — | C | S062:37, S168:37 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S062:37, S168:37 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S062:37, S168:37 |
| `concept_id` | INT(11) | SÍ | — | — | A | S073:12, S175:13 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:1158, S062:37, S168:37 |
| IX | fk_liquidation_termination | `termination_id` | S009:1158, S062:37, S168:37 |
| IX | idx_calculations_concept | `concept_code` | S009:1158, S062:132, S168:132 |
| IX | idx_liquidation_calc_concept | `concept_id` | S009:1158, S073:23, S175:24 |
| IX | idx_liquidation_calc_termination_concept | `termination_id,concept_id` | S009:1158, S073:24, S175:25 |

### liquidation_config

Reglas configurables. Empresa · Liquidaciones · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S009:1186, S062:101, S168:101)
- ALTER · ?
- Evidencia PHP · ?
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:1186 |
| `parameter_name` | VARCHAR(100) | NO | — | — | C | S009:1186, S062:101, S168:101 |
| `parameter_value` | TEXT | NO | — | — | C | S009:1186, S062:101, S168:101 |
| `description` | TEXT | SÍ | — | — | C | S009:1186 |
| `data_type` | ENUM(…) | SÍ | reservado | — | C | S009:1186 |
| `category` | VARCHAR(50) | SÍ | reservado | — | C | S009:1186 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:1186 |
| `updated_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:1186 |
| `id` | INT(11) | NO | — | AI | C | S062:101, S168:101 |
| `description` | TEXT | ? | NULL | — | C | S062:101, S168:101 |
| `data_type` | ENUM(…) | ? | reservado | — | C | S062:101, S168:101 |
| `category` | VARCHAR(50) | ? | reservado | — | C | S062:101, S168:101 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S062:101, S168:101 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S062:101, S168:101 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:1186, S062:101, S168:101 |
| UQ | unique_parameter | `parameter_name` | S009:1186, S062:101, S168:101 |

### liquidation_history

Historial de liquidación. Empresa · Liquidaciones · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_general_ci (S009:1214, S062:84, S168:84)
- ALTER · ?
- Evidencia PHP · P251:823
- Dependencias FK · termination_id → employee_terminations.id, user_id → admin.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:1214 |
| `termination_id` | INT | NO | — | — | C | S009:1214 |
| `action` | VARCHAR(50) | NO | — | — | C | S009:1214, S062:84, S168:84 |
| `description` | TEXT | NO | — | — | C | S009:1214, S062:84, S168:84 |
| `user_id` | INT | NO | — | — | C | S009:1214 |
| `ip_address` | VARCHAR(45) | SÍ | NULL | — | C | S009:1214 |
| `user_agent` | TEXT | SÍ | — | — | C | S009:1214 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:1214 |
| `id` | INT(11) | NO | — | AI | C | S062:84, S168:84 |
| `termination_id` | INT(11) | NO | — | — | C | S062:84, S168:84 |
| `user_id` | INT(11) | NO | — | — | C | S062:84, S168:84 |
| `ip_address` | VARCHAR(45) | ? | NULL | — | C | S062:84, S168:84 |
| `user_agent` | TEXT | ? | NULL | — | C | S062:84, S168:84 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S062:84, S168:84 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:1214, S062:84, S168:84 |
| IX | fk_history_termination | `termination_id` | S009:1214, S062:84, S168:84 |
| IX | fk_history_user | `user_id` | S009:1214, S062:84, S168:84 |

## Vacaciones

### vacation_annual_balances

Saldos anuales. Empresa · Vacaciones · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S009:1876, S180:39)
- ALTER · ?
- Evidencia PHP · P256:224, P270:1607, P270:1659, P387:24, P387:48 y 8 más
- Dependencias FK · employee_id → employees.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:1876, S180:39 |
| `employee_id` | INT | NO | — | — | C | S009:1876, S180:39 |
| `year` | INT | NO | — | — | C | S009:1876, S180:39 |
| `dias_vacaciones_anuales` | INT | SÍ | 30 | — | C | S009:1876 |
| `dias_pagados_year` | DECIMAL(6,2) | SÍ | 0.00 | — | C | S009:1876 |
| `dias_disfrutados_year` | DECIMAL(6,2) | SÍ | 0.00 | — | C | S009:1876 |
| `saldo_disponible_year` | DECIMAL(6,2) | SÍ | 30.00 | — | C | S009:1876 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:1876 |
| `updated_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:1876 |
| `dias_vacaciones_anuales` | INT | ? | 30 | — | C | S180:39 |
| `dias_pagados_year` | DECIMAL(6,2) | ? | 0.00 | — | C | S180:39 |
| `dias_disfrutados_year` | DECIMAL(6,2) | ? | 0.00 | — | C | S180:39 |
| `saldo_disponible_year` | DECIMAL(6,2) | ? | 30.00 | — | C | S180:39 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S180:39 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S180:39 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:1876, S180:39 |
| UQ | unique_employee_year | `employee_id,year` | S009:1876, S180:39 |
| IX | idx_vab_employee | `employee_id` | S009:1876, S180:39 |
| IX | idx_vab_year | `year` | S009:1876, S180:39 |
| IX | idx_vab_saldo | `saldo_disponible_year` | S009:1876, S180:39 |
| IX | idx_vab_employee_year_saldo | `employee_id,year,saldo_disponible_year` | S009:1876, S180:83 |

### vacation_balances

Saldos alternativos. Empresa · Vacaciones · Alternativa o histórica · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S063:104, S171:104)
- ALTER · ?
- Evidencia PHP · P385:954, P385:1177
- Dependencias FK · employee_id → employees.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT(11) | NO | — | AI | C | S063:104, S171:104 |
| `employee_id` | INT(11) | NO | — | — | C | S063:104, S171:104 |
| `year` | INT(11) | NO | — | — | C | S063:104, S171:104 |
| `days_earned` | DECIMAL(6,2) | NO | 0.00 | — | C | S063:104, S171:104 |
| `days_taken` | DECIMAL(6,2) | NO | 0.00 | — | C | S063:104, S171:104 |
| `days_compensated` | DECIMAL(6,2) | NO | 0.00 | — | C | S063:104, S171:104 |
| `days_accumulated_previous` | DECIMAL(6,2) | NO | 0.00 | — | C | S063:104, S171:104 |
| `current_balance` | DECIMAL(6,2) | ? | — | — | C | S063:104, S171:104 |
| `last_calculation_date` | DATE | ? | NULL | — | C | S063:104, S171:104 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S063:104, S171:104 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S063:104, S171:104 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S063:104, S171:104 |
| UQ | unique_employee_year | `employee_id,year` | S063:104, S171:104 |
| IX | idx_balance_year | `year` | S063:104, S171:104 |
| IX | idx_balance_employee | `employee_id` | S063:104, S171:104 |
| IX | idx_balance_current | `employee_id,year,current_balance` | S063:159, S171:159 |

### vacation_calculations

Cálculos por solicitud. Empresa · Vacaciones · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S009:1899, S063:48, S171:48)
- ALTER · ?
- Evidencia PHP · P270:432, P270:809
- Dependencias FK · vacation_request_id → vacation_requests.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:1899 |
| `vacation_request_id` | INT | NO | — | — | C | S009:1899 |
| `calculation_type` | VARCHAR(50) | NO | — | — | C | S009:1899, S063:48, S171:48 |
| `calculation_base` | DECIMAL(12,2) | NO | — | — | C | S009:1899, S063:48, S171:48 |
| `days_calculated` | DECIMAL(6,2) | NO | — | — | C | S009:1899, S063:48, S171:48 |
| `amount_calculated` | DECIMAL(12,2) | NO | 0.00 | — | C | S009:1899, S063:48, S171:48 |
| `formula_used` | TEXT | SÍ | — | — | C | S009:1899 |
| `period_start` | DATE | SÍ | NULL | — | C | S009:1899 |
| `period_end` | DATE | SÍ | NULL | — | C | S009:1899 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:1899 |
| `id` | INT(11) | NO | — | AI | C | S063:48, S171:48 |
| `vacation_request_id` | INT(11) | NO | — | — | C | S063:48, S171:48 |
| `formula_used` | TEXT | ? | — | — | C | S063:48, S171:48 |
| `period_start` | DATE | ? | NULL | — | C | S063:48, S171:48 |
| `period_end` | DATE | ? | NULL | — | C | S063:48, S171:48 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S063:48, S171:48 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:1899, S063:48, S171:48 |
| IX | fk_calc_vacation_request | `vacation_request_id` | S009:1899, S063:48, S171:48 |
| IX | idx_calc_type | `calculation_type` | S009:1899, S063:48, S171:48 |

### vacation_calendar

Calendario vacacional. Empresa · Vacaciones · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S009:1920, S063:67, S171:67)
- ALTER · ?
- Evidencia PHP · P385:1080
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:1920 |
| `date` | DATE | NO | — | — | C | S009:1920, S063:67, S171:67 |
| `day_type` | ENUM(…) | NO | — | — | C | S009:1920, S063:67, S171:67 |
| `description` | VARCHAR(255) | NO | — | — | C | S009:1920, S063:67, S171:67 |
| `is_recurring` | TINYINT(1) | SÍ | 0 | — | C | S009:1920 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:1920 |
| `id` | INT(11) | NO | — | AI | C | S063:67, S171:67 |
| `is_recurring` | TINYINT(1) | ? | 0 | — | C | S063:67, S171:67 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S063:67, S171:67 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:1920, S063:67, S171:67 |
| UQ | unique_calendar_date | `date` | S009:1920, S063:67, S171:67 |
| IX | idx_calendar_date | `date` | S009:1920, S063:67, S171:67 |
| IX | idx_calendar_type | `day_type` | S009:1920, S063:67, S171:67 |

### vacation_general_totals

Totales generales. Empresa · Vacaciones · Alternativa o histórica · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S180:60)
- ALTER · ?
- Evidencia PHP · ?
- Dependencias FK · employee_id → employees.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S180:60 |
| `employee_id` | INT | NO | — | — | C | S180:60 |
| `total_dias_pagados` | DECIMAL(8,2) | ? | 0.00 | — | C | S180:60 |
| `total_dias_disfrutados` | DECIMAL(8,2) | ? | 0.00 | — | C | S180:60 |
| `total_saldo_acumulado` | DECIMAL(8,2) | ? | 0.00 | — | C | S180:60 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S180:60 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S180:60 |
| UQ | — | `employee_id` | S180:60 |
| IX | idx_vgt_employee | `employee_id` | S180:60 |
| IX | idx_vgt_saldo | `total_saldo_acumulado` | S180:60 |

### vacation_policies

Políticas. Empresa · Vacaciones · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S009:1941, S063:82, S171:82)
- ALTER · ?
- Evidencia PHP · ?
- Dependencias FK · ?

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:1941 |
| `policy_name` | VARCHAR(100) | NO | — | — | C | S009:1941, S063:82, S171:82 |
| `description` | TEXT | SÍ | — | — | C | S009:1941 |
| `days_per_year` | INT | NO | 30 | — | C | S009:1941 |
| `minimum_months` | INT | NO | 11 | — | C | S009:1941 |
| `max_accumulated_days` | INT | SÍ | 60 | — | C | S009:1941 |
| `advance_notice_days` | INT | SÍ | 15 | — | C | S009:1941 |
| `min_consecutive_days` | INT | SÍ | 15 | — | C | S009:1941 |
| `allow_fractional_days` | TINYINT(1) | SÍ | 0 | — | C | S009:1941 |
| `compensation_allowed` | TINYINT(1) | SÍ | 1 | — | C | S009:1941 |
| `is_default` | TINYINT(1) | SÍ | 0 | — | C | S009:1941 |
| `active` | TINYINT(1) | SÍ | 1 | — | C | S009:1941 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:1941 |
| `updated_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:1941 |
| `id` | INT(11) | NO | — | AI | C | S063:82, S171:82 |
| `description` | TEXT | ? | — | — | C | S063:82, S171:82 |
| `days_per_year` | INT(11) | NO | 30 | — | C | S063:82, S171:82 |
| `minimum_months` | INT(11) | NO | 11 | — | C | S063:82, S171:82 |
| `max_accumulated_days` | INT(11) | ? | 60 | — | C | S063:82, S171:82 |
| `advance_notice_days` | INT(11) | ? | 15 | — | C | S063:82, S171:82 |
| `min_consecutive_days` | INT(11) | ? | 15 | — | C | S063:82, S171:82 |
| `allow_fractional_days` | TINYINT(1) | ? | 0 | — | C | S063:82, S171:82 |
| `compensation_allowed` | TINYINT(1) | ? | 1 | — | C | S063:82, S171:82 |
| `is_default` | TINYINT(1) | ? | 0 | — | C | S063:82, S171:82 |
| `active` | TINYINT(1) | ? | 1 | — | C | S063:82, S171:82 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S063:82, S171:82 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S063:82, S171:82 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:1941, S063:82, S171:82 |
| IX | idx_policy_default | `is_default` | S009:1941, S063:82, S171:82 |
| IX | idx_policy_active | `active` | S009:1941, S063:82, S171:82 |

### vacation_requests

Solicitudes y planilla vinculada. Empresa · Vacaciones · Instalador S009 · Criticidad crítica.

- Motor, charset e intercalación por definición · CREATE · InnoDB/utf8mb4/utf8mb4_unicode_ci (S009:1970, S063:11, S171:11)
- ALTER · S033:6, S033:16, S180:12, S180:16, S180:20, S180:24, S180:28, S180:32
- Evidencia PHP · P256:114, P270:50, P270:156, P270:235, P270:363 y 20 más
- Dependencias FK · payroll_id → planilla_cabecera.id, employee_id → employees.id, approved_by → admin.id

| Columna | Tipo | Admite NULL | Predeterminado | Extra | DDL | Fuente |
|---|---|---|---|---|---|---|
| `id` | INT | NO | — | AI | C | S009:1970 |
| `employee_id` | INT | NO | — | — | C | S009:1970 |
| `request_date` | DATE | NO | — | — | C | S009:1970, S063:11, S171:11 |
| `start_date` | DATE | NO | — | — | C | S009:1970, S063:11, S171:11 |
| `end_date` | DATE | NO | — | — | C | S009:1970, S063:11, S171:11 |
| `total_days` | INT | NO | — | — | C | S009:1970 |
| `business_days` | INT | NO | — | — | C | S009:1970 |
| `vacation_type` | ENUM(…) | NO | reservado | — | C | S009:1970, S063:11, S171:11 |
| `status` | ENUM(…) | SÍ | 'PENDING' | — | C | S009:1970 |
| `approved_by` | INT | SÍ | NULL | — | C | S009:1970 |
| `approved_at` | TIMESTAMP | SÍ | NULL | — | C | S009:1970, S063:11, S171:11 |
| `rejection_reason` | TEXT | SÍ | — | — | C | S009:1970 |
| `comments` | TEXT | SÍ | — | — | C | S009:1970 |
| `years_worked` | DECIMAL(6,2) | NO | 0.00 | — | C | S009:1970, S063:11, S171:11 |
| `months_worked_current_year` | INT | SÍ | 0 | — | C | S009:1970 |
| `accumulated_days` | DECIMAL(8,2) | SÍ | 0.00 | — | C | S009:1970 |
| `available_days` | DECIMAL(8,2) | SÍ | 0.00 | — | C | S009:1970 |
| `remaining_days` | DECIMAL(8,2) | SÍ | 0.00 | — | C | S009:1970 |
| `daily_salary` | DECIMAL(12,2) | SÍ | 0.00 | — | C | S009:1970 |
| `compensation_amount` | DECIMAL(12,2) | SÍ | 0.00 | — | C | S009:1970 |
| `payroll_id` | INT | SÍ | NULL | — | C | S009:1970 |
| `dias_vacaciones_anuales` | INT | SÍ | 30 | — | C | S009:1970 |
| `dias_solicitados_pagar` | INT | SÍ | 0 | — | C | S009:1970 |
| `dias_solicitados_disfrute` | INT | SÍ | 0 | — | C | S009:1970 |
| `ano_vacaciones` | INT | SÍ | NULL | — | C | S009:1970 |
| `periodo_vacaciones` | VARCHAR(50) | SÍ | NULL | — | C | S009:1970 |
| `dias_calculados_fechas` | INT | SÍ | 0 | — | C | S009:1970 |
| `created_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:1970 |
| `updated_at` | TIMESTAMP | SÍ | CURRENT_TIMESTAMP | — | C | S009:1970 |
| `payroll_id` | INT | SÍ | — | — | A | S033:6, S033:16 |
| `id` | INT(11) | NO | — | AI | C | S063:11, S171:11 |
| `employee_id` | INT(11) | NO | — | — | C | S063:11, S171:11 |
| `total_days` | INT(11) | NO | — | — | C | S063:11, S171:11 |
| `business_days` | INT(11) | NO | — | — | C | S063:11, S171:11 |
| `status` | ENUM(…) | ? | 'PENDING' | — | C | S063:11, S171:11 |
| `approved_by` | INT(11) | ? | NULL | — | C | S063:11, S171:11 |
| `rejection_reason` | TEXT | ? | NULL | — | C | S063:11, S171:11 |
| `comments` | TEXT | ? | NULL | — | C | S063:11, S171:11 |
| `months_worked_current_year` | INT(11) | ? | 0 | — | C | S063:11, S171:11 |
| `accumulated_days` | DECIMAL(8,2) | ? | 0.00 | — | C | S063:11, S171:11 |
| `available_days` | DECIMAL(8,2) | ? | 0.00 | — | C | S063:11, S171:11 |
| `remaining_days` | DECIMAL(8,2) | ? | 0.00 | — | C | S063:11, S171:11 |
| `daily_salary` | DECIMAL(12,2) | ? | 0.00 | — | C | S063:11, S171:11 |
| `compensation_amount` | DECIMAL(12,2) | ? | 0.00 | — | C | S063:11, S171:11 |
| `created_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S063:11, S171:11 |
| `updated_at` | TIMESTAMP | ? | CURRENT_TIMESTAMP | — | C | S063:11, S171:11 |
| `dias_vacaciones_anuales` | INT | ? | 30 | — | A | S180:12 |
| `dias_solicitados_pagar` | INT | ? | 0 | — | A | S180:16 |
| `dias_solicitados_disfrute` | INT | ? | 0 | — | A | S180:20 |
| `ano_vacaciones` | INT | ? | NULL | — | A | S180:24 |
| `periodo_vacaciones` | VARCHAR(50) | ? | NULL | — | A | S180:28 |
| `dias_calculados_fechas` | INT | ? | 0 | — | A | S180:32 |

| Clase | Nombre explícito | Columnas | Fuente |
|---|---|---|---|
| PK | — | `id` | S009:1970, S063:11, S171:11 |
| IX | fk_vacation_employee | `employee_id` | S009:1970, S063:11, S171:11 |
| IX | fk_vacation_approver | `approved_by` | S009:1970, S063:11, S171:11 |
| IX | idx_vacation_dates | `start_date,end_date` | S009:1970, S063:11, S171:11 |
| IX | idx_vacation_status | `status` | S009:1970, S063:11, S171:11 |
| IX | idx_vacation_employee_status | `employee_id,status` | S009:1970, S063:157, S171:157 |
| IX | idx_vacation_date_range | `start_date,end_date,status` | S009:1970, S063:158, S171:158 |
| IX | idx_vr_ano_periodo | `ano_vacaciones,periodo_vacaciones` | S009:1970, S180:78 |
| IX | idx_vr_employee_ano | `employee_id,ano_vacaciones,status` | S009:1970, S180:79 |
| IX | idx_vr_dias_calculados | `dias_calculados_fechas` | S009:1970, S180:80 |
| IX | idx_payroll_id | `payroll_id` | S009:1970, S033:6 |
