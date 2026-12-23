# M00.2-C · Plan de validación

[Índice](README.md) · [Siguiente · Matriz de pruebas](15-matriz-pruebas-experimentales.md)

## C.11 · Evidencia comunicada por el usuario

El usuario confirmó Windows AMD64, Go 1.27.5, sqlc 1.31.1, Goose 3.30.2, Node.js 24.14.1, npm 11.21.3 y PostgreSQL 18.6. Laboratorio local en localhost, puerto 5433, base innova_compat_lab, rol innova_lab, UTF8 y America/Panama. El usuario comunicó **LAB_OK** al ejecutar 02-verificar.sql. No se reprodujo la ejecución aquí.

La lectura de 02-verificar.sql muestra comprobaciones de contexto, versión mayor 18, usuario y sesión, permisos básicos restringidos y uso y creación en siete esquemas. Una tabla sintética numeric(12,2) recibió 12.34 y 0.01, con suma esperada 12.35 y comprobación de ausencia de tabla tras rollback. La versión menor procede del usuario. Esta evidencia no cubre concurrencia, conversiones, aislamiento empresarial, reglas de nómina ni la [matriz experimental](15-matriz-pruebas-experimentales.md).

## C.12 · Propuesta para la sesión siguiente

1. Preparar para revisión los primeros casos de tipos, precisión y fechas con aserciones sintéticas. Revisar antes de ejecutar. No hay archivos experimentales en esta entrega.
2. Aplicar en cada archivo las salvaguardas de PROMPT-Codex.md y del verificador. Usar psql con inicio limpio y ON_ERROR_STOP. Antes de escribir comprobar versión mayor, puerto, base, rol de sesión y efectivo, zona, codificación y privilegios. Ante discrepancia detener sin escribir. Solo esquemas explícitos de la matriz y objetos nuevos de prueba.
   La invocación futura de referencia es `psql -X -h localhost -p 5433 -U innova_lab -d innova_compat_lab` con el archivo revisado y parada al primer error. No se ejecutó en esta sesión.
3. Separar caso positivo y error esperado, capturar solo el error previsto y verificar ausencia de efectos. Transacción y rollback cuando proceda. Evitar tocar secuencias existentes. Para dos conexiones preparar objetos sintéticos visibles en ambas mediante confirmación controlada, registrar propiedad y limpiar únicamente esos objetos con verificación final.
4. Para T27 y T30 la sesión A toma el bloqueo o prepara la versión, B intenta competir con espera limitada. Confirmar A y comprobar en B revisión y recuentos. Repetir revirtiendo A. Sincronizar por barreras observables, sin depender de pausas arbitrarias. En T29 competir por la misma cuota desde cabeceras distintas.
5. Registrar ID, versión, zona, variante, entrada sintética, orden de sesiones, esperado, observado, SQLSTATE, recuentos, limpieza y veredicto. Separar aprobado, fallido, bloqueado y no ejecutado. Mantener solo evidencia saneada.
6. C.13 deberá distinguir propiedades medidas de PostgreSQL, resultados de simulaciones y equivalencias pendientes. Requerir evidencia independiente de MySQL y validación funcional antes de afirmar paridad. No ampliar permisos del laboratorio para pruebas de provisión o aislamiento real.
