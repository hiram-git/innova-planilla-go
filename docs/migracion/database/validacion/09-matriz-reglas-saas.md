# Matriz de reglas candidatas para el SaaS

[Índice B](README.md) · [Inventario A](../README.md) · [Fuentes S y P](../06-migraciones.md)

## Propuestas para validación funcional

Cada caso remite a la [evidencia y empresa afectada](08-personalizaciones-empresariales.md). La confianza mide la correspondencia técnica, no la aprobación de la regla ni su uso en producción. Alta indica lectura directa de código o DDL. Media requiere confirmar además el consumidor o alcance. El riesgo expresa severidad potencial de migración.

| ID | Módulo | Empresa | Categoría propuesta | Configuración o control candidato | Dependencias | Impacto monetario | Riesgo | Validación requerida | Confianza |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| B01 | Organización | Ambas | TENANT_CONFIGURATION | Perfil de organización y correspondencia de plazas | companies, empleados, cargos | Indirecto | Alto | Validar ficha, posición y comprobante para los dos perfiles. | Alta |
| B02 | Remuneración | Ambas | PAYROLL_POLICY | Precedencia de fuentes y criterios de inclusión por vigencia | Plaza, situación, salarios por tipo | Directo | Crítico | REG-01 y dos tipos simultáneos. Acordar fecha de referencia. | Alta |
| B03 | Marcación y bono | Ambas | TENANT_CONFIGURATION | Predeterminados de alta y reglas de elegibilidad separadas | Alta, importación, fórmulas | Posible | Alto | Comparar altas con campo omitido, sí y no. No atribuir un bono por defecto. | Alta |
| B04 | Jornada | E002 y brecha en E001 | ATTENDANCE_POLICY | Reglas de pausa por turno y excepción diaria | schedules y employee_daily_schedules | Directo | Alto | ASI-01 y ASI-02 con cuatro marcas, omisión y horario nocturno. | Alta |
| B05 | Duplicados | E001 y brecha en E002 | INTEGRATION | Declarar capacidad de deduplicación por adaptador y registrar fallo separado | attendance_records, dispositivos | Posible | Crítico | Repetir lote y distinguir fallo de consulta de cero duplicados. | Alta |
| B06 | Integración de asistencia | E002 y brecha en E001 | FEATURE_FLAG | Habilitar el flujo solo con dependencias verificadas y permiso | Resumen, detalle, aprobación | Directo | Crítico | Probar recálculo e indisponibilidad sin duplicar conceptos. | Alta |
| B07 | Alertas y horas extra | Ambas, objetos adicionales en E002 | LEGAL_POLICY | Límites por jurisdicción y vigencia, aprobación por rol | Calendario, jornada, supervisor | Posible | Alto | Validar límite y exceso con responsable legal, nunca deducir tasas del esquema. | Media |
| B08 | Acumulados | Ambas | BUSINESS_RULE | Catálogo de clasificaciones con equivalencias por versión | Conceptos, frecuencia, acumulados | Directo | Crítico | Conciliar por concepto ante renombre y cambio de ID. | Alta |
| B09 | Décimo tercer mes | Ambas | FORMULA | Expresión y períodos de devengo versionados por vigencia | Calendario, códigos y acumulados | Directo | Crítico | XIII-01, cambio de año y alias. Validar base y redondeo. | Alta |
| B10 | Préstamos y acreedores | Ambas | PAYROLL_POLICY | Mapa de conceptos y prioridad de cuotas por acreedor | Cuotas, estado, vencimiento y planilla | Directo | Crítico | ACR-01 con dos cuotas y reapertura. Acreditar identidad de cuota por línea. | Alta |
| B11 | Vacaciones | E001 y brecha en E002 | UNKNOWN | Fuente de saldo seleccionable tras conciliación aprobada | Saldo anual, período previo, solicitudes | Directo | Crítico | VAC-01 con saldo anterior, sin fila y tabla no disponible. | Alta |
| B12 | Comprobantes | Ambas | REPORT_TEMPLATE | Plantillas versionadas por tipo y empresa | Configuración, concepto y unidad | Presentación | Alto | Contrastar PDF y Excel saneados con totales y permisos. | Alta |
| B13 | Conectores | Ambas | INTEGRATION | Registro de adaptadores, ámbito y reintento por empresa | Calendario, identidades, archivos | Posible | Crítico | TEN-01 con dos empresas y destinos simulados. | Media |
| B14 | Cargos anteriores | E002 | LEGACY | Equivalencia de campos durante transición | Posiciones, liquidaciones y organigrama | Posible | Alto | Contrastar históricos, valores discordantes y uso en reportes. | Media |
| B15 | Copia de reproceso | Ambas | SCHEMA_DRIFT | Definir correspondencia explícita y aislar cada ejecución | Detalle, versión y concurrencia | Directo | Crítico | Reproceso concurrente y unidad no numérica con verificación de original. | Alta |
| B16 | Cierre y acceso | Ambas y MASTER | CORE | Membresía obligatoria y control de cierre único | Roles, versión y auditoría | Directo | Crítico | TEN-01 y CIE-01 con IDs de empleado coincidentes. | Alta |
| B17 | Extensiones de expediente | Ambas | TENANT_CONFIGURATION | Definición de campos por empresa con permisos por rol | Expediente, tipos y validadores | Sin evidencia directa | Medio | Probar configuración de tercera empresa sintética y acceso restringido. | Media |

## Criterio de diseño futuro

La configuración aprobada debe identificar empresa autorizada, versión, vigencia, aprobador y auditoría. Conservar la versión aplicada y sus entradas en cada cálculo. Simular los cambios con datos sintéticos y revalidar cierres previos. No condicionar el dominio al identificador de instalación. Una bandera de función tampoco concede permisos ni sustituye derechos del plan.

Separar el núcleo común de las variantes verificadas. SCHEMA_DRIFT, LEGACY y UNKNOWN requieren resolver estructura, uso e historia antes de convertir una diferencia en política. El mensaje de rechazo diferente y los índices repetidos se tratan como diferencias técnicas en la [comparación](05-comparacion-e001-e002.md), sin crear opciones comerciales para ellos. No se ha implementado ninguna configuración.
