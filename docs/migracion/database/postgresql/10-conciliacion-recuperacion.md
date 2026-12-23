# M00.2-C · Conciliación y recuperación

[Índice](README.md) · [Siguiente · Matriz de riesgos](11-matriz-riesgos.md)

## C.9 · D09 y D11

[Plan, apartados 5 y 7](../../../../INNOVA-Planillas-Migracion.md) · [Riesgos B](../validacion/10-riesgos-funcionales.md). Ambas instalaciones, impacto crítico por posibles omisiones o duplicaciones. Confianza alta en las rutas divergentes, resultados reales desconocidos.

```mermaid
flowchart LR
  P[Referencia PHP aislada] --> K[Traducir claves]
  G[Ensayo de destino] --> K
  K --> L[Detectar repetidos y faltantes]
  L --> D[Comparar línea y origen]
  D --> S[Concepto y empleado y período]
  S --> V{Diferencias justificadas}
  V -->|No| R[Retener ejecución]
  V -->|Sí| A[Revisión de nómina]
```

La clave incluye empresa, período, tipo y planilla, empleado, concepto y línea original. Comparar ejecuciones emparejadas mediante equivalencias. Identificar duplicados antes de unir ambos sentidos, separar faltantes y sobrantes y registrar moneda, versiones, valor PHP, valor candidato y diferencia candidato menos PHP. Comparar ajustes, bases, cantidades, clasificación, redondeo, neto, movimientos y saldo de apertura más movimientos contra cierre. Un total compensado no resuelve dos líneas divergentes. T38 cubre esta condición.

| Fallo | Acción y condición de salida | Prueba |
|---|---|---|
| Corte de lote | Verificar marca transaccional y reanudar con misma instantánea, repetir conteos y equivalencias | T33 |
| Fallo de publicación | Mantener versión previa visible, preservar ajustes y corregir en nueva ejecución | T26 T27 |
| Confirmación incierta | Consultar operación persistida, verificar un cierre, un conjunto de movimientos y acuses | T30 T35 |
| Reapertura | Compensar una vez contra el movimiento original, comprobar acumulados, saldos y auditoría | T34 |
| Fallo de aislamiento | Suspender acceso, trabajos y entregas del ámbito, conservar trazas protegidas y conciliar ambas empresas | T36 |

En un futuro ensayo usar dobles para correo, banco, contabilidad y asistencia. PHP sigue como único escritor operativo por empresa hasta M09. Exigir restauración ensayada y ventana acordada. Congelar PHP y drenar colas antes de sincronizar, verificar destino solo lectura y obtener decisión de nómina y operaciones. Antes de nuevas escrituras Go se puede cancelar y reanudar PHP con entradas retenidas controladas. Después, detener ambos escritores, conciliar movimientos, acuses y eventos, ensayar la sincronización inversa o corregir hacia adelante con aprobación. No redirigir automáticamente.
