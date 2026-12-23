# M00.2-C · Transacciones y concurrencia

[Índice](README.md) · [Siguiente · Arquitectura multiempresa](07-arquitectura-multiempresa.md)

## C.6 · Ambas instalaciones · D06 y D09

[Transacciones A](../08-transacciones.md) y [flujos B](../validacion/10-riesgos-funcionales.md). Confianza alta en llamadas visibles, media en exposición concurrente. El aislamiento efectivo MySQL sigue pendiente.

| Flujo y origen | Límite actual | Cambio candidato en PostgreSQL | Impacto y prueba |
|---|---|---|---|
| Masivo P342:217–219,478–498 | Borrado y confirmaciones por empleado, estado al final | Preparar versión separada, publicar solo si todas las líneas y versiones siguen válidas | C parcial T25 |
| Regeneración P259:1654–1982 | Transacción propia sustituye detalle, puede variar selección de cuotas | Conservar ajuste con autor, motivo y versión, detectar conflicto antes de sustituir empleado | C pérdida T26 |
| Reproceso P342:121–198,1169–1213 | Copia persistente global sin clave, lecturas por empleado y borrado previo, retorno falso posible | Ejecución inmutable por cabecera, proyección nominal y cambio atómico de versión activa | C cruce T27 |
| Acumulados P343:83–118,149–396 | Borra y reinserta, unicidad de resumen no cubre líneas | Movimientos por línea, clase y vigencia con reverso vinculado, reconstruir resumen | C duplicación T28 |
| Cuotas P386:796–862, P259:1733–1767, P342:1807–1860 | Una en masivo, varias en individual, cierre vuelve a elegir por acreedor tras DISTINCT | Persistir asignación línea–préstamo–cuota–fracción y verificar saldo bloqueado | C doble descuento T29 |
| Cierre P259:399, P342:711–738 | Estado leído antes, sin exclusión explícita localizada | Bloquear cabecera y revalidar estado y revisión en la misma transacción | C doble cierre T30 |
| Reapertura P259:2532–2564,2698–2767 y P342:754–827 | Alcance y momento de reversión difieren, auditoría posterior en una ruta | Una compensación autorizada por cierre original con auditoría transaccional | C saldo T34 |
| Anulación P342:843–866 | Claves y estado ANULADA sin correspondencia en B | Rechazar transición desconocida y acordar modelo antes de cancelar | A borrado T08 T34 |

## Protocolo candidato de cierre

```mermaid
flowchart TD
  A[Autorizar y abrir transacción TENANT] --> B[Reservar solicitud y comprobar huella]
  B -->|Ya confirmada e idéntica| C[Devolver resultado previo]
  B -->|Nueva| D[Bloquear cabecera y validar revisión]
  D --> E[Bloquear cuotas en orden estable]
  E --> F[Resultados y movimientos y estado]
  F --> G[Auditoría y eventos pendientes]
  G --> H[Confirmar]
  H --> I[Trabajo con acuse y deduplicación]
  D -->|Conflicto| J[Revertir]
```

Una solicitud repetida con contenido distinto falla. Una restricción independiente por cabecera y ciclo impide dos cierres aunque cambie la solicitud. Abrir nuevo ciclo solo tras reversión autorizada. Probar READ COMMITTED con bloqueo de fila y unicidad. Si una invariante abarca conjuntos cambiantes, evaluar SERIALIZABLE y reintentar toda la transacción ante 40001 o 40P01 con límite y espera. Un error previo al commit revierte también auditoría de éxito y eventos. Ante respuesta perdida consultar el registro de solicitud antes de repetir. Entrega externa potencialmente repetida, con clave estable y acuse del receptor simulado (T35).
