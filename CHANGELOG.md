# INNOVA Planillas · Historial de cambios

Este registro cubre la migración a Go, PostgreSQL y React con TanStack. Sigue la estructura de Keep a Changelog. Las entradas más recientes van primero. El avance por tarea se mantiene en [TODOS.md](TODOS.md).

## Sin publicar

### Modificado

- Se configuraron rutas independientes para consultar el sistema de Laragon y trabajar en INNOVA Planillas sin intervenir en el proyecto MIDI.

### Añadido

- **2026-12-23** · M00.2-C. [Diagnóstico documental de PostgreSQL 18](docs/migracion/database/postgresql/README.md) con contraste de 119 ALTER, mapeo de tipos, 30 casos SQL, riesgos y 40 pruebas propuestas. LAB_OK básico comunicado por el usuario.
- **2026-12-21** · M00.2-B. [Validación estructural de tres extracciones](docs/migracion/database/validacion/README.md) con catálogos por instalación, comparación de 76 tablas comunes, contraste con el instalador y PHP, clasificación de 17 referencias sin definición y matriz de riesgos y reglas candidatas.
- **2026-12-21** · M00.2-A. [Inventario estático de bases de datos](docs/migracion/database/README.md) con diccionario por variante, relaciones, fuentes de migración, transacciones y matriz preliminar de compatibilidad.
- **2026-12-21** · M00.1. [Inventario técnico y funcional aprobado](docs/migracion/inventario.md) con trazabilidad del cálculo, cierre y reproceso, módulos, integraciones y pruebas localizadas.
- **2026-12-20** · Se prepararon las [instrucciones de Codex CLI](AGENTS.md), la [hoja de ruta](ROADMAP.md) y el [registro de 31 tareas](TODOS.md) a partir del [plan de migración](INNOVA-Planillas-Migracion.md). La entrega es documental. El inventario del código sigue pendiente.

<!--
Al integrar este documento en un historial existente, conservar las versiones anteriores
y fusionar las entradas bajo una sola sección «Sin publicar».
Registrar cambios comprobados con su ID, impacto observable y referencia de evidencia.
Usar solo las categorías pertinentes: Añadido, Modificado, Obsoleto, Eliminado,
Corregido y Seguridad. Para cambios de datos, indicar compatibilidad y recuperación.
Al publicar, trasladar las entradas entregadas a «## [versión real] - AAAA-MM-DD».
No asignar versiones anticipadas ni registrar tareas futuras, sesiones o datos personales.
-->
