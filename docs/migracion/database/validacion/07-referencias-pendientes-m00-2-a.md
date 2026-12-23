# Las 17 referencias sin definición de M00.2-A

[Índice B](README.md) · [Inventario A](../README.md) · [Fuentes S y P](../06-migraciones.md)

[Diccionario de origen](../04-diccionario-datos.md) · [Relaciones](../05-relaciones.md)

AE significa ausente como declaración de tabla o vista en el archivo autorizado. Se cotejó el nombre literal sin sustituir singular, plural ni idioma. Las 17 quedan clasificadas por procedencia y las 17 siguen sin definición física acreditada. Las líneas de la segunda columna conservan la evidencia original de A.

| ID y objeto | Origen A | MASTER | E001 | E002 | Clasificación por uso | Evidencia pendiente |
| --- | --- | --- | --- | --- | --- | --- |
| R01 · activity_logs | P216:72–106 | AE | AE | AE | Configuración del asistente, P216:99 | Verificar destino de actividad y retención de auditoría. |
| R02 · permissions | P544:230, P544:237 | AE | AE | AE | Semilla de acceso alternativa, P544:237 | Contrastar permisos efectivos con role_permissions y route_permissions. |
| R03 · empleados | S060:72, S159:72 | AE | AE | AE | FK histórica de acumulados, S060/S159:87 | Confirmar correspondencia con employees y claves históricas. |
| R04 · organizational_positions | P371:662 | AE | AE | AE | JOIN de supervisor P371::getEmployeeSupervisor | Probar jerarquía y autorización de horas frente a posiciones y organigrama. |
| R05 · positions | P218:1880, P218:1985, P262:3521 | AE | AE | AE | JOIN alternativo de acumulados, también P262:3567 | Validar si corresponde a position o posiciones. No intercambiarlas por nombre. |
| R06 · horarios | P216:72–106 | AE | AE | AE | Lista de configuración, P216:88 | Confirmar mapeo con schedules y turnos por día. |
| R07 · concept_changes | P320:775, P320:805 | AE | AE | AE | Lectura y escritura de historial, P320::getChangeHistory y logChange | Confirmar auditoría al modificar conceptos y manejo de fallo. |
| R08 · concept_types | P544:161 | AE | AE | AE | Semilla alternativa de tipos | Validar clasificación y dominio en concepto. |
| R09 · conceptos | P322:41, P322:63, S143:8, S198:8 | AE | AE | AE | FK histórica S143/S198:30 y consulta P322::hasConcepts | Revisar referencia de cuenta y relación con concepto. |
| R10 · concepts | P348:84, P348:108, P348:132, S207:48 | AE | AE | AE | Semilla P544:170, FK S207 y JOIN P348 | Confirmar familia de informes y catálogo real de conceptos. |
| R11 · employment_situations | P544:180 | AE | AE | AE | Semilla alternativa de situaciones | Validar equivalencias y elegibilidad con situaciones. |
| R12 · monedas | P216:72–106 | AE | AE | AE | Lista de configuración P216:98 | Confirmar dónde se resuelve moneda y precisión. |
| R13 · payment_frequencies | P544:190 | AE | AE | AE | Semilla alternativa de frecuencias | Confirmar periodicidad y claves de frecuencias. |
| R14 · payroll_concepts | P348:56, P348:83, P348:107 | AE | AE | AE | Consulta de detalle de informe P348:56,83,107,131 | Validar granularidad, claves y equivalencia con planilla_detalle. |
| R15 · planillas | S060:72, S159:72 | AE | AE | AE | FK histórica de consolidación, S060/S159:88 | Confirmar cabecera de origen y mapear a planilla_cabecera si procede. |
| R16 · concepto_acumulado | P262:3493 | AE | AE | AE | Consulta de informe P262::getAcumuladosForTipoReport | Contrastar relación y sentido con conceptos_acumulados. |
| R17 · concepto_acumulados | P253:660 | AE | AE | AE | Escritura al crear relaciones de préstamo P253:657–661 | Verificar creación y persistencia del tipo de acumulado frente a conceptos_acumulados. |

Las lecturas, escrituras y claves referidas sugieren objetos persistentes esperados por esos consumidores. Los nombres agrupados en P216 son opciones de configuración y no prueban creación. P544 pertenece a otra vía de instalación. Las FK de scripts antiguos son candidatas a revisión histórica, sin obsolescencia demostrada. Ninguna de las 17 queda acreditada como temporal, dinámica, externa o retirada. Para resolver cada caso hacen falta catálogo saneado de tablas y vistas, alias, permisos y trazabilidad de la ruta activa.

Como controles, temp_employee_planillas es temporal explícita en S017:58, temp_planilla_detalle es persistente en ambas extracciones y el DDL condicional de S094 es dinámico. Ninguna de estas tres referencias sustituye las 17 anteriores.
