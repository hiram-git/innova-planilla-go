# INNOVA Planillas · Historial de cambios

Este registro cubre la migración a Go, PostgreSQL y React con TanStack. Sigue la estructura de Keep a Changelog. Las entradas más recientes van primero. El avance por tarea se mantiene en [TODOS.md](TODOS.md).

## Sin publicar

### Modificado

- Se configuraron rutas independientes para consultar el sistema de Laragon y trabajar en INNOVA Planillas sin intervenir en el proyecto MIDI.

### Añadido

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
