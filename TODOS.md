# INNOVA Planillas · Tareas de migración

[Instrucciones](AGENTS.md) · [Dependencias y criterios de salida](ROADMAP.md) · [Plan técnico](INNOVA-Planillas-Migracion.md) · [Historial](CHANGELOG.md)

El código de referencia está en `S:\laragon60\www\planilla-innova`. Guarda las evidencias en `S:\chatgpt\innova-planillas\docs\migracion`.

## Cómo retomar el trabajo

1. Empieza por M00.1 si aún no hay avances. Después retoma la tarea abierta o la primera pendiente con dependencias cumplidas. Sigue el orden dentro de cada fase.
2. Cada casilla vacía sin anotación está pendiente. Durante el trabajo escribe debajo de la tarea su estado, evidencia y siguiente paso. Usa «En curso», «Bloqueada» o «En revisión» según corresponda.
3. Marca `[x]` solo cuando se cumpla el criterio de la tarea y exista evidencia. Conserva la evidencia junto al ID. Si se reabre, desmarca la casilla y explica el motivo.
4. Al cerrar la última tarea de una fase, verifica también la salida en ROADMAP.md. Mantén aquí el estado operativo, sin duplicar casillas en otros archivos.

Plantilla para añadir debajo de la tarea activa, con dos espacios de sangría.

```text
  - Estado y fecha:
  - Evidencia (ruta, símbolo o prueba):
  - Comandos, resultados y pruebas omitidas:
  - Diferencias, bloqueo o decisión pendiente:
  - Impacto en datos y reversión:
  - Siguiente paso:
```

## M00 · Inventario del sistema actual

- [x] **M00.1** Documentar versión y revisión Git, rutas, controladores, servicios, consultas, pruebas, procesos CLI y efectos externos del cálculo, cierre y reproceso.
  - **Aceptación** · Inventario con revisión Git, rutas y símbolos de cálculo, cierre y reproceso. Señalar vacíos y pruebas disponibles sin ejecutar el sistema.
  - Estado y fecha: Completada · 2026-12-21. Inspección del 2026-12-20 revisada y aprobada por el usuario.
  - Evidencia: [Inventario técnico y funcional](docs/migracion/inventario.md). Versión declarada 3.5.18, HEAD `9dd3f3e`, 360 archivos y 18 módulos. `PayrollController` → `Payroll::processPayroll`, `closePayroll` y `reprocessPayroll`.
  - Comandos y resultados: `git rev-parse`, `git ls-files`, `git --no-optional-locks status -uno`, `git diff --ignore-cr-at-eol`, `Get-ChildItem` y `Select-String`. Pruebas localizadas sin ejecución. Sin PHP, servicios ni consultas a bases.
  - Pendientes: confirmar despliegue, efectos de reprocesos parciales, cuotas y reversión. Origen con cambios locales. Destino inicializado y primer push confirmado por el usuario. Referencias locales main y origin/main en `c9fca46` al revisar.
  - Impacto y reversión: solo documentación. Retirar el inventario nuevo y esta anotación para revertir.
  - Continuación: contrastar las incertidumbres estructurales en M00.2.

- [ ] **M00.2** Revisar esquemas y migraciones disponibles. Identificar la base maestra, resolución de empresa, diferencias entre esquemas operativos, vistas, procedimientos, eventos y disparadores. Documentar lo que solo puede confirmarse con metadatos autorizados.
  - **Aceptación** · Matriz maestra/empresa con versiones, dependencias, diferencias y campos por verificar.
  - Estado y fecha: En curso · 2026-12-21. Mantener abierta hasta completar A, B y C.
  - M00.2-A · Análisis estático terminado para revisión. [Inventario de bases de datos](docs/migracion/database/README.md) con 215 SQL, 355 PHP, 99 nombres con evidencia estructural y 17 referencias sin definición localizada.
  - Contrastes de A: [variantes de cabecera y detalle](docs/migracion/database/03-base-empresa.md#comparación-de-definiciones-por-fuente) y [efectos de procedimientos y disparadores](docs/migracion/database/06-migraciones.md#efectos-de-procedimientos-y-disparadores). La presencia de un nombre en las fuentes no confirma su instalación.
  - M00.2-B · Terminada para revisión documental · 2026-12-21. [Validación estructural](docs/migracion/database/validacion/README.md) con MASTER (2 tablas, 34 columnas), E001 (79, 940) y E002 (78, 995). Se compararon 76 tablas comunes y 921 columnas compartidas. Las 17 referencias sin DDL quedaron clasificadas por uso, sin declaración literal en las extracciones.
  - Evidencia de B · [Contraste con el instalador](docs/migracion/database/validacion/06-contraste-instalador-migraciones.md), [reglas candidatas](docs/migracion/database/validacion/09-matriz-reglas-saas.md) y [riesgos](docs/migracion/database/validacion/10-riesgos-funcionales.md). El reproceso copia texto a una posición decimal. Se detectaron 119 ALTER con coma residual. Pendientes versión efectiva, alcance de catálogo, historial y uso por instalación según los [metadatos solicitados](docs/migracion/database/10-riesgos-bd.md).
  - Verificación de B · Lectura estática con Node.js y PowerShell, contraste PHP, controles de recuentos, enlaces, saneamiento, git check-ignore y git diff --check. Sin ejecutar SQL, servicios ni pruebas funcionales. Para revertir B, retirar solo validacion/ y sus anotaciones en el índice, tareas e historial.
  - M00.2-C · En curso · 2026-12-23. [Diagnóstico PostgreSQL 18](docs/migracion/database/postgresql/README.md). C.0–C.10 documentados para revisión. C.11 preparado según el usuario, LAB_OK limitado a contexto, permisos básicos, suma decimal y rollback. [40 casos propuestos](docs/migracion/database/postgresql/15-matriz-pruebas-experimentales.md), sin scripts ni ejecución experimental.
  - Comandos y alcance: Git local, Get-ChildItem, Select-String y extracción estática con Node.js. Sin ejecutar PHP, migraciones, consultas ni servicios. Sin verificar versiones instaladas, esquemas efectivos o comportamiento transaccional real.
  - Impacto y reversión: solo documentación. Para revertir A, retirar el nuevo directorio documental y sus referencias y restaurar la anotación de M00.2. Conservar la aprobación de M00.1.
  - Siguiente paso: M00.2-C.12 pendiente según el [plan de validación](docs/migracion/database/postgresql/14-plan-validacion-postgresql18.md). C.13 y M00.2 siguen abiertas. Para revertir C, retirar solo el directorio postgresql y sus referencias de esta sesión, conservando A y B.

- [ ] **M00.3** Catalogar pantallas, permisos, fórmulas, funciones, plantillas, integraciones, reportes por cliente y trabajos programados. Clasificar cada elemento como migrar, conservar temporalmente o retirar con aprobación.
  - **Aceptación** · Cada función inventariada tiene destino propuesto y se identifican las retiradas pendientes de aprobación.

## M01 · Línea base de resultados — requiere M00

- [ ] **M01.1** Construir casos de prueba a partir de entradas anonimizadas y resultados aprobados por nómina. Congelar calendario, fecha de cálculo, zona horaria, fórmulas, acumulados iniciales y versión del código.
  - **Aceptación** · Casos reproducibles con fecha, zona, calendario, saldos y reglas congelados. Identificar quién aprobó cada resultado.

- [ ] **M01.2** Ejecutar PHP en un entorno aislado con dobles de correo, bancos, contabilidad y API de asistencia. Exportar resultados normalizados por línea, empleado, concepto y período.
  - **Aceptación** · Dos ejecuciones aisladas generan la misma salida normalizada sin efectos externos.

- [ ] **M01.3** Crear el comparador con pruebas de autocoincidencia, una diferencia de un centésimo, una línea ausente, dos diferencias compensadas y una duplicación.
  - **Aceptación** · Una igualdad pasa y cuatro anomalías se detectan por separado, incluidas las que se compensan al sumar.

## M02 · Base técnica — requiere M00

- [ ] **M02.1** Inicializar Go, React y PostgreSQL local aislado. Documentar arranque, configuración de ejemplo, versiones, migraciones y comandos de pruebas.
  - **Aceptación** · Arranque reproducible desde un entorno limpio con versiones y scripts de prueba documentados.

- [ ] **M02.2** Implementar catálogo maestro, membresías, resolución de empresa, roles y auditoría. Definir la transición de usuarios y sesiones sin exportar contraseñas. Crear dos empresas sintéticas con empleados de igual ID.
  - **Aceptación** · Dos empresas con IDs coincidentes conservan permisos y datos independientes.

- [ ] **M02.3** Publicar un contrato OpenAPI mínimo, generar cliente, configurar integración continua y comprobar que API, worker, archivos y cachés respetan la empresa activa.
  - **Aceptación** · Cliente regenerable y prueba de aislamiento al reutilizar sesión, caché y worker.

## M03 · Primera funcionalidad completa — requiere M01 y M02

- [ ] **M03.1** Migrar catálogos, estructura, horarios y empleados de dos empresas de prueba. Guardar equivalencias de claves y motivos de rechazo. Repetir la importación.
  - **Aceptación** · La segunda carga conserva registros y saldos. Cada rechazo y clave de origen tiene trazabilidad.

- [ ] **M03.2** Implementar listado, filtros, paginación y detalle con Go, sqlc y OpenAPI. Añadir edición con control de versión y permisos de salario.
  - **Aceptación** · Pruebas de acceso salarial, orden estable y rechazo de ediciones obsoletas.

- [ ] **M03.3** Construir pantalla React con Router, Query, Table y Form. Verificar búsqueda, edición, conflicto entre usuarios, cambio de empresa y plantilla Excel de empleados.
  - **Aceptación** · Flujo de navegador con edición persistente, auditoría, cambio de empresa y validación de la plantilla.

## M04 · Asistencia y calendario — requiere M03

- [ ] **M04.1** Portar calendario empresarial, excepciones, turnos, descansos, jornadas nocturnas, ausencias y justificaciones. Preservar las marcaciones originales.
  - **Aceptación** · Casos ASI-01 y ASI-02 con marcas originales y resultados diarios explicados.

- [ ] **M04.2** Adaptar Base44, biométricos, archivos y registros manuales según el inventario. Simular reintentos, duplicados, eventos tardíos y marcas incompletas.
  - **Aceptación** · Repetir el mismo lote no duplica marcas. Los eventos tardíos quedan identificados.

- [ ] **M04.3** Comparar minutos y clasificación por empleado y día antes de comparar importes. Verificar salida a almuerzo y retorno cuando el horario requiere cuatro marcas.
  - **Aceptación** · Comparación por día con desglose de minutos, almuerzo y diferencias de clasificación.

## M05 · Conceptos y motor de fórmulas — requiere M04

- [ ] **M05.1** Extraer gramática, operadores, precedencia, variables, funciones y semántica de fechas del evaluador actual. Preparar una prueba por cada función activa y por cada variante de empresa.
  - **Aceptación** · Cada función activa se vincula con su implementación original y un caso de prueba.

- [ ] **M05.2** Implementar análisis de expresiones, dependencias, orden de cálculo, detección de ciclos y evaluación decimal. Limitar profundidad y operaciones. Rechazar funciones desconocidas y divisiones por cero con diagnóstico.
  - **Aceptación** · Ciclo, función desconocida, exceso de profundidad y división por cero impiden publicar resultados inválidos.

- [ ] **M05.3** Versionar fórmula, vigencia, parámetros, precisión, redondeos y valores utilizados. Validar `CONCEPTO()`, `ACUMULADOS()`, `DIAS_TRABAJADOS()` y las funciones de asistencia encontradas.
  - **Aceptación** · Una fórmula histórica se reproduce con su versión y traza de redondeos.

## M06 · Planilla ordinaria y cierre — requiere M05

- [ ] **M06.1** Portar selección de empleados, conceptos, deducciones, acreedores, cuotas, topes y acumulados iniciales. Precargar entradas por lote y congelar una versión de los datos para cada ejecución.
  - **Aceptación** · REG-01 y ACR-01 coinciden por línea con las entradas congeladas.

- [ ] **M06.2** Implementar las transiciones verificadas del ciclo de planilla. Reservar cada ejecución de forma atómica. Escribir resultados provisionales identificados por ejecución y descartar resultados tardíos de trabajos reemplazados.
  - **Aceptación** · Dos solicitudes simultáneas reservan una sola ejecución válida y se ignoran resultados caducados.

- [ ] **M06.3** Publicar resultados, acumulados, movimientos de acreedores, auditoría y eventos pendientes dentro de una transacción de la base operativa. Probar interrupción, reintento, cierre simultáneo, reversión autorizada y reproceso.
  - **Aceptación** · CIE-01 prueba cierre único, recuperación y reproceso sin duplicar cuotas ni acumulados.

- [ ] **M06.4** Construir la tabla dinámica con desglose por concepto, progreso, edición permitida, explicación de cada monto y totales calculados por el servidor sobre el conjunto completo.
  - **Aceptación** · Prueba de teclado, edición fuera de pantalla y totales completos con filtros y virtualización.

## M07 · Prestaciones e integraciones — requiere M06

- [ ] **M07.1** Migrar XIII mes, vacaciones, liquidaciones y las reglas fiscales y de aportes encontradas. Separar versiones por vigencia. Registrar discrepancias de criterio para validación de nómina.
  - **Aceptación** · XIII-01, VAC-01 y LIQ-01 cuentan con comparación y resolución documentada de discrepancias.

- [ ] **M07.2** Comparar comprobantes PDF, firmas, logos, Excel, informes especiales y salidas bancarias o contables existentes. Verificar importes, acentos, fechas, saltos de página y orden de columnas.
  - **Aceptación** · Muestras anonimizadas aprobadas por formato y empresa, con totales y campos contrastados.

- [ ] **M07.3** Ensayar entrega con destinos simulados. Registrar identificador de envío, estado y acuse. Ante respuesta incierta, conciliar el estado externo antes de reenviar.
  - **Aceptación** · Un acuse incierto detiene el reenvío hasta verificar el destino simulado.

## M08 · Ensayo paralelo — requiere M07

- [ ] **M08.1** Restaurar copias anonimizadas, migrar el histórico y verificar conteos, relaciones, saldos y documentos. Cronometrar carga inicial, carga final y restauración.
  - **Aceptación** · Acta de restauración con duración, conteos, saldos, adjuntos y rechazos.

- [ ] **M08.2** Ejecutar ambos motores con las mismas entradas. Como objetivo inicial, comparar dos períodos ordinarios consecutivos y reproducir casos históricos de prestaciones y cambios de año.
  - **Aceptación** · Comparación por línea de los períodos elegidos, sin importes inexplicados ni registros críticos ausentes o duplicados.

- [ ] **M08.3** Medir duración, memoria, conexiones, consultas y latencia de edición con el volumen real del piloto y una carga sintética mayor. Acordar objetivos con operaciones antes de aprobar el corte.
  - **Aceptación** · Resultados de carga y tiempos de recuperación contrastados con los límites acordados.

## M09 · Corte por empresa — requiere M08 y decisión operativa

- [ ] **M09.1** Seleccionar una empresa representativa, responsables, ventana, tiempos máximos de recuperación y pérdida de datos aceptable. Ensayar el procedimiento del apartado 7.
  - **Aceptación** · Ensayo de congelación y recuperación con responsables, ventana y criterios de cancelación.

- [ ] **M09.2** Registrar aprobación de nómina y operaciones. Ejecutar el cambio controlado fuera del ciclo de cálculo o pago. Supervisar consultas, integraciones, permisos y primer cierre.
  - **Aceptación** · Acta de autorización, único escritor, reanudación de integraciones y primer cierre conciliado.

- [ ] **M09.3** Repetir por grupos de empresas solo tras validar el piloto. Mantener el histórico anterior consultable según la política de conservación. Retirar componentes antiguos únicamente después de comprobar todas sus dependencias.
  - **Aceptación** · Acta individual para cada empresa, decisión de conservación y dependencias revisadas antes del retiro.

## Trabajo transversal de UX

Los números de vista remiten a la [matriz de vistas y criterios](ROADMAP.md#experiencia-de-usuario-de-innova-planillas-saas). Cada tarea sigue las dependencias del hito correspondiente. Las evidencias se recogerán durante su validación.

- [ ] **UX.01** Identidad visual y cobertura heredada · M00.3 · Depende del catálogo M00.3.
  - **Entrega** · Guía de identidad y mapa de pantallas, parciales e impresos por permiso y variante de empresa.
  - **Evidencia** · Cada entrada se vincula a una vista 01–08 o registra una brecha y su decisión pendiente.

- [ ] **UX.02** Fundamentos visuales · M02 · Depende de UX.01 y M02.1.
  - **Entrega** · Reglas reutilizables de tipografía, espaciado, importes, colores y densidades para las vistas 01–08.
  - **Evidencia** · Muestras de importes alineados con moneda y período y mediciones de contraste por estado y superficie.

- [ ] **UX.03** Navegación por rol · M02 · Depende de M02.2 y UX.02.
  - **Entrega** · Navegación con empresa activa visible y consola SaaS separada (01, 07 y 08).
  - **Evidencia** · TEN-01 con cambio de contexto, edición pendiente y respuesta tardía. Verificar que no persistan datos ni selección y que el rol comercial carezca de acceso salarial.

- [ ] **UX.04** Componentes compartidos · M02–M03 · Depende de UX.02 y UX.03.
  - **Entrega** · Listas, fichas, paneles, confirmaciones y estados reutilizables para 02–05 y 08.
  - **Evidencia** · Al cerrar un panel con teclado, el foco vuelve al control de origen y la fila conserva su selección dentro de la misma empresa.

- [ ] **UX.05** Tablas TanStack · M03–M06 · Depende de UX.04 y de los contratos de cada flujo desde M03.2.
  - **Entrega** · Tablas con Table y Virtual, columnas dinámicas, edición y totales de Go (02, 04 y 05).
  - **Evidencia** · Comparar totales globales y filtrados con el conjunto completo y comprobar que una edición se conserva al salir la celda del área visible y volver.

- [ ] **UX.06** Formularios con TanStack Form · M03–M05 · Depende de UX.04, M03.2 y, para simulación, M05.2.
  - **Entrega** · Edición de ficha y simulación de fórmulas y políticas (03, 06 y 07).
  - **Evidencia** · Probar errores por campo, rechazo de una versión obsoleta y casos límite de un borrador sin publicar cambios.

- [ ] **UX.07** Personalización por empresa · M02–M05 · Depende de M02.2 y UX.01, con vigencias de M05.3 para las reglas.
  - **Entrega** · Configuración versionada y auditable de identidad y políticas por empresa (01 y 07).
  - **Evidencia** · Configurar una tercera empresa sintética sin bifurcar componentes ni reglas y comparar las otras dos antes y después.

- [ ] **UX.08** Accesibilidad y adaptación · Desde M02 hasta la validación integral en M08 · Depende de UX.02 y de cada vista disponible.
  - **Entrega** · Adaptaciones de las maquetas de escritorio 01–08 con objetivo WCAG 2.2 AA.
  - **Evidencia** · Matriz de pruebas de teclado, foco visible, zoom y lector de pantalla a 1440, 1366, 1024 y 390 px, con incidencias por vista.

- [ ] **UX.09** Prototipo con datos sintéticos · M03–M06 y M08 · Depende de UX.03–UX.06 según el flujo y de los escenarios de M06.3 y M08.3 para el ensayo.
  - **Entrega** · Validar primero Directorio → Expediente (02 → 03) en M03. Ampliar en M04–M06 a Inicio → Asistencias → Revisión de planilla (01 → 04 → 05).
  - **Evidencia** · Registrar resultados por recorrido. En M08 probar aislamiento (TEN-01), cierre concurrente único (CIE-01) y rendimiento con 10 000 empleados y 50 columnas. Medir tiempos y memoria antes de comprometer cifras.
