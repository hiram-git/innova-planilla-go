# M00.2-C · Estrategia de migración

[Índice](README.md) · [Siguiente · Conciliación y recuperación](10-conciliacion-recuperacion.md)

## C.9 · D08 y D11

[Instalador frente a extracciones](../validacion/06-contraste-instalador-migraciones.md). S009 tiene 63 tablas, comparte 60 con E001 y 62 con E002. Confianza alta en diferencias y baja en cronología instalada. Reproducir una única cadena MySQL podría omitir objetos o repetir cambios (C, T32–33).

1. **Delimitar la fuente.** Registrar etiqueta, fecha de corte, versiones, codificación, modo, zona, modalidad de instantánea y alcance aprobado. Congelar el manifiesto y su huella. No usar las copias estructurales como carga.
2. **Preparar destino aislado.** Probar Goose MASTER y TENANT por separado desde vacío y desde copia de versión anterior. Registrar versión esperada y real. Si una base falla, mantenerla inactiva sin cambiar el resto. No editar migraciones aplicadas.
3. **Recibir por lotes.** Área restringida por empresa, ejecución y tabla con clave de origen y valor sin transformar. Cargar catálogos antes de empleados, luego cabeceras, líneas, movimientos y auditoría. Para ciclos cargar referencias en dos fases y validar antes de publicar.
4. **Transformar y registrar.** Cada lote confirma filas, equivalencias y último punto estable en la misma transacción. Orden total por clave estable, sin paginar por desplazamiento. Si falta clave, exigir instantánea inmutable y ordinal reproducible. Misma clave y huella se omite, contenido distinto va a conflicto.
5. **Reanudar.** Verificar empresa, manifiesto, versión de esquema y transformador antes de continuar. Descartar lote no confirmado, comprobar último confirmado y repetir desde su frontera. Cambios de fuente requieren nueva ejecución y conciliación de bajas.
6. **Verificar.** Cuadrar leídas = aceptadas + rechazadas + repetidas clasificadas. Revisar claves, validación de restricciones, secuencias y [conciliación](10-conciliacion-recuperacion.md). Repetir carga completa sin altas adicionales.

| Ejemplo de origen | Destino lógico y clave | Nulos y conversión | Control y responsable |
|---|---|---|---|
| MASTER tenants | Registro por identidad estable | Identidad ausente o ambigua bloquea | Operaciones valida membresía y ruta |
| Ambas, detalle.monto | Línea por cabecera y clave fuente | Decimal exacto, sin completar con cero | Nómina concilia escala y signo |
| Ambas, unidad | Unidad de línea | Conservar texto, nunca derivar valor por ordinal | Datos aparta referencias sin mapa |
| E001 saldos | Saldo por empleado y año | Ausencia distinta de saldo cero | Nómina valida arrastre y fuente alternativa E002 |

Plantilla de control para el futuro mapeo campo a campo. No constituye esquema definitivo ni autoriza cargas.
