# Validación estructural de M00.2-B

[Inventario A](../README.md) · [Fuentes S y P](../06-migraciones.md)

**21 de diciembre de 2026 · M00.2-B terminada para revisión documental.** M00.2 sigue abierta. La revisión cubre MASTER, E001 y E002 dentro del alcance autorizado. No certifica despliegue, equivalencia de resultados ni versiones instaladas.

| Etiqueta | Función | Tablas | Columnas | Vistas | Procedimientos | Triggers |
|---|---|---:|---:|---:|---:|---:|
| MASTER | Registro de instalaciones | 2 | 34 | 0 | 0 | 0 |
| E001 | Otra empresa | 79 | 940 | 12 | 4 | 7 |
| E002 | Empresa principal | 78 | 995 | 17 | 5 | 7 |

**Hallazgo prioritario.** La copia de reproceso conserva 19 campos pero su último campo es decimal y recibe una unidad textual. Las extracciones también difieren en soporte para asistencia y vacaciones. Ningún incidente ha sido confirmado.

## Guía de revisión

- [Cobertura e integridad de las extracciones](01-validacion-extracciones.md)
- [MASTER · Registro y resolución de empresas](02-estructura-master.md)
- [E001 · Estructura operativa](03-estructura-e001.md)
- [E002 · Estructura operativa principal](04-estructura-e002.md)
- [Comparación normalizada de E001 y E002](05-comparacion-e001-e002.md)
- [Contraste con instalador e historial de cambios](06-contraste-instalador-migraciones.md)
- [Las 17 referencias sin definición de M00.2-A](07-referencias-pendientes-m00-2-a.md)
- [Personalizaciones y dependencias del PHP](08-personalizaciones-empresariales.md)
- [Matriz de reglas candidatas para el SaaS](09-matriz-reglas-saas.md)
- [Riesgos funcionales por flujo](10-riesgos-funcionales.md)
- [Conclusiones de M00.2-B](11-conclusiones-m00-2-b.md)

Las líneas de los catálogos remiten a las extracciones privadas por etiqueta, sin enlaces a archivos privados. Los identificadores S y P conservan la numeración de A. B01–B17 identifican casos técnicos y R01–R17 referencias sin DDL. Los conjuntos son independientes. Las hipótesis de producto requieren validación funcional.

[Estado de tareas](../../../../TODOS.md) · [Plan técnico](../../../../INNOVA-Planillas-Migracion.md) · [Inventario M00.1](../../inventario.md)
