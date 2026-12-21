# INNOVA Planillas · Instrucciones para Codex CLI

## Rutas de trabajo en Windows

- **Único destino de escritura** `S:\chatgpt\innova-planillas`. Abre Codex aquí. Comprueba con `Get-Location` que estás en la carpeta correcta. Si el repositorio Git abarca la carpeta superior, detén los cambios hasta aislar el proyecto.
- **Origen PHP/MySQL de solo lectura** `S:\laragon60\www\planilla-innova`. No muevas archivos, no cambies su estado Git y no inicies servicios durante el inventario. Si la unidad S: o el origen no están disponibles, informa del bloqueo.
- El reproductor MIDI y los demás contenidos de `S:\chatgpt` quedan fuera del alcance. No explores carpetas vecinas ni escribas instrucciones o configuración en la carpeta superior.
- Durante M00.1, crea el inventario y actualiza las tareas únicamente en el destino. Si el origen carece de Git, registra esa circunstancia y analiza los archivos disponibles.

## Antes de editar

1. Lee las instrucciones aplicables al directorio de trabajo y revisa `git status --short`. Conserva los cambios ajenos. Si ya hay documentación con otra capitalización, integra el contenido y conserva el historial en una única ruta por documento.
2. Consulta [el plan](INNOVA-Planillas-Migracion.md) para el alcance técnico, [ROADMAP.md](ROADMAP.md) para las dependencias y [TODOS.md](TODOS.md) para el estado real. Busca también el inventario y las decisiones previas en `docs/migracion/`. Si falta el plan en la raíz, localízalo en la documentación existente.
3. Trabaja en el ID solicitado. Si el usuario pide continuar, retoma la tarea abierta o elige la primera pendiente habilitada. M01 y M02 pueden avanzar por separado tras M00. Indica qué verificarás antes de editar. Por defecto completa una tarea por sesión.
4. Responde en español. Distingue lo comprobado en el código, las propuestas y lo que aún necesita validación. Si una dependencia falta, registra el bloqueo concreto y evita suponer reglas salariales o estados de producción.

## Primera sesión · M00.1

Inspecciona el código local mediante lectura estática. No arranques PHP, instales dependencias, abras secretos, consultes bases de datos ni inicialices el nuevo sistema. Si falta el repositorio PHP, informa del bloqueo sin fabricar evidencia.

Para identificar el origen usa `git -C "S:\laragon60\www\planilla-innova" rev-parse --short HEAD` y `git -C "S:\laragon60\www\planilla-innova" ls-files -- "*.php" "*.sql" "composer.json"`. Limita el análisis a código y definiciones de esquema sin datos personales. No copies credenciales ni registros reales.

Crea o actualiza únicamente `docs/migracion/inventario.md` y la entrada M00.1 de TODOS.md. Incluye la revisión Git, la versión detectada, los procesos CLI y las pruebas localizadas. Para cálculo, cierre y reproceso, completa una fila por flujo.

| Operación | Ruta y controlador | Servicio o símbolo | Tablas y escrituras | Transacción y efectos externos | Prueba disponible | Duda |
|---|---|---|---|---|---|---|
| Cálculo | Por localizar | — | — | — | — | — |

Cita rutas relativas y símbolos. Identifica cada tramo que no puedas verificar. Durante esta tarea deja intactos ROADMAP.md, CHANGELOG.md y el código de la aplicación.

## Límites de la implementación

- Mantén el MVC PHP y MySQL operativos durante la transición. PHP es el único escritor de cada empresa hasta su corte. En comparaciones usa destinos aislados y dobles para correo, bancos, contabilidad y asistencia.
- Usa `backend/`, `frontend/`, `contracts/` y `tests/` directamente en el proyecto nuevo. Separa los módulos de negocio en Go de HTTP, SQL y trabajos de fondo. Mantén los cálculos reproducibles sin conexión a la base.
- Usa PostgreSQL, pgx, sqlc y migraciones Goose separadas para la base maestra y cada base de empresa. No edites migraciones ya aplicadas. Documenta reanudación y recuperación de cada carga.
- Resuelve la empresa desde la membresía autorizada. Revalida permisos en Go. Separa conexiones, trabajos, archivos y caché por empresa. Prueba dos empresas con el mismo ID de empleado.
- Usa React, TypeScript estricto y Vite. TanStack Router gestiona rutas, Query los datos remotos, Form las entradas y Table con Virtual la cuadrícula. Incluye empresa y filtros en las claves de Query. Cancela solicitudes al cambiar de empresa. Calcula totales completos en el servidor.
- Sigue la [matriz de vistas](ROADMAP.md#experiencia-de-usuario-de-innova-planillas-saas). Diseña una interfaz propia de INNOVA inspirada en patrones empresariales de SAP Fiori. Deja AdminLTE 3, jQuery y Bootstrap en el sistema heredado. Evalúa Tailwind CSS, shadcn/ui, Lucide y Recharts como candidatos. Usa TanStack Form como único gestor de formularios.
- Define variables de diseño para barra superior azul marino `#112C48`, fondo `#F3F6FA`, superficies blancas, texto `#182F48`, acción `#0866C3`, éxito `#087467` y atención `#994B04`. Usa espaciado de 4 y 8 px, cifras tabulares, moneda y período explícitos. Acompaña el color con texto.
- Mantén cálculos, permisos y totales completos en Go. Evita datos personales en URL. Separa la caché por empresa y, según corresponda, planilla, período, ejecución y filtros. Al cambiar de empresa resuelve ediciones pendientes, cancela consultas, limpia datos sensibles y selección y descarta respuestas tardías.
- Distingue carga, vacío, error recuperable, conflicto, solo lectura, acción sin permiso y función fuera del plan contratado. Mantén navegación por teclado y foco visible.
- E002 es la empresa principal y E001 otra instalación. Ninguna define valores universales. Expresa diferencias verificadas mediante configuración versionada con vigencia y auditoría. Evita condiciones por ID de empresa en componentes y lógica de dominio. Separa la administración comercial del acceso a nómina.
- Cambia primero el contrato OpenAPI o el SQL de origen y regenera el cliente o las consultas. Evita editar a mano archivos generados.
- Conserva importes como NUMERIC en PostgreSQL, decimales en Go y cadenas decimales en JSON. Documenta escala, vigencia y punto de redondeo. Compara por línea, concepto, empleado y período antes de sumar.
- Versiona entradas y reglas. Ante diferencias, conserva los valores originales, explica el origen y solicita validación funcional si cambia una regla. No ajustes pruebas para ocultar discrepancias.
- En el cierre, confirma resultados, acumulados, cuotas, auditoría y eventos pendientes en una transacción operativa. Comprueba concurrencia, interrupción y reintento sin duplicados.

## Verificación según el alcance

Usa datos sintéticos o anonimizados. Mantén fuera de Git archivos reales de nómina, secretos, respaldos y comprobantes. Comprueba que las pruebas de integración apuntan a bases desechables.

| Cambio | Comprobación |
|---|---|
| Documentación | Revisar enlaces, IDs y dependencias. Ejecutar `git diff --check` y revisar también archivos nuevos |
| Go desde backend | `go build ./...`, `go vet ./...`, `go test ./...` y `go test -race ./...` en entorno compatible |
| React desde frontend | Con lockfile y scripts definidos, ejecutar `npm ci`, `npm run typecheck`, `npm run lint`, `npm run test:ci`, `npm run build` y `npm run test:e2e` |
| Migración | Probar base vacía, actualización de copia, segunda carga, reanudación y conciliación |
| Nómina | Ejecutar casos afectados del apartado 5 del plan y comprobar discrepancias y duplicados |

Adapta los comandos a los scripts comprobados en el proyecto. Identifica qué no se ejecutó y por qué. No marques una prueba omitida como satisfactoria.

## Cierre de sesión

- Revisa el diff y los archivos nuevos. Actualiza el estado y la evidencia del ID trabajado en TODOS.md. Cambia ROADMAP.md solo cuando cambien el alcance, las dependencias o los criterios.
- Registra en [CHANGELOG.md](CHANGELOG.md) únicamente cambios entregados y verificables. Agrupa cambios aún no publicados bajo «Sin publicar». Conserva versiones y fechas existentes.
- Comunica ID, archivos, comandos, resultados, dudas, forma de revertir y próximo ID habilitado. Una sesión local no autoriza pagos, envíos reales, despliegues ni cambios de producción.
- En M09 respeta la decisión de nómina y operaciones. Tras nuevas escrituras en Go, concilia movimientos y acuses antes de cualquier retorno a PHP. Sigue el apartado 7 del plan.