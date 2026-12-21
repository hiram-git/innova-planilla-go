# INNOVA Planillas | Plan de migración para Codex CLI

**Origen** PHP 8+ con MVC propio y MySQL 8 · **Destino** Go, PostgreSQL, React, TypeScript y TanStack  
**Estado inicial** Plan propuesto el 20 de diciembre de 2026. Pendiente de verificar el repositorio y los esquemas. Primera tarea disponible **M00.1**.

**Objetivo de salida.** Una empresa podrá calcular, revisar, cerrar y consultar una planilla en el sistema nuevo, reproducir sus comprobantes históricos y justificar cada monto. La migración se hará por empresa. Hasta el corte de cada una, PHP/MySQL seguirá siendo su único sistema de escritura operativa.

## 1. Cómo arrancar en Codex CLI

Abre PowerShell en `S:\chatgpt\innova-planillas`, ejecuta `codex` y pega el bloque siguiente. El código PHP se consulta en `S:\laragon60\www\planilla-innova`. Las rutas relativas de entrega parten del directorio nuevo.

### Primer encargo listo para copiar

```text
Lee INNOVA-Planillas-Migracion.md y las instrucciones AGENTS.md aplicables.
Ejecuta solo M00.1. Inspecciona en modo lectura el origen S:\laragon60\www\planilla-innova y revisa
el estado de Git. No ejecutes la aplicación ni te conectes a ninguna base.
Respeta los cambios existentes. No abras archivos con secretos ni datos reales.
Identifica las rutas de entrada y sigue el flujo de cálculo, cierre y reproceso
desde el controlador hasta las escrituras SQL y efectos externos.
Escribe solo dentro de S:\chatgpt\innova-planillas.
Crea o actualiza únicamente docs/migracion/inventario.md y la entrada M00.1
en el archivo de tareas existente. Si no existe, usa docs/migracion/TODOS.md.
Registra rutas, símbolos, evidencia, incertidumbres y pruebas disponibles.
Si falta el código fuente, reporta el bloqueo sin inventar un inventario.
Devuelve archivos modificados, comprobaciones, pendientes y siguiente tarea.
No implementes Go ni cambies PHP, esquemas o infraestructura en esta sesión.
```

### Encargo para sesiones posteriores

```text
Lee el plan de migración, AGENTS.md, el inventario y el registro de tareas.
Elige la primera tarea pendiente con dependencias cumplidas o la que indiqué.
Resume su alcance y criterio de aceptación. Ejecuta solo esa tarea en local,
incluye pruebas y revisa el diff. No hagas despliegues ni operaciones reales.
Registra evidencia, comandos, resultados y pendientes en el registro de tareas.
Marca completada solo si puedes demostrar su criterio. Si está bloqueada,
identifica el dato o decisión faltante. No alteres resultados esperados para
forzar coincidencias. Al terminar indica el siguiente ID disponible.
```

### Seguimiento sin duplicar documentación

- Conservar los nombres y mayúsculas existentes de `todos.md`, `roadmap.md`, `changelog.md`, `AGENTS.md` y `CLAUDE.md`. Compartir las reglas de negocio mediante referencias a una única fuente.
- Este plan define alcance y dependencias. El archivo de tareas registra el estado diario. El roadmap recoge hitos y el changelog solo cambios entregados. Mantener el histórico previo.
- Crear una rama por tarea cuando se inicie la implementación, por ejemplo `migration/M03-2-employees`. Evitar mezclar cambios funcionales y conversiones de datos.
- Trabajar con datos sintéticos o anonimizados. Mantener fuera de Git los volcados, archivos bancarios, identificadores personales, credenciales, documentos reales y registros con salarios.

| ID | Estado | Evidencia | Prueba y resultado | Bloqueo o siguiente paso |
|---|---|---|---|---|
| M00.1 | Pendiente | — | Sin ejecutar | Localizar el repositorio actual |

Estados sugeridos: pendiente, en curso, bloqueada, en revisión y completada. Los ejemplos y rutas de este documento son propuestas hasta verificar el proyecto.

## 2. Decisiones de arquitectura

| Área | Decisión inicial | Cómo verificarla |
|---|---|---|
| Backend | Monolito modular en Go, HTTP con biblioteca estándar, procesos API y worker independientes | El motor calcula con datos en memoria sin HTTP ni PostgreSQL |
| Datos | PostgreSQL, pgx, sqlc y migraciones SQL versionadas con Goose | Crear una base vacía y actualizar una copia de la versión anterior |
| Empresas | Mantener una base maestra y una base operativa por empresa | Resolver la empresa desde la membresía autorizada y limitar conexiones globales |
| Contrato | OpenAPI versionado, cliente TypeScript generado y errores estructurados | La integración continua detecta diferencias al regenerar |
| Interfaz | React + TypeScript estricto + Vite en modo SPA, TanStack Router, Query, Table, Virtual y Form | Un flujo de empleados funciona de extremo a extremo sin servidor de renderizado |
| Procesamiento | Trabajos persistentes, concurrencia limitada, reintentos idempotentes y eventos de salida transaccionales | Interrumpir un trabajo y reanudarlo sin duplicar resultados |
| Reportes | Conservar formatos aprobados, firmas, logos, filtros y campos por empresa | Comparar contenido, impresión y exportaciones con muestras anonimizadas |

La primera versión mantiene las funciones existentes. Aplazar microservicios, Rust, herramientas de IA dentro de la aplicación y cambios en reglas de nómina hasta validar la equivalencia. Fijar versiones compatibles y archivos de bloqueo durante M02.

### Organización del proyecto independiente

| Ruta relativa | Responsabilidad |
|---|---|
| `backend/cmd/{api,worker,migrate,compare}/` | Entradas ejecutables y herramientas de migración |
| `backend/internal/platform/` | Configuración, acceso a datos, identidad, empresa, trazas |
| `backend/internal/modules/` | Empleados, asistencia, conceptos, planilla, acumulados, prestaciones y reportes |
| `backend/db/{master,tenant}/` | Migraciones y consultas separadas por tipo de base |
| `frontend/src/{routes,modules,shared,generated}/` | Navegación, funciones, controles comunes y cliente generado |
| `contracts/openapi.yaml` | Contrato entre Go y React |
| `tests/{fixtures,parity,e2e}/` | Casos sintéticos, comparación entre motores y flujos del navegador |
| `docs/migracion/` | Inventario, decisiones, equivalencias, resultados y procedimiento de corte |

En cada módulo separar las reglas puras de los casos de uso, la persistencia y el transporte. Crear interfaces donde exista una dependencia real. Evitar un paquete común que contenga reglas de todas las empresas.

## 3. Hoja de ruta ejecutable

Seguir el orden de los IDs dentro de cada fase. La salida de cada fase exige evidencia de todas sus tareas. Estimar esfuerzo después del inventario según número de variantes por empresa, fórmulas activas, reportes personalizados e integraciones.

### M00 · Inventario del sistema actual

- [ ] **M00.1** Documentar versión y revisión Git, rutas, controladores, servicios, consultas, pruebas, procesos CLI y efectos externos del cálculo, cierre y reproceso.
- [ ] **M00.2** Revisar esquemas y migraciones disponibles. Identificar la base maestra, resolución de empresa, diferencias entre esquemas operativos, vistas, procedimientos, eventos y disparadores. Documentar lo que solo puede confirmarse con metadatos autorizados.
- [ ] **M00.3** Catalogar pantallas, permisos, fórmulas, funciones, plantillas, integraciones, reportes por cliente y trabajos programados. Clasificar cada elemento como migrar, conservar temporalmente o retirar con aprobación.

**Salida:** inventario trazable desde cada operación crítica hasta sus tablas, dependencias y responsable funcional. Toda ausencia de evidencia queda identificada.

### M01 · Línea base de resultados — requiere M00

- [ ] **M01.1** Construir casos de prueba a partir de entradas anonimizadas y resultados aprobados por nómina. Congelar calendario, fecha de cálculo, zona horaria, fórmulas, acumulados iniciales y versión del código.
- [ ] **M01.2** Ejecutar PHP en un entorno aislado con dobles de correo, bancos, contabilidad y API de asistencia. Exportar resultados normalizados por línea, empleado, concepto y período.
- [ ] **M01.3** Crear el comparador con pruebas de autocoincidencia, una diferencia de un centésimo, una línea ausente, dos diferencias compensadas y una duplicación.

**Salida:** el comparador detecta las cinco situaciones correctamente. Nómina identifica las reglas dudosas antes de portarlas.

### M02 · Base técnica — requiere M00

- [ ] **M02.1** Inicializar Go, React y PostgreSQL local aislado. Documentar arranque, configuración de ejemplo, versiones, migraciones y comandos de pruebas.
- [ ] **M02.2** Implementar catálogo maestro, membresías, resolución de empresa, roles y auditoría. Definir la transición de usuarios y sesiones sin exportar contraseñas. Crear dos empresas sintéticas con empleados de igual ID.
- [ ] **M02.3** Publicar un contrato OpenAPI mínimo, generar cliente, configurar integración continua y comprobar que API, worker, archivos y cachés respetan la empresa activa.

**Salida:** un entorno nuevo arranca desde instrucciones reproducibles. Un usuario de A solo accede a los datos autorizados de A, incluso al cambiar de sesión o reutilizar un worker.

### M03 · Primera funcionalidad completa — requiere M01 y M02

- [ ] **M03.1** Migrar catálogos, estructura, horarios y empleados de dos empresas de prueba. Guardar equivalencias de claves y motivos de rechazo. Repetir la importación.
- [ ] **M03.2** Implementar listado, filtros, paginación y detalle con Go, sqlc y OpenAPI. Añadir edición con control de versión y permisos de salario.
- [ ] **M03.3** Construir pantalla React con Router, Query, Table y Form. Verificar búsqueda, edición, conflicto entre usuarios, cambio de empresa y plantilla Excel de empleados.

**Salida:** importar dos veces produce los mismos registros y saldos. Una edición autorizada se ve tras recargar y deja evidencia de auditoría.

### M04 · Asistencia y calendario — requiere M03

- [ ] **M04.1** Portar calendario empresarial, excepciones, turnos, descansos, jornadas nocturnas, ausencias y justificaciones. Preservar las marcaciones originales.
- [ ] **M04.2** Adaptar Base44, biométricos, archivos y registros manuales según el inventario. Simular reintentos, duplicados, eventos tardíos y marcas incompletas.
- [ ] **M04.3** Comparar minutos y clasificación por empleado y día antes de comparar importes. Verificar salida a almuerzo y retorno cuando el horario requiere cuatro marcas.

**Salida:** repetir una sincronización conserva los mismos eventos y totales. Cada diferencia queda localizada por fecha y regla.

### M05 · Conceptos y motor de fórmulas — requiere M04

- [ ] **M05.1** Extraer gramática, operadores, precedencia, variables, funciones y semántica de fechas del evaluador actual. Preparar una prueba por cada función activa y por cada variante de empresa.
- [ ] **M05.2** Implementar análisis de expresiones, dependencias, orden de cálculo, detección de ciclos y evaluación decimal. Limitar profundidad y operaciones. Rechazar funciones desconocidas y divisiones por cero con diagnóstico.
- [ ] **M05.3** Versionar fórmula, vigencia, parámetros, precisión, redondeos y valores utilizados. Validar `CONCEPTO()`, `ACUMULADOS()`, `DIAS_TRABAJADOS()` y las funciones de asistencia encontradas.

**Salida:** todas las fórmulas activas del piloto tienen una prueba y una traza reproducible. Una fórmula inválida impide publicar el cálculo afectado.

### M06 · Planilla ordinaria y cierre — requiere M05

- [ ] **M06.1** Portar selección de empleados, conceptos, deducciones, acreedores, cuotas, topes y acumulados iniciales. Precargar entradas por lote y congelar una versión de los datos para cada ejecución.
- [ ] **M06.2** Implementar las transiciones verificadas del ciclo de planilla. Reservar cada ejecución de forma atómica. Escribir resultados provisionales identificados por ejecución y descartar resultados tardíos de trabajos reemplazados.
- [ ] **M06.3** Publicar resultados, acumulados, movimientos de acreedores, auditoría y eventos pendientes dentro de una transacción de la base operativa. Probar interrupción, reintento, cierre simultáneo, reversión autorizada y reproceso.
- [ ] **M06.4** Construir la tabla dinámica con desglose por concepto, progreso, edición permitida, explicación de cada monto y totales calculados por el servidor sobre el conjunto completo.

**Salida:** dos solicitudes concurrentes producen un único cierre efectivo. El reproceso autorizado conserva el historial y deja los saldos esperados sin repetir deducciones.

### M07 · Prestaciones e integraciones — requiere M06

- [ ] **M07.1** Migrar XIII mes, vacaciones, liquidaciones y las reglas fiscales y de aportes encontradas. Separar versiones por vigencia. Registrar discrepancias de criterio para validación de nómina.
- [ ] **M07.2** Comparar comprobantes PDF, firmas, logos, Excel, informes especiales y salidas bancarias o contables existentes. Verificar importes, acentos, fechas, saltos de página y orden de columnas.
- [ ] **M07.3** Ensayar entrega con destinos simulados. Registrar identificador de envío, estado y acuse. Ante respuesta incierta, conciliar el estado externo antes de reenviar.

**Salida:** nómina aprueba los casos especiales y formatos del piloto. Cada efecto externo tiene un único emisor y una prueba de recuperación.

### M08 · Ensayo paralelo — requiere M07

- [ ] **M08.1** Restaurar copias anonimizadas, migrar el histórico y verificar conteos, relaciones, saldos y documentos. Cronometrar carga inicial, carga final y restauración.
- [ ] **M08.2** Ejecutar ambos motores con las mismas entradas. Como objetivo inicial, comparar dos períodos ordinarios consecutivos y reproducir casos históricos de prestaciones y cambios de año.
- [ ] **M08.3** Medir duración, memoria, conexiones, consultas y latencia de edición con el volumen real del piloto y una carga sintética mayor. Acordar objetivos con operaciones antes de aprobar el corte.

**Salida:** cero diferencias monetarias sin explicar, cero registros críticos ausentes o duplicados, restauración probada y tiempos dentro de la ventana acordada.

### M09 · Corte por empresa — requiere M08 y decisión operativa

- [ ] **M09.1** Seleccionar una empresa representativa, responsables, ventana, tiempos máximos de recuperación y pérdida de datos aceptable. Ensayar el procedimiento del apartado 7.
- [ ] **M09.2** Registrar aprobación de nómina y operaciones. Ejecutar el cambio controlado fuera del ciclo de cálculo o pago. Supervisar consultas, integraciones, permisos y primer cierre.
- [ ] **M09.3** Repetir por grupos de empresas solo tras validar el piloto. Mantener el histórico anterior consultable según la política de conservación. Retirar componentes antiguos únicamente después de comprobar todas sus dependencias.

**Salida:** cada empresa tiene acta de conciliación, responsable, fecha de cambio, primer cierre aprobado y decisión sobre conservación del origen.

## 4. Conversión de MySQL a PostgreSQL

Crear una matriz por tabla con campo de origen, destino, transformación, tratamiento de nulos, clave de correspondencia, validación, excepciones y responsable. Confirmar nombres reales en M00.

| Origen o riesgo | Tratamiento propuesto | Control |
|---|---|---|
| AUTO_INCREMENT y enteros sin signo | Preservar IDs históricos cuando quepan. Ajustar secuencias tras importar | Insertar un registro de prueba sin colisiones |
| DECIMAL y operaciones PHP con flotantes | NUMERIC de precisión acordada, decimales en Go y cadenas en JSON | Comparar valor intermedio y redondeo final |
| TINYINT, ENUM y estados | Mapear valores observados a booleanos, catálogos o restricciones según significado | Rechazar estados desconocidos |
| Fechas cero o incompletas | Separar errores de fechas opcionales y documentar la corrección | Ninguna sustitución silenciosa por hoy |
| DATETIME, fecha laboral y marcaciones | Conservar DATE para días civiles e instantes con zona para eventos. Verificar zona de origen por empresa | Probar medianoche, cierre de mes y turnos cruzados |
| Intercalación, tildes y códigos | Revisar sensibilidad a mayúsculas, espacios y ceros iniciales | Detectar colisiones antes de imponer unicidad |
| JSON, fórmulas y texto | Validar estructura y conservar expresión original y versión | Reproducir fórmulas históricas |
| GROUP_CONCAT, IFNULL, ON DUPLICATE KEY y funciones de fecha | Reescribir SQL con orden, claves y semántica explícitos | Comparar resultados con nulos, empates y agrupaciones |
| Adjuntos y formatos por empresa | Migrar referencias y contenido con inventario de integridad | Comprobar acceso y apertura de cada archivo requerido |

### Proceso de carga repetible

1. Identificar empresa, revisión del esquema, lote y punto de extracción consistente. Proteger y separar las copias de trabajo.
2. Cargar datos originales en tablas temporales de preparación. Registrar por lote las filas leídas, aceptadas, rechazadas y omitidas con motivo.
3. Transformar en orden de dependencia. Primero la empresa y catálogos, luego empleados y reglas, después operaciones, detalles, saldos y documentos. Conservar versiones históricas.
4. Guardar equivalencias por empresa, tabla e ID original. Usar claves únicas y operaciones idempotentes. Evitar que una segunda ejecución sobrescriba operaciones nuevas.
5. Verificar relaciones, duplicados, conteos por estado y período, totales por concepto y saldos por empleado. Separar los saldos iniciales de los movimientos ya migrados para evitar contabilizarlos dos veces.
6. Registrar un punto de reanudación por lote confirmado. Probar cambios, altas y bajas desde la extracción. Si el origen carece de seguimiento fiable, repetir una extracción completa con escrituras detenidas durante el corte.

## 5. Pruebas de nómina y conciliación

**Contrato del comparador.** Usar claves estables compartidas entre sistemas. Incluir empresa, período, tipo de planilla, empleado, concepto y línea de origen cuando se repita un concepto. Traducir los IDs mediante la tabla de equivalencias. Detectar duplicados antes de agregar.

Ejemplo sintético de una diferencia que debe impedir el cierre del ensayo hasta resolverla.

```json
{
  "empresa": "DEMO-A",
  "periodo": "2026-04-Q1",
  "planilla": "REGULAR",
  "empleado": "E001",
  "concepto": "BONO",
  "linea": "L01",
  "php": "150.00",
  "go": "149.99",
  "diferencia_go_menos_php": "-0.01",
  "estado": "PENDIENTE"
}
```

| Caso | Verificación mínima |
|---|---|
| REG-01 | Ingreso o retiro a mitad de quincena, cambio salarial y empleado sin movimientos |
| ASI-01 | Jornada 08:00–19:00, almuerzo 12:00–13:00, tramos horarios y clasificación aprobada |
| ASI-02 | Marca incompleta, duplicada, nocturna, día de descanso y feriado móvil |
| XIII-01 | Período completo, ingreso parcial y salarios variables. Comprobar que la base y cualquier prorrateo no dupliquen el ajuste |
| VAC-01 | Vacaciones parciales, saldo anterior y cruce de período |
| LIQ-01 | Fecha efectiva, causa, antigüedad, prestaciones pendientes y redondeo |
| ACR-01 | Última cuota inferior a la programada, reversión y saldo resultante |
| FOR-01 | Conceptos dependientes, ciclo, divisor cero y cambio de versión |
| CIE-01 | Doble cierre, caída después de confirmar y reintento de la misma solicitud |
| TEN-01 | Dos empresas con IDs coincidentes, cambio de empresa durante consulta y exportación pendiente |

Las tasas y bases legales se validan por vigencia con el responsable de nómina. El resultado heredado sirve de referencia histórica. Una divergencia por error previo requiere una decisión documentada, su fecha de aplicación y una prueba independiente. Conservar intacto el resultado original.

**Criterio monetario:** comparar exactamente el importe publicado a la escala aprobada para cada concepto. Revisar también bruto, deducciones, neto, cuotas y acumulados. Registrar diferencias de precisión intermedia aunque el neto coincida. Ningún ajuste automático para cuadrar el total.

## 6. Reglas de implementación y verificación local

- Incluir empresa, planilla, período y filtros en las claves de TanStack Query. Cancelar solicitudes, limpiar datos sensibles y reiniciar selección al cambiar de empresa. Verificar permisos de nuevo en Go.
- Combinar paginación, filtros y orden estable del servidor con virtualización de filas y columnas. Preservar cambios pendientes aunque una celda salga de pantalla. El backend valida y calcula los importes definitivos.
- Usar una versión de registro para detectar ediciones simultáneas. Probar navegación por teclado, pérdida de conexión, cambios pendientes y totales sobre filas fuera de pantalla.
- Separar credenciales de desarrollo y producción. Registrar empresa, ejecución, duración y conteos sin exponer documentos, cuentas bancarias o salarios en logs generales.
- Limitar workers y conexiones por empresa y a nivel global. Conservar una sola versión activa de cada cálculo. Un fallo entre bases requiere reanudación explícita, sin asumir una transacción distribuida.

Comandos de referencia tras M02. Ejecutarlos desde el directorio indicado. Definir los scripts de frontend y sus dependencias en M02 antes de usarlos. Las pruebas de integración deben confirmar que apuntan a bases desechables.

```bash
# Desde backend
go build ./...
go vet ./...
go test ./...
go test -race ./...
```

```bash
# Desde frontend, con package-lock.json versionado
npm ci
npm run typecheck
npm run lint
npm run test:ci
npm run build
npm run test:e2e
```

Configurar la prueba de concurrencia en un entorno compatible. Añadir a CI la regeneración de sqlc y del cliente OpenAPI, la verificación de cambios inesperados, las migraciones sobre bases temporales y las pruebas de conciliación. Registrar comandos omitidos y motivo. Un comando propuesto carece de valor como evidencia hasta ejecutarlo.

## 7. Procedimiento de corte y reversión

| Momento | Responsable | Acción y evidencia |
|---|---|---|
| Antes de la ventana | Operaciones | Confirmar copia de seguridad restaurada en ensayo, tiempo de recuperación, versiones y mecanismo de retorno |
| Congelación | Operaciones y nómina | Detener escrituras PHP para la empresa, drenar colas y pausar integraciones. Guardar el último evento y retener entradas nuevas |
| Sincronización | Datos | Aplicar lote final, verificar bajas, secuencias, saldos, fórmulas, relaciones y último cierre |
| Verificación | Nómina | Abrir Go en modo consulta, revisar empleados, roles, comprobantes y totales. Registrar aprobación o cancelar |
| Activación | Operaciones | Cambiar el enrutamiento de esa empresa, habilitar un único escritor y reanudar una sola instancia de cada integración |
| Seguimiento | Soporte y nómina | Vigilar errores, tiempos y colas. Conciliar eventos retenidos y primer cierre. Conservar evidencias |

**Cancelar o detener el cambio** ante datos cruzados entre empresas, registros críticos faltantes, importes sin justificar, duplicación de movimientos o agotamiento de la ventana de recuperación.

- **Antes de la primera escritura en Go.** Retirar el acceso nuevo, comprobar que MySQL sigue íntegro, restaurar el enrutamiento a PHP y reanudar trabajos desde el último evento confirmado.
- **Después de aceptar escrituras en Go.** Congelar ambos sistemas, conservar PostgreSQL y su registro de cambios, identificar movimientos posteriores al corte y conciliar envíos externos. Volver a PHP solo si se ensayó la transferencia inversa y se validaron todos los saldos y acuses. Si falta esa garantía, mantener el servicio en modo seguro y corregir hacia adelante.
- **Después de un pago o envío externo.** Verificar su estado con el responsable antes de reintentar. Restaurar una base de datos no revierte un pago ni un envío.

## 8. Cierre de cada sesión de Codex

```text
Tarea y empresa sintética:
Archivos modificados:
Comportamiento observado y evidencia:
Pruebas ejecutadas y resultados:
Pruebas pendientes y motivo:
Diferencias de nómina o decisiones abiertas:
Impacto en datos y forma de revertir:
Estado registrado y siguiente ID:
```

El primer hito demostrable será M03 con dos empresas sintéticas, importación repetible y una pantalla de empleados completa. Revisar entonces el esfuerzo restante antes de comprometer fechas de transición.