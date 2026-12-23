# M00.2-C · Diagnóstico PostgreSQL 18

**23 de diciembre de 2026 · En curso.** C.0–C.10 cubiertos documentalmente. C.11 preparado según el usuario. C.12 y C.13 pendientes. Sin aprobación de B, equivalencia certificada ni inicio de M00.3.

[Inventario A](../README.md) · [Conclusiones B](../validacion/11-conclusiones-m00-2-b.md) · [Flujos PHP](../../inventario.md) · [Plan](../../../../INNOVA-Planillas-Migracion.md) · [Tareas](../../../../TODOS.md)

- [00 · Validación de evidencias](00-validacion-evidencias.md) — C.0
- [01 · Tipos y contratos](01-mapeo-tipos.md) — C.1
- [02 · Compatibilidad SQL](02-compatibilidad-sql.md) — C.2
- [03 · Objetos programables](03-objetos-programables.md) — C.3
- [04 · Integridad e índices](04-integridad-indices.md) — C.4
- [05 · Precisión monetaria](05-precision-monetaria.md) — C.5
- [06 · Transacciones y concurrencia](06-transacciones-concurrencia.md) — C.6
- [07 · Arquitectura multiempresa](07-arquitectura-multiempresa.md) — C.7
- [08 · Responsabilidades](08-responsabilidades-aplicacion.md) — C.8
- [09 · Estrategia de migración](09-estrategia-migracion.md) — C.9
- [10 · Conciliación y recuperación](10-conciliacion-recuperacion.md) — C.9
- [11 · Matriz de riesgos](11-matriz-riesgos.md) — C.10
- [12 · Decisiones pendientes](12-decisiones-pendientes.md) — C.10
- [13 · Conclusiones parciales](13-conclusiones-m00-2-c.md) — C.10
- [14 · Plan de validación](14-plan-validacion-postgresql18.md) — C.11
- [15 · Matriz de pruebas](15-matriz-pruebas-experimentales.md) — C.12 (solo diseño)

## Cómo leer las matrices

Las fichas se reparten por ID. La fila de origen identifica comportamiento, instalación y evidencia. La propuesta indica el cambio semántico, riesgo, decisión y prueba T con su criterio en el documento 15. D remite al documento 12. R y B conservan la numeración de validación, Q el orden de [las 24 construcciones de A](../09-compatibilidad-postgresql.md). [P y S](../06-migraciones.md) son referencias de código y scripts. «Ambas» indica exposición potencial en E001 y E002, sin acreditar ejecución. MASTER designa el catálogo independiente.

C = crítico por posible pérdida, duplicación, cambio de importe o cruce de acceso. A = alto por bloqueo o inconsistencia parcial. M = medio por presentación, rendimiento o mantenimiento. Confianza alta en declaraciones y rutas citadas, media en atribuciones inferidas y baja en equivalencias sin catálogo. La confianza nunca certifica el uso productivo. Todas las alternativas son candidatas. Ningún riesgo constituye por sí mismo un incidente.
