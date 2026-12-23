# Riesgos funcionales por flujo

[Índice B](README.md) · [Inventario A](../README.md) · [Fuentes S y P](../06-migraciones.md)

## Riesgos potenciales y pruebas de salida

Ningún incidente productivo confirmado. Crítico significa posible cruce de empresa, pérdida, duplicación o alteración de resultados. Alto implica un flujo bloqueado o resultado parcial que requiere conciliación. Medio afecta mantenibilidad o rendimiento por verificar. Bajo se limita a presentación sin cambio de lógica identificado. Los casos B enlazan con las [evidencias](08-personalizaciones-empresariales.md). Los códigos de prueba proceden del [apartado 5 del plan](../../../../INNOVA-Planillas-Migracion.md).

| Flujo | Gravedad | Mecanismo y evidencia | Verificación necesaria |
|---|---|---|---|
| Procesamiento masivo | Crítico | B01–02. P342:236–244 selecciona por texto e ID y usa position frente a FK de posiciones. P342:375,448 redondea a cuatro decimales y monto admite DECIMAL(10,2). | REG-01 por empleado y concepto, cotejar plaza, escala intermedia y monto publicado. |
| Regeneración individual | Crítico | P259:1654–1665,1752–1767,1867–1982 elimina y reconstruye detalle. La vía individual considera cuotas distintas del cálculo masivo. | Interrumpir tras borrado, reintentar y comparar selección, cambios manuales y líneas con el cálculo masivo. |
| Reprocesamiento | Crítico | B15. TRUNCATE sobre tabla compartida, sin índice ni identidad de ejecución. Copia posicional incompatible en columna 19. | Dos cabeceras a la vez, interrupción, texto no numérico y lectura por empleado sin cruce. Verificar recuperación antes de borrar el original. |
| Cierre y reapertura | Crítico | P259:399 y P342:706–766. Estado leído antes de cambios y varias vías de reversión en A. Ninguna clave de detalle demuestra idempotencia. | CIE-01 con dos cierres, fallo tras confirmar y reapertura. Contar cuotas, acumulados y eventos una sola vez. |
| Anulación | Alto | P342:849–857 requiere planilla_conceptos y cabecera_id en detalle. No aparecen. El ENUM de cabecera acepta PENDIENTE, PROCESADA y CERRADA, sin ANULADA. | Validar qué vía se utiliza y cómo queda la transacción si se rechaza el cambio. |
| Acumulados | Crítico | B08. Unicidad por empleado y planilla en acumulados_por_planilla, sin UNIQUE equivalente por línea en acumulados_por_empleado. S094 no se refleja. | Doble cálculo, reversión y conciliación por frecuencia y concepto antes de totalizar. |
| Préstamos | Crítico | B10. Índice no único por préstamo y número de cuota. P386:837,851 y P259:3471 incluyen generada, fuera del dominio pendiente, pagada, anulada. | ACR-01 con cuotas simultáneas, diciembre y saldo final. Confirmar estado realmente aceptado. |
| Acreedores y deducciones | Crítico | P342:1807–1860 reasigna por empleado y acreedor, sin FK entre línea y cuota. loan_installments.planilla_id puede pasar a NULL por borrado. | Dos préstamos del mismo acreedor y una deducción parcial. Conciliar cuota seleccionada, descuento, apertura y reversión. |
| Vacaciones | Crítico | B11. P385::VACATION_BALANCE puede devolver cero por excepción si la tabla no está disponible en E002. La alternativa sin fila se comporta distinto. | VAC-01 con arrastre y compensación, probar fallo de lectura separado de saldo cero. |
| Décimo tercer mes | Crítico | B09. Dependencia de código, frecuencia, clasificación y período. v_xiii_mes_empleados aparece en ambas. | XIII-01 con cambio de año, cruce de períodos y ajuste incluido una sola vez. |
| Liquidaciones | Alto | P251:90,139,270,745 usa plaza y situaciones fijas. Las dos familias de posición pueden resolver cargos distintos. | LIQ-01 con cambio de cargo, baja, reingreso y contraste del PDF P252:107. |
| Asistencia | Crítico | B03, B05 y B06. Procedimiento de duplicados sin declaración en E002, tablas de integración sin declaración en E001 y selección por marca. | ASI-02 con dispositivo y lote repetidos, eventos tardíos, ausencia y fallo explícito. |
| Horas extra | Alto | B04 y B07. Dependencia de pausa, supervisor y aprobador, más triggers previos de cálculo y validación. | ASI-01 con cuatro marcas, dos horas pendientes, rechazo y aprobación. Medir minutos antes de importes. |
| Fórmulas | Crítico | P386:563–642 y B09–11. Conversión a float, ramas especiales y posibles retornos a cero por error. | FOR-01 y prueba de fallo de dependencia. Conservar fórmula, versión, escala y traza. |
| Comprobantes | Alto | B12. La plantilla usa datos de la institución y puede mostrar campos diferentes según perfil. | Muestras sintéticas por rol y empresa, validar importes, moneda, permisos y paginación. |
| Reportes e integraciones | Alto | P348:56–132 espera otra familia de conceptos. B13 depende de adaptadores y selección de empresa. | Comparar detalle y totales de exportación con destinos simulados, verificar acuse antes de reintentar. |
| Aislamiento entre empresas | Crítico | B16. Resolución por selector o sesión, índice no único de slug, conexión predeterminada y reserva en P567:119–156. | TEN-01 con IDs repetidos, empresa suspendida, sesión cambiada y fallo de MASTER. Verificar recursos y tareas en segundo plano. |
| Índices repetidos | Medio | E001 repite índices de cargo, función y departamento. En ambas hay repeticiones en acumulados_por_planilla y cuentas_contables. | Verificar planes y costo de escritura antes de cualquier retirada. |
| Texto de rechazo | Bajo | trg_overtime_rejection_reason solo difiere en el mensaje tras normalizar. | Confirmar que ninguna integración interpreta el texto como código. |

## Evidencia crítica del reproceso

P342:121–158 copia por posición con SELECT * antes de retirar el detalle. Las dos extracciones tienen 19 campos en origen y destino. La posición 1 conserva id pero cambia autoincremento y predeterminado. La 7 mueve departamento_id a organigrama_id con tipo coincidente. La 19 mueve unidad VARCHAR(50) a referencia_valor DECIMAL(10,2). Según contenido y modo SQL podría haber rechazo o conversión. Sin datos ni modo efectivo se desconoce el resultado. El riesgo de cruce entre ejecuciones existe además de la conversión, porque P342:163–198 consulta la copia sin filtrar siempre la cabecera.

Ver [límites de transacción de A](../08-transacciones.md) y [análisis de precisión](../07-consultas-sql.md). No se ejecutó ninguna prueba de nómina ni se estableció una regla salarial nueva.
