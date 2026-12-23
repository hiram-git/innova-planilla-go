# M00.2-C · Arquitectura multiempresa

[Índice](README.md) · [Siguiente · Responsabilidades](08-responsabilidades-aplicacion.md)

## C.7 · D08 y D10 · riesgo C

[Resolución A](../01-arquitectura-bd.md) · [MASTER B](../validacion/02-estructura-master.md) · [Personalizaciones B13 y B16](../validacion/08-personalizaciones-empresariales.md). Confianza alta en rutas, baja en permisos efectivos.

```mermaid
flowchart LR
  U[Usuario o trabajo] --> G[Go autoriza operación]
  G --> M[(MASTER independiente)]
  M -->|Membresía y versión| G
  G -->|Pool autorizado A| A[(Base TENANT A)]
  G -->|Pool autorizado B| B[(Base TENANT B)]
  G -->|Alta validada| C[(Base TENANT C)]
  GM[Goose MASTER] --> M
  GT[Goose TENANT] --> A
  GT --> B
  GT --> C
```

| Evidencia | Exposición actual | Control candidato y diferencia | Prueba |
|---|---|---|---|
| P295:61–149 y MASTER | Selección activa y slug sin unicidad acreditada como identidad, membresía central sin demostrar | Identidad interna estable y membresía activa por actor. Denegar selección ambigua, revocada o sin catálogo | T36 |
| P567:117–156 | Recorrido de activas con reserva | Trabajo con ámbito obligatorio y reautorización antes de escribir, sin empresa por defecto | T35 T36 |
| P355:187,707 y CLI | Alta y migración por rutas distintas | Catálogo en MASTER con estado de provisión y versión observada por base, habilitar al validar | T32 |
| B03, B04, B11, B17 | Predeterminados, jornada, saldos y campos dispares | Mismo esquema TENANT, políticas y capacidades independientes con historial | T31 T37 |

MASTER mantiene membresía, plan, enrutamiento y estado de provisión. Administración comercial sin acceso implícito a nómina. Cada TENANT mantiene permisos operativos, expedientes, resultados, reglas, reportes y auditoría. Revalidar en Go plan, permiso y empresa para cada operación. Roles de conexión limitados por base, pools pgx separados y acotados, verificar destino al adquirir conexión. Nunca aceptar DSN del cliente. Sin FK ni commit distribuido entre bases. Sincronizar cambios administrativos por eventos versionados y suspender si no se puede confirmar acceso.

Al cambiar empresa resolver ediciones, cancelar consultas, limpiar caché sensible y selección, descartar respuestas viejas por generación de sesión. Incluir empresa, período, planilla, ejecución y filtros en claves. Separar rutas de archivo y autorizaciones de descarga. Revalidar exportaciones pendientes antes de entregar.

## Alta hipotética E003

Provisionar base vacía con la misma versión Goose TENANT, asociar membresías y cargar un perfil aprobado con vigencia, turnos, catálogo de equivalencias, fórmula y plantilla. Simular dos períodos con cambio de política y repetir el primero con su versión original. Validar empleado homónimo en otra base y deshabilitar capacidades sin dependencias. Activar solo tras conciliación. Ninguna rama por ID. Si una necesidad excede el lenguaje de reglas, evaluar una extensión común antes de habilitarla. E002 es principal y E001 conserva sus particularidades.
