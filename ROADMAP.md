# INNOVA Planillas · Hoja de ruta

**Meta** · Migrar por empresa desde PHP y MySQL a Go, PostgreSQL y React con TanStack. Cada empresa debe poder reproducir sus comprobantes históricos, explicar cada monto y cerrar una planilla sin duplicar movimientos.

El [plan de migración](INNOVA-Planillas-Migracion.md) define el procedimiento técnico. [TODOS.md](TODOS.md) concentra el avance diario. Cada fase se acepta cuando sus tareas tienen evidencia y se cumple su criterio de salida.

## Secuencia de trabajo

```mermaid
flowchart TD
    A["M00 Inventario"] --> B["M01 Resultados de referencia"]
    A --> C["M02 Base técnica"]
    B --> D["M03 Empleados"]
    C --> D
    D --> E["M04 Asistencia"]
    E --> F["M05 Fórmulas"]
    F --> G["M06 Cierre"]
    G --> H["M07 Prestaciones e integraciones"]
    H --> I["M08 Ensayo paralelo"]
    I --> J{"¿Aprueban nómina y operaciones?"}
    J -->|Sí| K["M09 Corte por empresa"]
    J -->|No| L["Resolver diferencias"]
    L --> I
```

## Hitos y decisiones

| Hito | Evidencia que se revisa | Decisión |
|---|---|---|
| M00 | Variantes de esquema, funciones y reportes por cliente | Estimar esfuerzo y seleccionar candidatos al piloto |
| M03 | Importación repetible y edición auditada en dos empresas sintéticas | Revisar alcance y calendario con un flujo completo |
| M06 | Comparador monetario, pruebas de interrupción y cierre simultáneo | Aceptar el motor ordinario antes de las prestaciones |
| M08 | Dos períodos ordinarios como objetivo inicial, casos especiales históricos y restauración cronometrada | Aprobar el corte o devolver las diferencias al módulo afectado |
| M09 | Primer cierre del piloto conciliado y acta por empresa | Ampliar por grupos o detener la expansión |

## Criterios de salida por fase

### M00 · Inventario del sistema actual

**Requisito** · Lectura de `S:\laragon60\www\planilla-innova` desde `S:\chatgpt\innova-planillas`. **Tareas** · M00.1 a M00.3.

Inventario trazable desde cada operación crítica hasta sus tablas, dependencias y responsable funcional. Toda ausencia de evidencia queda identificada.

### M01 · Línea base de resultados

**Requisito** · M00. **Tareas** · M01.1 a M01.3.

El comparador detecta las cinco situaciones correctamente. Nómina identifica las reglas dudosas antes de portarlas.

### M02 · Base técnica

**Requisito** · M00. **Tareas** · M02.1 a M02.3.

Un entorno nuevo arranca desde instrucciones reproducibles. Un usuario de A solo accede a los datos autorizados de A, incluso al cambiar de sesión o reutilizar un worker.

### M03 · Primera funcionalidad completa

**Requisito** · M01 y M02. **Tareas** · M03.1 a M03.3.

Importar dos veces produce los mismos registros y saldos. Una edición autorizada se ve tras recargar y deja evidencia de auditoría.

### M04 · Asistencia y calendario

**Requisito** · M03. **Tareas** · M04.1 a M04.3.

Repetir una sincronización conserva los mismos eventos y totales. Cada diferencia queda localizada por fecha y regla.

### M05 · Conceptos y motor de fórmulas

**Requisito** · M04. **Tareas** · M05.1 a M05.3.

Todas las fórmulas activas del piloto tienen una prueba y una traza reproducible. Una fórmula inválida impide publicar el cálculo afectado.

### M06 · Planilla ordinaria y cierre

**Requisito** · M05. **Tareas** · M06.1 a M06.4.

Dos solicitudes concurrentes producen un único cierre efectivo. El reproceso autorizado conserva el historial y deja los saldos esperados sin repetir deducciones.

### M07 · Prestaciones e integraciones

**Requisito** · M06. **Tareas** · M07.1 a M07.3.

Nómina aprueba los casos especiales y formatos del piloto. Cada efecto externo tiene un único emisor y una prueba de recuperación.

### M08 · Ensayo paralelo

**Requisito** · M07. **Tareas** · M08.1 a M08.3.

Cero diferencias monetarias sin explicar, cero registros críticos ausentes o duplicados, restauración probada y tiempos dentro de la ventana acordada.

### M09 · Corte por empresa

**Requisito** · M08 y decisión operativa. **Tareas** · M09.1 a M09.3.

Cada empresa tiene acta de conciliación, responsable, fecha de cambio, primer cierre aprobado y decisión sobre conservación del origen.

## Control del cambio por empresa

PHP/MySQL conserva la escritura operativa hasta el corte. Durante el ensayo, Go procesa copias aisladas. Detener el cambio ante cruce de empresas, movimientos duplicados, faltantes críticos, importes sin justificar o agotamiento del tiempo de recuperación.

Antes de la primera escritura en Go puede retomarse PHP tras verificar el origen. Después, congelar ambos sistemas y conciliar movimientos y envíos. El retorno requiere una transferencia inversa ensayada. Seguir el apartado 7 del plan.

Registrar por empresa el identificador interno, revisión desplegada, lote final, último evento confirmado, autorización, emisor activo, primer cierre y decisión de continuidad. Mantener los datos personales fuera del registro.

Las fechas se estiman tras el inventario y se revisan en M03. El alcance inicial excluye cambios de reglas salariales, microservicios y funciones de IA dentro del producto.