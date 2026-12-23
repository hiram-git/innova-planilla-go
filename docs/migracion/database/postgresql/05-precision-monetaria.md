# M00.2-C · Precisión monetaria

[Índice](README.md) · [Siguiente · Transacciones y concurrencia](06-transacciones-concurrencia.md)

## C.5 · D04 y D05

[Evidencia numérica A](../07-consultas-sql.md) y [riesgos B](../validacion/10-riesgos-funcionales.md). Ambas instalaciones, criticidad C y confianza alta en rutas y escalas declaradas. No hay muestras de resultados históricos.

| Tramo | Actual | Diferencia propuesta y efecto | Prueba |
|---|---|---|---|
| P385:73–99,1217–1227 | Fuente salarial dependiente de perfil y fecha actual | Instantánea con fuente, período y vigencia para no recalcular historia con valores nuevos | T13 T25 |
| P386:563–642 y P259:1753 | float, floatval y retornos a cero | Decimal exacto y error tipado para impedir publicar conversión parcial | T06 T20 |
| P342:375,448 | round a 4, monto DECIMAL(10,2) | Registrar importe previo, redondeado y persistido para cuantificar doble redondeo | T05 T25 |
| P343:220–232, S086, S092 | Factor (8,4), tarifa (10,4), destinos de dos decimales | Producto sin reducir hasta el punto aprobado por concepto, detectar desbordamiento antes de insertar | T05 T28 |
| B15 ordinal 19 | Unidad textual hacia referencia decimal | Conservar unidad y exigir fuente numérica distinta o cuarentena, aun con texto convertible | T20 T27 |

Las operativas declaran DECIMAL(5,2), (6,2), (8,2), (10,2), (12,2), (8,4) y (10,4), además de seis DOUBLE por instalación. El (15,4) de históricos en A no demuestra destino operativo. Conservar moneda, signo, escala y procedencia. No derivar escala de cálculo de la presentación.

Ejemplos sintéticos para contrastar, sin regla salarial aprobada. Con empates alejados de cero, 1.23495 a cuatro y luego dos da 1.24, directo a dos da 1.23. Dos líneas de 0.005 dan 0.02 redondeadas primero y 0.01 sumadas primero. Repetir con signo contrario. PostgreSQL numeric redondea empates alejándose de cero, la representación binaria previa puede alterar el empate. Fijar también precisión de división, residuo, modo para negativos y orden de agregación.

Aceptar cadena decimal canónica finita con signo opcional y punto bajo contrato. Separar vacío, NULL, separadores regionales, exponente y texto mixto. Rechazar NaN e infinitos. Retener original protegido antes del cast, porque numeric(p,s) puede redondear antes de evaluar un CHECK. Versionar entradas, evaluador, fórmula, calendario y política de escala. Conciliar sin tolerancia implícita y explicar diferencias incluso cuando el total coincida.
