# Arquitectura multiempresa

[Índice](README.md) · [Maestra](02-base-maestra.md) · [Empresa](03-base-empresa.md) · [Fuentes](06-migraciones.md)

## Qué resuelve cada conexión

```mermaid
flowchart TD
  A[Acceso web] --> R[TenantResolver]
  R --> M[MasterDatabase]
  M --> T[tenants activos]
  T --> D[Database y PDO MySQL]
  R -->|Sin empresa resuelta| B[Configuración predeterminada]
  B --> D
  W[WizardController] --> WM[WizardModel]
  WM --> M
  WM --> S[Conexión de instalación por empresa]
  S --> I[SqlImporter]
  H[Proceso de asistencia] --> M
  H -->|Reinicia contexto por base| D
  C[CLI de migración] --> M
  C --> Y[TenantMigrationSystem y PDO propio]
  Y --> I
```

El gráfico resume dependencias lógicas. La CLI construye su propio PDO maestro a partir de la configuración compartida. El diagrama no presupone un servidor físico común.

| Paso | Evidencia estática | Implicación a validar |
|---|---|---|
| Inicio web | `app/Controllers/Admin.php:43–51,95–101,149–159` resuelve por sesión o código y reinicia Database | Verificar cambio de empresa y autorización de la membresía antes de usar la conexión |
| Resolución | `app/Core/TenantResolver.php:26–51,61–108,118–149` prueba primero el selector de petición y luego la sesión. loadTenant consulta db_name activo. resolveByCompanyCode usa licencia, RUC, ID o slug | Una empresa activa no demuestra que el usuario tenga acceso |
| Predeterminada | TenantResolver:123–125,198–205 trata especialmente la base predeterminada y devuelve la configurada o un nombre de reserva. `app/Core/Database.php:13–54` usa configuración MySQL alternativa si no hay tenant | Comprobar si se permite atender la petición sin empresa reconocida |
| Conexión | TenantResolver:213–242 prepara configuración y puede aplicar opciones de empresa. Database:76–92 conserva una instancia y resetInstance descarta la referencia estática | No se acreditó revocación de objetos PDO ya entregados |
| MVC | `app/Core/Model.php:13–15` conserva Database, `app/Core/Controller.php:15–20` entrega PDO. `app/Models/PayrollAccumulationsProcessor.php:19–21` obtiene la conexión del singleton | Compartir transacción depende de conservar la misma conexión |
| Asistencia | `scripts/cron/process_attendance_pipeline.php:119–156,217,290` limpia el selector, reinicia Database, establece sesión, recorre db_name activos y agrega una base de reserva incluso con resultados. Elimina duplicados antes del bucle | Verificar lista permitida, aislamiento entre iteraciones y qué ocurre si falla la maestra |
| Administración | `bin/migrate-tenants.php:49–55,95–130` crea conexión maestra. `app/Core/TenantMigrationSystem.php:493–521` abre PDO MySQL por empresa | Comparar campos, estado, puerto y selección con el asistente y el proceso de asistencia |

## Alta de una empresa

1. `app/Controllers/WizardController.php:31,208,267–329,350,402` utiliza Database para su transacción. `app/Models/WizardModel.php:14–21,102–131` obtiene otra conexión desde MasterDatabase, verifica existencia y registra la empresa en tenants.
2. WizardModel:178–201 genera el nombre lógico, solicita creación de base con utf8mb4 y utf8mb4_unicode_ci a través de la maestra y crea un PDO MySQL de instalación (700–707). La sentencia contiene sintaxis específica de MySQL. Que la conexión maestra admita dos motores no acredita que ambos soporten esta secuencia.
3. WizardModel:190–264 importa estructura, procedimientos y disparadores de `database/install/`. Después procesa relaciones iniciales de conceptos y migraciones de empresa. La [secuencia de migraciones](06-migraciones.md) documenta omisiones, errores y orden.
4. WizardModel:524–638,675 registra configuración en companies, crea el administrador y actualiza la referencia maestra. `app/Config/WizardConfig.php:37–72,106–165` enumera configuración inicial de moneda, tipos, frecuencias, situaciones y roles con permisos. Estas listas son expectativas del código. Su presencia no confirma carga efectiva.
5. **Riesgo inferido.** Una reversión de Database no deshace automáticamente el registro efectuado mediante MasterDatabase, la creación de la base ni escrituras del PDO de instalación. Antes de repetir una alta, cotejar estado maestro, existencia de estructura, versiones y marcadores de inicialización. No reimportar indiscriminadamente S009, que contiene DROP TABLE.

## Frontera de evidencia

No se consultaron archivos de conexión ni valores de entorno. Ningún nombre real de empresa o base es necesario aquí. La topología desplegada, el motor efectivo, la versión y las políticas de recuperación quedan pendientes de [M00.2-B](10-riesgos-bd.md).
