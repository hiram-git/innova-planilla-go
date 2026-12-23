# M00.2-C · Validación de evidencias

[Índice](README.md) · [Siguiente · Tipos y contratos](01-mapeo-tipos.md)

## ALTER · D01 · T01 y T02 · A

Contrasté solo las definiciones de MASTER, E001 y E002 con [Validación 01](../validacion/01-validacion-extracciones.md). Separé ALTER TABLE por fin de sentencia, busqué coma antes del terminador y cotejé tabla y columna de cada MODIFY con su PK simple en otro ALTER. Recuento independiente de las líneas de columnas de CREATE antes de integrar MODIFY.

| Extracción y línea de ejemplo | Columnas | ALTER | Residuales | Otros MODIFY con generación | PK / UNIQUE adicionales / ordinarios / FK en ALTER sin residuo |
|---|---|---|---|---|---|
| MASTER 60 y 63 | 34 | 4 | 2 | 0 | 2 / 3 / 8 / 0 |
| E001 1965 | 940 | 200 | 62 | 14 | 77 / 36 / 262 / 98 |
| E002 2039 | 995 | 200 | 55 | 21 | 77 / 35 / 266 / 104 |

**119 de 404**. Cada una contiene un único MODIFY con AUTO_INCREMENT de columna y coma final. Las 119 tienen PK identificable aparte. Cero ADD PRIMARY, UNIQUE, KEY o FOREIGN KEY visibles en el grupo afectado. Las 285 restantes contienen todas esas declaraciones y 35 MODIFY adicionales. Resultan 154 propiedades de generación legibles, incluidas las 119 expuestas a rechazo si se ejecutara el texto literal. Una importación que se detenga podría omitir también sentencias posteriores. No se deduce pérdida de índices o restricciones en servidor, ni se recupera la siguiente identidad. No usar las extracciones como scripts de restauración.

En ambos extractores de tools/database-inventory, Extraer-Estructura.ps1:45 y Extraer-Estructura-v2.ps1:131, Clean reconoce AUTO_INCREMENT seguido de igual y dígitos, sin consumir una coma previa. Simulación conceptual con contador sintético, al retirar la opción de tabla de «MODIFY … AUTO_INCREMENT, AUTO_INCREMENT=7» quedaría «MODIFY … AUTO_INCREMENT,». Mecanismo plausible con confianza media. Sin comando, versión aplicada ni texto previo se ignora qué se retiró. También se filtran definidores y comentarios, se seleccionan cabeceras y últimas vistas y las rutinas dependen de opciones. CRC en v2 no acredita cobertura lógica. Solicitar recuentos y atributos saneados por versión, nunca inferir el contador ni enmendar el original.

## Referencias R · inventario independiente

Recontraste literal de los 17 nombres de [Validación 07](../validacion/07-referencias-pendientes-m00-2-a.md) sin declaración localizada en los tres conjuntos. Confianza alta en ausencia documental y baja en equivalencia. La columna final exige validar el consumidor con catálogo y dobles antes de aceptar una relación en PostgreSQL. Clasificación por uso predominante. Tres configuraciones, cuatro semillas, dos FK históricas, cuatro lecturas, dos escrituras y dos usos mixtos.

| Referencia | Fuente | Uso | Riesgo | Alternativa PostgreSQL y efecto | Decisión D02 y prueba T03 |
| --- | --- | --- | --- | --- | --- |
| R01 · activity_logs | P216:72–106 | Configuración · Configuración del asistente, P216:99 | C | Bitácora con retención explícita, evitar omitir eventos | Verificar destino de actividad y retención de auditoría. |
| R02 · permissions | P544:230, P544:237 | Semilla · Semilla de acceso alternativa, P544:237 | C | Matriz de permisos efectiva, denegar equivalencia parcial | Contrastar permisos efectivos con role_permissions y route_permissions. |
| R03 · empleados | S060:72, S159:72 | FK histórica · FK histórica de acumulados, S060/S159:87 | C | Clave histórica de empleado, impedir huérfanos | Confirmar correspondencia con employees y claves históricas. |
| R04 · organizational_positions | P371:662 | Lectura · JOIN de supervisor P371::getEmployeeSupervisor | A | Jerarquía vigente, evitar supervisor incorrecto | Probar jerarquía y autorización de horas frente a posiciones y organigrama. |
| R05 · positions | P218:1880, P218:1985, P262:3521 | Lectura · JOIN alternativo de acumulados, también P262:3567 | A | Plaza por vigencia, evitar unión múltiple | Validar si corresponde a position o posiciones. No intercambiarlas por nombre. |
| R06 · horarios | P216:72–106 | Configuración · Lista de configuración, P216:88 | A | Turno diario, evitar horario genérico | Confirmar mapeo con schedules y turnos por día. |
| R07 · concept_changes | P320:775, P320:805 | Escritura · Lectura y escritura de historial, P320::getChangeHistory y logChange | C | Historial transaccional, evitar cambios sin autor | Confirmar auditoría al modificar conceptos y manejo de fallo. |
| R08 · concept_types | P544:161 | Semilla · Semilla alternativa de tipos | A | Catálogo de tipos, rechazar clasificación desconocida | Validar clasificación y dominio en concepto. |
| R09 · conceptos | P322:41, P322:63, S143:8, S198:8 | Mixta · FK histórica S143/S198:30 y consulta P322::hasConcepts | C | Clave de concepto validada para cuenta, impedir FK ambigua | Revisar referencia de cuenta y relación con concepto. |
| R10 · concepts | P348:84, P348:108, P348:132, S207:48 | Mixta · Semilla P544:170, FK S207 y JOIN P348 | C | Catálogo de informes, evitar mezclar familias | Confirmar familia de informes y catálogo real de conceptos. |
| R11 · employment_situations | P544:180 | Semilla · Semilla alternativa de situaciones | A | Situación con vigencia, evitar falsa elegibilidad | Validar equivalencias y elegibilidad con situaciones. |
| R12 · monedas | P216:72–106 | Configuración · Lista de configuración P216:98 | C | Moneda explícita por operación, evitar escala inferida | Confirmar dónde se resuelve moneda y precisión. |
| R13 · payment_frequencies | P544:190 | Semilla · Semilla alternativa de frecuencias | C | Frecuencia versionada, evitar períodos incorrectos | Confirmar periodicidad y claves de frecuencias. |
| R14 · payroll_concepts | P348:56, P348:83, P348:107 | Lectura · Consulta de detalle de informe P348:56,83,107,131 | A | Vista por línea, impedir doble total | Validar granularidad, claves y equivalencia con planilla_detalle. |
| R15 · planillas | S060:72, S159:72 | FK histórica · FK histórica de consolidación, S060/S159:88 | C | Clave estable de cabecera, evitar mezcla de períodos | Confirmar cabecera de origen y mapear a planilla_cabecera si procede. |
| R16 · concepto_acumulado | P262:3493 | Lectura · Consulta de informe P262::getAcumuladosForTipoReport | A | Puente tipado, verificar dirección para no invertir sumas | Contrastar relación y sentido con conceptos_acumulados. |
| R17 · concepto_acumulados | P253:660 | Escritura · Escritura al crear relaciones de préstamo P253:657–661 | C | Relación única de préstamo y acumulado, evitar omisión silenciosa | Verificar creación y persistencia del tipo de acumulado frente a conceptos_acumulados. |

## Diferencias verificadas

[Validación 05](../validacion/05-comparacion-e001-e002.md) y [linajes del instalador](../validacion/06-contraste-instalador-migraciones.md). De 81 tablas distintas, 76 comunes. De 921 columnas compartidas, 910 iguales bajo el criterio de B. Las once diferencias son nueve intercalaciones, un signo de aprobador y un predeterminado de marcación. E001 tiene 19 columnas exclusivas distribuidas en dos tablas de vacaciones y una auxiliar. E002 añade 74 columnas propias, incluidas las de sus dos tablas exclusivas de integración. Ver B03–07, B11 y B14 en [responsabilidades](08-responsabilidades-aplicacion.md) para el tercer inventario. La auxiliar queda fuera del modelo activo hasta verificar procedencia y retención (M, D02, T03).
