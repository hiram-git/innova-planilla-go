# Bases operativas

[README](README.md) · [06-migraciones](06-migraciones.md) · [10-riesgos-bd](10-riesgos-bd.md)

## Variantes identificadas

| Familia | Objetos y evidencia | Interpretación |
|---|---|---|
| Instalación actual en código | S009 aporta 63 nombres de tabla. S010 y S011 contienen procedimientos y disparadores. S012 carga relaciones | WizardModel:193–246 selecciona estos archivos. No se da por probado su uso en cada empresa |
| Extensiones por empresa | S082–S128 aportan 13 nombres nuevos con CREATE, más el renombre de S085 y modificaciones | Sobresalen préstamos, turnos diarios, expedientes, campos adicionales, conceptos manuales y aprobaciones |
| Otras vías | P294:304 schema_migrations, S017:58 temp_employee_planillas, scripts en raíz de migrations y P273:112 system_logs | La tabla temporal de salarios sí usa TEMPORARY. La bitácora operativa puede crearse desde PHP |
| Alternativas | S005–S008, S184, S186, S190, consolidados y `databases/` | payrolls, payroll_employees y payroll_details pertenecen a otra familia de nombres. No se ha demostrado su obsolescencia en todas las empresas |

## Comparación de definiciones por fuente

Cada cantidad corresponde al CREATE indicado, antes de aplicar ALTER. Las fuentes representan variantes de instalación. El orden de los códigos S no establece una secuencia de despliegue.

| Objeto | Instalador S009 | Otra definición o migración | Relevancia para B |
|---|---|---|---|
| planilla_cabecera | 15 columnas, incluida frecuencia y campos de cierre y reapertura (1478–1498) | S007:373 tiene 10, S184:67 tiene 13 con totales, S190:439 tiene 9 | Verificar columnas disponibles y si se almacenan totales |
| planilla_detalle | 19 columnas, monto por concepto (1505–1532) | S190:464 tiene 17. S007:395 y S184:92 tienen 10 cada una, con distintas claves y granularidad | Comparar clave de cabecera, unicidad y ordinales con la copia |
| empleados | employees.tipo_planilla_id VARCHAR(255) entre 40 columnas (1033) | S007:226 y S190:273 declaran INT(11) y FK. S181:20–44 contempla retirar la FK y pasar a texto. El bloque de retorno S181:74–97 está comentado | No sumar la reversión comentada como FK instalada |
| acumulados_por_empleado | 11 columnas con frecuencia INT y tipo_acumulado VARCHAR(50) (24) | S141:42 contiene 14 con tipo_acumulado_id y frecuencia ENUM. S143:8 y S144:16 también tienen frecuencia ENUM | Distinguir códigos de texto, identificadores y periodicidad |
| acumulados_por_planilla | 20 columnas con frecuencia_id INT (53) | S143:39 contiene 21 con frecuencia ENUM. S144:39 tiene 20 pero también usa ENUM | La igualdad del recuento no prueba igualdad de estructura |
| planillas_acumulados_consolidados | 11 columnas con empleado, factor y montos por concepto (1538) | S060:47 tiene 10 con monto_total y monto_promedio DECIMAL(15,4) | Separar datos por empleado de agregados del período |

### Estados de cabecera y compatibilidad con PHP

| Declaración de estado | Valores estructurales permitidos |
|---|---|
| S009:1484, S068:9 y S160:9 | PENDIENTE, PROCESADA, CERRADA |
| S007:373 y S008:375 | NUEVA, PROCESANDO, PROCESADA, CERRADA, ANULADA |
| S184:67 y S132:67 | PENDIENTE, PROCESADA, CERRADA, ANULADA |
| S190:439 y S134:439 | PENDIENTE, PROCESADA, CANCELADA |
| S001:11 | borrador, procesada, cerrada, reabierta |

P342:68 crea en PENDIENTE, P342:488 procesa, P342:725 cierra y P342:857 asigna ANULADA. P259:2543 vuelve a PROCESADA al reabrir. **S009 no admite ANULADA en su ENUM**, mientras que S190 carece de CERRADA. No se comprobó si los esquemas desplegados tienen ampliaciones posteriores. En B se necesita el dominio completo, el valor predeterminado y el modo SQL efectivo. No se presume que CANCELADA equivalga a ANULADA.

## Planillas y claves incompatibles

- **Cabecera.** S009:1478–1498 tiene tipo, frecuencia, fechas, estado, fecha y usuario de cierre, indicador de acumulados y datos de reapertura. P259:2773–2829 comprueba tablas y campos antes de ciertas reversiones y auditorías. P343:445–463 actualiza fecha_cierre, usuario_cierre y acumulados_generados en el cierre. Confirmar disponibilidad y tipo del usuario por variante.
- **Detalle.** S009:1505–1532 usa `planilla_cabecera_id` indexado, PK id y FK a organigrama. La referencia a cabecera se observa en JOIN, sin FK para ese par en esta definición. S190:464 también declara `planilla_cabecera_id`. S007:395 y S008:397 usan `planilla_id` con unicidad por planilla, empleado y concepto. S184:92 usa `cabecera_id` con unicidad por cabecera y empleado. La anulación P342:849–853 utiliza esta última clave.
- **Conceptos.** S184:114 separa valores por `detalle_id` y `concepto_id` con referencias a detalle y concepto. S009 no crea planilla_conceptos. P342:364–375 inserta los conceptos directamente en detalle. No fusionar ambos niveles sin conocer el esquema real.
- **Auditoría.** S009:1460–1471 enlaza `planilla_id` a cabecera con borrado en cascada. P259:2820–2841 omite el registro si no encuentra la tabla. La retención histórica de transiciones al eliminar una cabecera debe verificarse.

## Acumulados

| Tabla | Granularidad, integridad y dependencia |
|---|---|
| acumulados_por_empleado | S009:24–46 tiene PK id, índices no únicos por empleado, concepto, planilla y período, y FK de frecuencia. S094 agrega tipo de planilla e índice. P343:153–232 permite varias salidas por concepto según factor y tipo. No se acredita unicidad de negocio |
| acumulados_por_planilla | S009:53–82 exige UNIQUE de employee_id y planilla_id y FK de frecuencia. P343:257–386 consolida por empleado. S002 y otras definiciones homónimas contienen variantes de importes y dimensiones |
| planillas_acumulados_consolidados | S009:1538 referencia cabecera, tipo, empleado y concepto. S060:47 y S159:47 incluyen UNIQUE por planilla, tipo y concepto sin empleado. P342:818 y P259:2905 contienen borrados. No forma parte de los dos destinos de escritura de P343:96–102 |
| conceptos_acumulados | S009:855 tiene UNIQUE por concepto y tipo, dos FK y factor DECIMAL(8,4). P343:29–55 transforma el código especial CONCEPTO en nombre de concepto. P253:660 y P262:3493 usan variantes singulares sin DDL localizado |
| tipos_acumulados | S009:1826 identifica por código único y PK. P343:33–37 restringe por activo. El vínculo histórico mediante tipo_acumulado textual puede no coincidir con un ID |
| empleados_acumulados_historicos | S009:935 y variantes S060, S141, S159. P342:1394–1407 consulta historia para XIII mes. P386:979–988 también consulta historia con planilla cero en acumulados_por_empleado |

**Clasificación sensible.** P343:270–317 utiliza los IDs 1, 2 y 3 como sueldo y descripciones para representación, seguro social, educativo e ISR. P253:657–661 toma un ID fijo adicional para acumulación de un concepto de préstamo. Un cambio de catálogo puede alterar totales aunque la suma de líneas permanezca igual. La coexistencia en S009 no demuestra que las distintas representaciones estén sincronizadas.

## Préstamos y descuentos

S093:2–25 crea préstamos por empleado y cuotas por préstamo con índice ordinario sobre préstamo y número. S096:5 y S102:11 vinculan préstamo y concepto a acreedor. S099:24–35 y S115:138–181 agregan la asociación de cuota a cabecera y la fecha de pago. La FK permite poner planilla_id a NULL al borrar la cabecera. Ese efecto no cambia por sí solo el estado de la cuota.

**No se localizó una clave directa cuota → detalle.** P259:1752–1767 pasa el importe de cada cuota a insertConceptDetail, cuya inserción (3519 en adelante) no conserva el ID de cuota. En el cierre P342:1807–1860 vuelve a seleccionarla. Véase la [comparación de cuatro operaciones](08-transacciones.md).

S093 declara generada, pagada y cancelada. S097:5–6 añade anulado. S099:11–12 pasa a pendiente, pagada y anulada. S115:43–65 contempla ampliar el dominio, cambiar generada a pendiente y convertir cancelada o anulado a anulada antes de restringir el ENUM. S118:5–6 declara pagado para el préstamo donde variantes previas utilizaban completado. Confirmar estados efectivos sin asumir que un cambio de ENUM convirtió correctamente datos anteriores.

## Organización y listas

- S009:1033 vincula employees.position_id con posiciones.id. S009:1569 contiene sueldo decimal y S009:1588 position.rate de tipo DOUBLE. P342:188,236 usa position, P385:55 usa posiciones, P218:1880 usa positions y P371:662 organizational_positions. Los dos últimos quedan sin definición localizada.
- S009:1033 define employees.tipo_planilla_id como VARCHAR(255). P342:243 usa FIND_IN_SET y P259:1476 compara por igualdad. S181 contiene una transformación histórica para listas. P342:264–268 selecciona tipos_planilla, frecuencias y situaciones de concepto, pero P342:1089–1155 consulta las relaciones normalizadas. Verificar listas, espacios, vacíos y correspondencia con tablas puente.
- S085 renombra partidas a cuentas_contables. S089–S091 y S104–S109 alteran o limpian nombres de organización. P342:191,239 enlaza partida_id con cuentas_contables. La definición previa apunta a partidas. El nombre de un índice no prueba que exista una FK.

El catálogo diferencia 92 nombres estructurales de empresa y 17 referencias pendientes. Los esquemas alternativos, el renombre, la tabla temporal y el historial de la CLI están incluidos en los 92.

## Catálogo de empresa

| Tabla | Módulo | Procedencia | Criticidad | Evidencia |
|---|---|---|---|---|
| [action_definitions](04-diccionario-datos.md#action_definitions) | Acceso | Alternativa o histórica | Alta | S039:30 |
| [acumulados_por_empleado](04-diccionario-datos.md#acumulados_por_empleado) | Acumulados | Instalador S009 | Crítica | S009:24 |
| [acumulados_por_planilla](04-diccionario-datos.md#acumulados_por_planilla) | Acumulados | Instalador S009 | Crítica | S002:10 |
| [admin](04-diccionario-datos.md#admin) | Acceso | Instalador S009 | Alta | S005:47 |
| [attendance](04-diccionario-datos.md#attendance) | Asistencia | Instalador S009 | Alta | S005:452 |
| [attendance_absence_log](04-diccionario-datos.md#attendance_absence_log) | Asistencia | Instalador S009 | Media | S009:131 |
| [attendance_alerts](04-diccionario-datos.md#attendance_alerts) | Asistencia | Instalador S009 | Alta | S009:163 |
| [attendance_api_config](04-diccionario-datos.md#attendance_api_config) | Asistencia | Instalador S009 | Alta | S009:214 |
| [attendance_calculations](04-diccionario-datos.md#attendance_calculations) | Asistencia | Instalador S009 | Alta | S009:244 |
| [attendance_concepts_mapping](04-diccionario-datos.md#attendance_concepts_mapping) | Asistencia | Instalador S009 | Alta | S009:309 |
| [attendance_detail](04-diccionario-datos.md#attendance_detail) | Asistencia | Instalador S009 | Alta | S009:346 |
| [attendance_devices](04-diccionario-datos.md#attendance_devices) | Asistencia | Instalador S009 | Alta | S009:396 |
| [attendance_file_imports](04-diccionario-datos.md#attendance_file_imports) | Asistencia | Instalador S009 | Alta | S009:433 |
| [attendance_header](04-diccionario-datos.md#attendance_header) | Asistencia | Instalador S009 | Alta | S009:471 |
| [attendance_raw_data](04-diccionario-datos.md#attendance_raw_data) | Asistencia | Instalador S009 | Alta | S009:505 |
| [attendance_records](04-diccionario-datos.md#attendance_records) | Asistencia | Instalador S009 | Alta | S009:529 |
| [attendance_sync_log](04-diccionario-datos.md#attendance_sync_log) | Asistencia | Instalador S009 | Media | S009:578 |
| [business_calendar](04-diccionario-datos.md#business_calendar) | Asistencia | Instalador S009 | Alta | S009:608 |
| [calendar_sync_log](04-diccionario-datos.md#calendar_sync_log) | Asistencia | Instalador S009 | Media | S009:633 |
| [cargos](04-diccionario-datos.md#cargos) | Organización | Instalador S009 | Alta | S005:109 |
| [cashadvance](04-diccionario-datos.md#cashadvance) | Descuentos | Instalador S009 | Crítica | S007:78 |
| [companies](04-diccionario-datos.md#companies) | Plataforma | Instalador S009 | Alta | S004:2 |
| [concepto](04-diccionario-datos.md#concepto) | Conceptos | Instalador S009 | Crítica | S005:216 |
| [concepto_frecuencias](04-diccionario-datos.md#concepto_frecuencias) | Conceptos | Instalador S009 | Crítica | S005:260 |
| [concepto_situaciones](04-diccionario-datos.md#concepto_situaciones) | Conceptos | Instalador S009 | Crítica | S005:273 |
| [concepto_tipos_planilla](04-diccionario-datos.md#concepto_tipos_planilla) | Conceptos | Instalador S009 | Crítica | S005:247 |
| [conceptos_acumulados](04-diccionario-datos.md#conceptos_acumulados) | Acumulados | Instalador S009 | Crítica | S009:855 |
| [creditors](04-diccionario-datos.md#creditors) | Descuentos | Instalador S009 | Crítica | S005:335 |
| [creditors_table](04-diccionario-datos.md#creditors_table) | Descuentos | Instalador S009 | Crítica | S007:199 |
| [cuentas_contables](04-diccionario-datos.md#cuentas_contables) | Organización | Renombre S085 | Alta | P262:1053, P322:17, P322:62 |
| [deductions](04-diccionario-datos.md#deductions) | Descuentos | Instalador S009 | Crítica | S005:352 |
| [departments](04-diccionario-datos.md#departments) | Organización | Alternativa o histórica | Alta | S005:96 |
| [empleados_acumulados_historicos](04-diccionario-datos.md#empleados_acumulados_historicos) | Acumulados | Instalador S009 | Crítica | S009:935 |
| [employee_additional_field_values](04-diccionario-datos.md#employee_additional_field_values) | Personal | Migración tenant | Alta | S119:27 |
| [employee_additional_fields](04-diccionario-datos.md#employee_additional_fields) | Personal | Migración tenant | Alta | S119:10 |
| [employee_daily_schedules](04-diccionario-datos.md#employee_daily_schedules) | Asistencia | Migración tenant | Alta | S095:1 |
| [employee_file_attachments](04-diccionario-datos.md#employee_file_attachments) | Personal | Migración tenant | Alta | S108:32 |
| [employee_file_subtypes](04-diccionario-datos.md#employee_file_subtypes) | Personal | Migración tenant | Media | S103:21 |
| [employee_file_types](04-diccionario-datos.md#employee_file_types) | Personal | Migración tenant | Media | S103:9 |
| [employee_files](04-diccionario-datos.md#employee_files) | Personal | Migración tenant | Alta | S108:8 |
| [employee_manual_concepts](04-diccionario-datos.md#employee_manual_concepts) | Conceptos | Migración tenant | Crítica | S113:10 |
| [employee_payroll_salaries](04-diccionario-datos.md#employee_payroll_salaries) | Personal | Instalador S009 | Crítica | S009:965 |
| [employee_terminations](04-diccionario-datos.md#employee_terminations) | Liquidaciones | Instalador S009 | Crítica | S009:994 |
| [employees](04-diccionario-datos.md#employees) | Personal | Instalador S009 | Crítica | S005:288 |
| [frecuencias](04-diccionario-datos.md#frecuencias) | Conceptos | Instalador S009 | Crítica | S005:191 |
| [funciones](04-diccionario-datos.md#funciones) | Organización | Instalador S009 | Alta | S005:131 |
| [liquidation_calculations](04-diccionario-datos.md#liquidation_calculations) | Liquidaciones | Instalador S009 | Crítica | S009:1158 |
| [liquidation_config](04-diccionario-datos.md#liquidation_config) | Liquidaciones | Instalador S009 | Crítica | S009:1186 |
| [liquidation_history](04-diccionario-datos.md#liquidation_history) | Liquidaciones | Instalador S009 | Crítica | S009:1214 |
| [loan_installments](04-diccionario-datos.md#loan_installments) | Descuentos | Migración tenant | Crítica | S093:16 |
| [loans](04-diccionario-datos.md#loans) | Descuentos | Migración tenant | Crítica | S093:2 |
| [menu_items](04-diccionario-datos.md#menu_items) | Acceso | Instalador S009 | Media | S007:302 |
| [nomina_transacciones](04-diccionario-datos.md#nomina_transacciones) | Planillas | Alternativa o histórica | Crítica | S132:132 |
| [organigrama](04-diccionario-datos.md#organigrama) | Organización | Instalador S009 | Alta | S007:322 |
| [overtime](04-diccionario-datos.md#overtime) | Asistencia | Instalador S009 | Alta | S007:347 |
| [overtime_approval_history](04-diccionario-datos.md#overtime_approval_history) | Asistencia | Migración tenant | Alta | S042:94 |
| [overtime_approvals](04-diccionario-datos.md#overtime_approvals) | Asistencia | Migración tenant | Alta | S042:14 |
| [partidas](04-diccionario-datos.md#partidas) | Organización | Instalador S009 | Alta | S005:120 |
| [partidas_presupuestarias](04-diccionario-datos.md#partidas_presupuestarias) | Organización | Migración tenant | Alta | S084:7 |
| [payroll_attendance_details](04-diccionario-datos.md#payroll_attendance_details) | Asistencia | Instalador S009 | Alta | S009:1351 |
| [payroll_attendance_summary](04-diccionario-datos.md#payroll_attendance_summary) | Asistencia | Instalador S009 | Alta | S009:1394 |
| [payroll_details](04-diccionario-datos.md#payroll_details) | Planillas | Alternativa o histórica | Crítica | S005:422 |
| [payroll_employees](04-diccionario-datos.md#payroll_employees) | Planillas | Alternativa o histórica | Crítica | S005:400 |
| [payrolls](04-diccionario-datos.md#payrolls) | Planillas | Alternativa o histórica | Crítica | S005:374 |
| [planilla_auditoria](04-diccionario-datos.md#planilla_auditoria) | Planillas | Instalador S009 | Crítica | S001:25 |
| [planilla_cabecera](04-diccionario-datos.md#planilla_cabecera) | Planillas | Instalador S009 | Crítica | S007:373 |
| [planilla_conceptos](04-diccionario-datos.md#planilla_conceptos) | Planillas | Alternativa o histórica | Crítica | S132:114 |
| [planilla_detalle](04-diccionario-datos.md#planilla_detalle) | Planillas | Instalador S009 | Crítica | S007:395 |
| [planillas_acumulados_consolidados](04-diccionario-datos.md#planillas_acumulados_consolidados) | Acumulados | Instalador S009 | Crítica | S009:1538 |
| [posiciones](04-diccionario-datos.md#posiciones) | Organización | Instalador S009 | Alta | S005:151 |
| [position](04-diccionario-datos.md#position) | Organización | Instalador S009 | Alta | S005:142 |
| [role_actions](04-diccionario-datos.md#role_actions) | Acceso | Alternativa o histórica | Alta | S039:10 |
| [role_permissions](04-diccionario-datos.md#role_permissions) | Acceso | Instalador S009 | Alta | S007:456 |
| [roles](04-diccionario-datos.md#roles) | Acceso | Instalador S009 | Alta | S007:473 |
| [route_permissions](04-diccionario-datos.md#route_permissions) | Acceso | Instalador S009 | Alta | S007:488 |
| [schedules](04-diccionario-datos.md#schedules) | Asistencia | Instalador S009 | Alta | S005:83 |
| [schema_migrations](04-diccionario-datos.md#schema_migrations) | Plataforma | CLI por empresa | Crítica | P294:304 |
| [situaciones](04-diccionario-datos.md#situaciones) | Conceptos | Instalador S009 | Crítica | S005:203 |
| [system_logs](04-diccionario-datos.md#system_logs) | Plataforma | Alternativa o histórica | Media | S005:470 |
| [system_settings](04-diccionario-datos.md#system_settings) | Plataforma | Alternativa o histórica | Alta | S005:491 |
| [temp_employee_planillas](04-diccionario-datos.md#temp_employee_planillas) | Personal | Temporal de migración | Alta | S017:58 |
| [temp_planilla_detalle](04-diccionario-datos.md#temp_planilla_detalle) | Planillas | Instalador S009 | Crítica | S009:1796 |
| [tipos_acumulados](04-diccionario-datos.md#tipos_acumulados) | Acumulados | Instalador S009 | Crítica | S009:1826 |
| [tipos_planilla](04-diccionario-datos.md#tipos_planilla) | Conceptos | Instalador S009 | Crítica | S005:180 |
| [users](04-diccionario-datos.md#users) | Acceso | Alternativa o histórica | Alta | S005:29 |
| [vacation_annual_balances](04-diccionario-datos.md#vacation_annual_balances) | Vacaciones | Instalador S009 | Crítica | S009:1876 |
| [vacation_balances](04-diccionario-datos.md#vacation_balances) | Vacaciones | Alternativa o histórica | Crítica | S063:104 |
| [vacation_calculations](04-diccionario-datos.md#vacation_calculations) | Vacaciones | Instalador S009 | Crítica | S009:1899 |
| [vacation_calendar](04-diccionario-datos.md#vacation_calendar) | Vacaciones | Instalador S009 | Crítica | S009:1920 |
| [vacation_general_totals](04-diccionario-datos.md#vacation_general_totals) | Vacaciones | Alternativa o histórica | Crítica | S180:60 |
| [vacation_policies](04-diccionario-datos.md#vacation_policies) | Vacaciones | Instalador S009 | Crítica | S009:1941 |
| [vacation_requests](04-diccionario-datos.md#vacation_requests) | Vacaciones | Instalador S009 | Crítica | S009:1970 |
| [positions](04-diccionario-datos.md#positions) | Organización | Referencia sin DDL | Alta | P218:1880, P218:1985, P262:3521 |
| [concepto_acumulados](04-diccionario-datos.md#concepto_acumulados) | Acumulados | Referencia sin DDL | Crítica | P253:660 |
| [concepto_acumulado](04-diccionario-datos.md#concepto_acumulado) | Acumulados | Referencia sin DDL | Crítica | P262:3493 |
| [concept_changes](04-diccionario-datos.md#concept_changes) | Conceptos | Referencia sin DDL | Crítica | P320:775, P320:805 |
| [conceptos](04-diccionario-datos.md#conceptos) | Conceptos | Referencia sin DDL | Crítica | P322:41, P322:63, S143:8, S198:8 |
| [payroll_concepts](04-diccionario-datos.md#payroll_concepts) | Planillas | Referencia sin DDL | Crítica | P348:56, P348:83, P348:107 |
| [concepts](04-diccionario-datos.md#concepts) | Conceptos | Referencia sin DDL | Crítica | P348:84, P348:108, P348:132, S207:48 |
| [organizational_positions](04-diccionario-datos.md#organizational_positions) | Organización | Referencia sin DDL | Alta | P371:662 |
| [concept_types](04-diccionario-datos.md#concept_types) | Conceptos | Referencia sin DDL | Crítica | P544:161 |
| [employment_situations](04-diccionario-datos.md#employment_situations) | Conceptos | Referencia sin DDL | Crítica | P544:180 |
| [payment_frequencies](04-diccionario-datos.md#payment_frequencies) | Conceptos | Referencia sin DDL | Crítica | P544:190 |
| [permissions](04-diccionario-datos.md#permissions) | Acceso | Referencia sin DDL | Alta | P544:230, P544:237 |
| [empleados](04-diccionario-datos.md#empleados) | Personal | Referencia sin DDL | Alta | S060:72, S159:72 |
| [planillas](04-diccionario-datos.md#planillas) | Planillas | Referencia sin DDL | Crítica | S060:72, S159:72 |
| [horarios](04-diccionario-datos.md#horarios) | Asistencia | Referencia sin DDL | Alta | P216:72–106 |
| [monedas](04-diccionario-datos.md#monedas) | Conceptos | Referencia sin DDL | Crítica | P216:72–106 |
| [activity_logs](04-diccionario-datos.md#activity_logs) | Acceso | Referencia sin DDL | Media | P216:72–106 |
