# Cobertura e integridad de las extracciones

[Índice B](README.md) · [Inventario A](../README.md) · [Fuentes S y P](../06-migraciones.md)

## Alcance y control estático

Corte documental del 21 de diciembre de 2026, sin fecha UTC certificada de captura. Solo se leyeron tres extracciones privadas. No se ejecutó SQL. Se reconocieron exclusivamente definiciones y alteraciones en el nivel superior. Los UPDATE de rutinas son instrucciones internas. Sin cargas independientes detectadas ni valores de negocio publicados.

| Medida | MASTER | E001 | E002 |
|---|---:|---:|---:|
| CREATE TABLE / ALTER TABLE | 2 / 4 | 79 / 200 | 78 / 200 |
| Columnas tras MODIFY | 34 | 940 | 995 |
| PK / UNIQUE adicionales / índices ordinarios | 2 / 3 / 8 | 77 / 36 / 262 | 77 / 35 / 266 |
| Índices simples / compuestos incluyendo PK y UNIQUE | 10 / 3 | 306 / 69 | 309 / 69 |
| FK / columnas AUTO_INCREMENT | 0 / 2 | 98 / 76 | 104 / 76 |
| DEFAULT ausente / NULL / literal / expresión temporal | 6 / 20 / 5 / 3 | 370 / 236 / 226 / 108 | 375 / 248 / 263 / 109 |
| Vistas / procedimientos / disparadores | 0 / 0 / 0 | 12 / 4 / 7 | 17 / 5 / 7 |
| Funciones almacenadas / eventos / CHECK / particiones visibles | 0 / 0 / 0 / 0 | 0 / 0 / 0 / 0 | 0 / 0 / 0 / 0 |
| ALTER con coma residual | 2 | 62 | 55 |
| utf8mb4 / utf8mb4_0900_ai_ci | 1 | 0 | 0 |
| utf8mb4 / utf8mb4_unicode_ci | 1 | 43 | 42 |
| utf8mb4 / utf8mb4_general_ci | 0 | 28 | 28 |
| latin1 / sin COLLATE explícita de tabla | 0 | 8 | 8 |

Sintaxis de familia MySQL, todas las tablas InnoDB. Versión de servidor, distribución, aplicación instalada, modo SQL, aislamiento, zona horaria y configuración global no verificables. La versión 3.5.18 de A procede del código. No se deduce la versión productiva del exportador.

## Integridad y método

1. Separar por delimitador activo y analizar columnas fuera de comillas y paréntesis anidados. Se verificaron finales de sentencia, paréntesis, retorno del delimitador, END de bloques y pares IF. No quedó un bloque abierto al final.
2. **119 ALTER tienen sintaxis aparente incompleta.** Tras AUTO_INCREMENT de columna queda una coma sin segunda acción. Ejemplos en MASTER líneas 60 y 63, E001 línea 1965 y E002 línea 2039. Se descartó únicamente ese separador en memoria para contar la cláusula legible. El patrón es compatible con retirar un contador de tabla. Se desconoce el contenido perdido. No se certifica que los archivos sean importables.
3. Integrar MODIFY sobre la columna previa y añadir índices y FK. Verificar columnas, prefijos como path(191), extremos, tipos y nulabilidad para SET NULL. Sin extremos inexistentes ni tipos incompatibles detectados en FK declaradas. No se validaron filas, huérfanos, duplicados ni ejecución.
4. Comparar por tabla y columna conservando orden, signo, tipo, precisión, escala, dominio ENUM, nulabilidad, expresión y DEFAULT. Para índices se conserva clase, orden, prefijo y multiplicidad. Se excluyen como criterio funcional nombres de índices, formato, contadores, calificadores físicos y cuentas de definición. Para InnoDB se equipara acción FK omitida con RESTRICT. Los catálogos distinguen la omisión.

## Límites de los extractores

En `tools/database-inventory/Extraer-Estructura.ps1` líneas 43–93, 143–172 y `Extraer-Estructura-v2.ps1` líneas 129–179, 220–265 se seleccionan patrones de CREATE, ALTER e índices. Se omiten comentarios, contadores y definidores. Se conserva la última vista y se suprime la tabla provisional homónima. Procedimientos, funciones, triggers y eventos dependen de la opción de inclusión de rutinas. No se recuperan todas las formas de DDL dinámico, DROP, contexto de sesión ni historial de instalación. La primera versión usa GZipStream. La segunda controla miembros gzip, longitud y CRC, con límites de sentencia y delimitador. Sin comando ni resumen de extracción no se puede atribuir un extractor concreto a cada archivo.

| Calificación | Alcance |
|---|---|
| Encontrado | Declaración reconocida por etiqueta, nombre y línea inicial en los catálogos. |
| Ausente en la extracción | Sin declaración visible, por ejemplo eventos. Puede haber filtros o permisos insuficientes. |
| Ausencia comprobada | Solo en el conjunto leído, por ejemplo ninguna PK declarada para temp_planilla_detalle. Ninguna ausencia física en producción queda certificada. |
| No verificable | Datos, permisos, tareas externas, objetos de sesión, ejecución e historial aplicado. |
| Potencialmente incompleta | Las tres por filtros y comas residuales. Solicitar conteos por clase, omisiones del extractor, versión y metadatos saneados. |

Falta acreditar si hay instalaciones adicionales, si la predeterminada o la de reserva son distintas y si web, asistente y CLI usan la misma maestra. Ver [solicitud original](../10-riesgos-bd.md).
