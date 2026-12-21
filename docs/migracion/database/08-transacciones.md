# Transacciones, reproceso y efectos persistentes

[Índice](README.md) · [Fuentes](06-migraciones.md) · [Flujo PHP](../inventario.md) · [Riesgos](10-riesgos-bd.md)

P342 es Payroll, P259 PayrollController, P343 PayrollAccumulationsProcessor y P386 PlanillaConceptCalculatorSecure. Las transacciones descritas son llamadas visibles en código. Faltan motor real, aislamiento, bloqueos y comportamiento de errores del servidor.

## Copia de reproceso

**S009:1795–1816 define una tabla permanente InnoDB**, con CREATE TABLE ordinario, utf8mb4 y utf8mb4_unicode_ci. No se detectaron PK, UNIQUE, FK ni índices en esa definición. El ID trae valor predeterminado cero. S017:58 sí emplea TEMPORARY para otra tabla, temp_employee_planillas. No se encontró creación temporal de temp_planilla_detalle en la ruta de ejecución.

| Ámbito | Aislamiento observado |
|---|---|
| Empresa | Depende de la base elegida por Database. Sin discriminador de empresa en la definición |
| Planilla | planilla_cabecera_id obligatorio. Se usa al llenar la tabla, pero no en todos los SELECT ni al vaciarla |
| Empleado | employee_id se usa para el salario y JOIN. No identifica una ejecución |
| Conexión | Una tabla ordinaria puede compartirse entre sesiones de la misma base |
| Usuario y ejecución | Sin identificador dedicado ni filtro de usuario o ejecución localizado |

1. P342:94–108 abre transacción y elige la copia solo si se usa sueldo previo sin validar situación.
2. P342:121–131 ejecuta TRUNCATE de toda la copia y vuelve a abrir transacción. En MySQL una tabla ordinaria está sujeta a confirmación implícita por TRUNCATE. La recuperación llama a inTransaction en el contenedor Database, método no localizado en esa clase.
3. P342:137–158 ejecuta INSERT de SELECT * desde planilla_detalle filtrado por cabecera. Cuenta el contenido completo de la copia y elimina de **planilla_detalle** las líneas de la cabecera. No se observó DELETE filtrado sobre la copia en las siete referencias PHP.
4. P342:163–198 selecciona empleados desde la copia y toma el importe salarial mayor que coincida por nombre o descripción, multiplicado por dos. La subconsulta filtra empleado sin exigir cabecera. La consulta de empleados tampoco filtra cabecera.
5. P342:478–527 omite commits por empleado para esa rama. Tras el commit final o al manejar error vuelve a intentar TRUNCATE. Un rollback del cálculo no restaura un TRUNCATE previo.

**Diferencia comprobada.** S009:1505 y 1796 tienen 19 columnas con iguales nombres y orden. Las intercalaciones difieren. S091 y S101 cambian nombres o tipos del detalle, entre ellos referencia_valor decimal a unidad VARCHAR(50). No se encontró ALTER equivalente de la copia. Un cambio solo de nombre no impide SELECT * posicional. Sí pueden afectar el resultado las diferencias de orden, cardinalidad y conversión de tipo. Confirmar por ordinal antes de considerar segura la copia.

## Matriz de escritura

| Operación | Tablas escritas | Límite visible y exposición |
|---|---|---|
| Procesamiento | planilla_cabecera, planilla_detalle, employee_manual_concepts | P259:343–365 puede actualizar tipo antes de P342:94. P342:217–219 borra detalle. P342:478–498 confirma por empleado con inserciones en modo normal y al final estado y manuales. Un rollback posterior no cubre empleados confirmados |
| Regeneración | planilla_detalle | P259:1654–1665,1752–1767,1867–1982 borra y reconstruye un empleado dentro de una transacción propia. Verificar errores por concepto y conservación de ajustes |
| Reprocesamiento | planilla_cabecera, planilla_detalle, temp_planilla_detalle y manuales | P342:1169–1213 puede borrar detalle y cambia a pendiente antes de processPayroll. Intenta restaurar estado al capturar excepción. P342:527 puede devolver falso sin disparar ese manejador |
| Acumulación | acumulados_por_empleado, acumulados_por_planilla, planilla_cabecera | P343:83–118,149–249,257–396,445–463 borra y reinserta por planilla. Depende de transacción exterior cuando proviene del cierre |
| Cierre | Tablas de acumulación, loan_installments, loans y planilla_cabecera | P259:399 comprueba estado antes de P342:711–738. Se acumula, aplican cuotas y actualiza estado en una transacción. No se localizó en esa secuencia un bloqueo explícito que garantice exclusión entre dos cierres |
| Aplicación de préstamos | loan_installments y loans | P342:1792–1881,1953–1970 se ejecuta dentro del cierre. Actualiza por ID de cuota y luego comprueba si quedan pendientes |
| Reversión de préstamos | loan_installments y loans | P342:1894–1931,1987–2003 limpia planilla y paid_date, vuelve a pendiente y puede reactivar el préstamo. La cobertura depende del llamador |
| Reapertura del controlador | Ambos acumulados, cuotas, préstamos, cabecera y planilla_auditoria si existe | P259:2532–2564,2698–2767,2816–2841 revierte antes de abrir la transacción de estado. Audita después de confirmar |
| Reapertura del modelo | loan_installments, loans, planillas_acumulados_consolidados, acumulados_por_planilla y cabecera | P342:754–827 abre transacción antes de revertir. El conjunto de borrado difiere del controlador, en particular para acumulados_por_empleado |
| Anulación | planilla_conceptos, planilla_detalle y planilla_cabecera | P342:843–866 usa DELETE con JOIN por cabecera_id y pone totales a cero. No se observa en ese método reversión de acumulados o préstamos. Verificar admisibilidad por estado |
| Regreso a pendiente | Detalle, acumulados, cabecera y auditoría | P259:2414–2431 borra antes y audita después. P259:2663–2679 agrupa llamadas dentro de la transacción. P259:2856–2928 incluye alternativas de borrado |

### Escrituras indirectas según la variante

En S184:245–291, los triggers posteriores a INSERT y UPDATE consultan el detalle por NEW.cabecera_id y actualizan tres totales en la cabecera. En esa familia, una escritura del detalle puede afectar también a la cabecera dentro de la misma operación. No se observó una acción equivalente para DELETE en esos dos triggers. El instalador S009:1505–1532 usa planilla_cabecera_id y líneas por concepto. S011 instala triggers de asistencia, sin esos dos triggers de nómina. Verificar en B el evento, la tabla y el cuerpo de cada disparador antes de atribuir esos efectos a la regeneración o al reproceso en una empresa.

## Cuota calculada frente a descuento aplicado

| Vía | Criterio observado | Identidad conservada |
|---|---|---|
| Masivo P386:796–862 | Empleado, acreedor, préstamo activo, cuota pendiente o generada. Con fechas usa rango inclusivo, sin fechas lo omite. Orden por vencimiento y número, LIMIT 1 | La fórmula devuelve importe |
| Individual P259:1733–1767,3440–3478 | Rama especial de CUOTAPRESTAMO, todas las elegibles en rango y una inserción por importe positivo | Se pasa el importe sin ID de cuota al detalle |
| Cierre P342:1807–1860 | Combinaciones DISTINCT de descuento positivo con acreedor. Busca primera pendiente por empleado y acreedor, sin exigir período ni igualdad de importe | Identifica la cuota elegida en ese momento y la relaciona con la cabecera |
| Reapertura P342:1894–1924 | Todas las pagadas de esa planilla | Desvincula la cabecera sin reconstruir una correspondencia con detalle |

**Riesgo inferido.** Dos descuentos idénticos pueden colapsar bajo DISTINCT. Dos préstamos de un acreedor o una cuota atrasada pueden originar una asociación distinta en el cierre. No se afirma que haya ocurrido. La futura validación debe incluir casos de igualdad de importes, distinta fecha y múltiples cuotas.

**Efectos externos.** La solicitud devuelve un aviso de inicio y la interfaz consulta progreso. No se identificó envío de correo, archivo bancario ni solicitud contable directa en estas transacciones. Las salidas independientes descritas en M00.1 y los posibles efectos de triggers instalados no quedan cubiertos por esta observación.
