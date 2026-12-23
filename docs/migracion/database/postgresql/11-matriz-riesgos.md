# M00.2-C · Matriz de riesgos

[Índice](README.md) · [Siguiente · Decisiones pendientes](12-decisiones-pendientes.md)

## C.10 · Prioridad de revisión

Síntesis de [riesgos B](../validacion/10-riesgos-funcionales.md), [precisión](05-precision-monetaria.md) y [transacciones](06-transacciones-concurrencia.md). Todas las filas son críticas y potenciales. Prioridad por impacto, sin estimar frecuencia. Confianza alta en los mecanismos citados, media en sus consecuencias. Ambas significa revisar también la instalación principal E002.

| ID y origen | Alcance | Exposición y efecto | Control candidato que cambia el comportamiento | Salida |
|---|---|---|---|---|
| K01 B15 | Ambas | Texto a decimal por posición, rechazo o valor erróneo | Mapear por significado y apartar incompatibles | D06 T20 |
| K02 P342:375,448 | Ambas | Cuatro posiciones a dos y aproximados, deriva histórica | Traza decimal y redondeo versionado | D04 T05 T06 |
| K03 P259:1733–1767 | Ambas | Regeneración selecciona distintas cuotas | Compartir selector aprobado y comparar líneas | D06 T26 T29 |
| K04 P342:478–498 y P259:1654–1665 | Ambas | Reconstrucción puede perder ajustes | Identidad de ajuste y control de revisión | D09 T26 |
| K05 P342:121–198 | Ambas | Copia compartida y borrado previo exponen líneas ajenas | Preparación aislada y publicación atómica | D09 T27 |
| K06 P259:399 | Ambas | Dos cierres pueden competir | Exclusión por ciclo y solicitud idempotente | D09 T30 |
| K07 P343:149–396 | Ambas | Resumen único no protege movimientos | Unicidad por origen y reverso trazable | D06 T28 |
| K08 P342:1807–1860 | Ambas | Selección por acreedor puede repetir o desplazar cuota | Asignación persistida por línea y bloqueo de saldo | D06 T29 |
| K09 B11 | E001 arrastre y E002 brecha | Fallo de lectura puede parecer cero | Distinguir error, ausencia y saldo confirmado | D05 T31 |
| K10 B16 y P567 | MASTER y ambas | Selección o reserva sin membresía probada | Fallar de forma cerrada y separar recursos | D10 T36 |

Orden sugerido de bloqueo para ensayos futuros. Primero identidad y aislamiento, después correspondencias y escala, finalmente publicación y reversión concurrente. Una diferencia crítica no resuelta impide certificar el flujo aunque pasen los casos del motor. Los riesgos altos y medios permanecen en las matrices 00–08 con sus pruebas.
