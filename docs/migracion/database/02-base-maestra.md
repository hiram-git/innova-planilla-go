# Base maestra y registros de migración

[README](README.md) · [06-migraciones](06-migraciones.md) · [10-riesgos-bd](10-riesgos-bd.md)

## Motor y selección

`app/Core/MasterDatabase.php:13–54` elige el controlador configurado. Contiene un valor de reserva MySQL y ramas DSN para PostgreSQL y MySQL. `bin/migrate-tenants.php:49–55` también distingue ambos. S074:3 usa tipos MySQL y WizardModel:187 usa creación de base propia de ese motor. **Motor desplegado pendiente de B.** Ni el nombre del directorio ni un valor predeterminado prueban el motor del servidor.

## Linajes y cambios

| Fuente | Estructura o cambio | Diferencia relevante |
|---|---|---|
| S074:3–24 | tenants con ID, slug, dominio, subdominio, estado, licencia y referencia de conexión | Inicialmente declara UNIQUE para slug, dominio y subdominio. No establece qué combinación se utiliza en cada instalación |
| S075:1–103 | Información de empresa, identificación fiscal, contacto administrativo e índices | Revisa unicidad de identificación. Se omiten todos los valores |
| S076 y S077:1–75 | Ajustes de licencia y control de sincronización | Separar actualización de valores del cambio estructural |
| S078:21,40 | Eliminación condicional del índice único de slug e índice ordinario posterior | TenantResolver:75 admite slug. Verificar si la resolución es unívoca |
| S079:22–158 | Amplía migrations_history con lote, duración, resultado, error, ejecutor, clase e índices | Está bajo master pero también hay creadores en PHP operando por conexión. Verificar dónde existe |
| S183:7,24,47,68 y S131 | multitenancy_companies, tenant_configurations, wizard_logs y tenant_metrics | Familia alternativa con vistas y triggers de actualización. No se presume equivalente a tenants ni retirada |

**Diferencia comprobada.** TenantResolver:133–134 y el proceso de asistencia:131 usan `db_name` y `ACTIVE`. TenantMigrationSystem:497–500 solicita `database_name` y `active`. S074 contiene `db_name`. El segundo nombre no figura en las variantes del diccionario para tenants. La intercalación puede influir en la comparación del estado. El manejador de errores de TenantMigrationSystem:505–507 puede devolver una lista vacía. Diferenciar ausencia real de empresas de una lectura fallida.

Las cinco tablas maestras candidatas se muestran junto a dos bitácoras de ubicación transversal pendiente. `schema_migrations` se trata aparte como registro por empresa. Los nombres de los campos sensibles se conservan exclusivamente como metadatos estructurales. Todos los valores reales quedan fuera del inventario.

| Tabla | Alcance propuesto | Uso | Evidencia |
|---|---|---|---|
| [tenants](04-diccionario-datos.md#tenants) | Maestra | Registro activo y conexión por empresa | S074:3 |
| [multitenancy_companies](04-diccionario-datos.md#multitenancy_companies) | Maestra | Registro alternativo de empresas | S131:7, S183:7 |
| [tenant_configurations](04-diccionario-datos.md#tenant_configurations) | Maestra | Configuración multitenant alternativa | S131:24, S183:24 |
| [tenant_metrics](04-diccionario-datos.md#tenant_metrics) | Maestra | Métricas de uso | S131:68, S183:68 |
| [wizard_logs](04-diccionario-datos.md#wizard_logs) | Maestra | Bitácora del asistente | S131:47, S183:47 |
| [migrations_history](04-diccionario-datos.md#migrations_history) | Transversal | Historial por archivo y lote | P547:230, P548:124, P549:95 |
| [migration_log](04-diccionario-datos.md#migration_log) | Transversal | Rastro auxiliar de cambios | S145:130, S148:16, S149:99, S150:38, S200:130, S203:16, S204:99, S205:38 |
