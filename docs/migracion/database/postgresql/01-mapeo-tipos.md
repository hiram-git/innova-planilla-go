# M00.2-C · Tipos y contratos

[Índice](README.md) · [Siguiente · Compatibilidad SQL](02-compatibilidad-sql.md)

[MASTER](../validacion/02-estructura-master.md) · [E001](../validacion/03-estructura-e001.md) · [E002](../validacion/04-estructura-e002.md) · [Diccionario histórico](../04-diccionario-datos.md)

Perfiles declarados con confianza alta. T = ambas operativas en la columna de alcance. M = maestra. Conservar límites mediante CHECK además del tipo ampliado. Las representaciones son objetivos para sqlc con pgx/v5, pendientes de generación y prueba de ida y vuelta. D03 gobierna rangos y D04 importes.

| Origen y alcance | PostgreSQL 18 y diferencia | Go y pgx/sqlc | OpenAPI | Impacto y prueba |
|---|---|---|---|---|
| TINYINT(1) M/T | boolean solo para 0/1 comprobados, ancho no restringe | bool | boolean | A permisos T04 |
| TINYINT con y sin signo T | smallint limitado a −128…127 o 0…255 | int16 | integer con límites | A códigos T04 |
| SMALLINT sin signo T | integer 0…65535 | int32 | integer | A minutos T04 |
| INT M/T | integer firmado | int32 | integer int32 | A FK T04 |
| INT sin signo M/T | bigint 0…4294967295 | int64 | integer int64 | A aprobadores T04 |
| BIGINT sin signo M/T | numeric(20,0) hasta 18446744073709551615 y mínimo cero, sin identidad nativa numeric | pgtype.Numeric a entero exacto | string de dígitos | C pérdida de ID T02 T04 |
| DECIMAL T | numeric(p,s) con control previo a coerción | pgtype.Numeric y adaptador decimal exacto | string decimal | C redondeo T05 |
| DOUBLE T | double precision en recepción, cuantización aprobada aparte | float64 solo recepción, decimal en dominio | string original para importes | C aproximación T06 |
| VARCHAR y TEXT M/T | varchar(n) o text, revisar espacios e intercalación | string | string con maxLength cuando aplique | A colisiones T07 |
| ENUM M/T | código text con FK o CHECK, orden explícito | tipo Go validado sobre string | enum estable o código de catálogo | C estados T08 |
| VARBINARY(2048) M | bytea con límite en octetos | []byte | excluir del contrato público | A exposición T09 |
| JSON T | jsonb para búsqueda, texto aparte si importa forma original | json.RawMessage con mapeo definido | object o esquema de valor tipado | M orden y claves repetidas T10 |
| YEAR y DATE T | smallint con rango validado y date, separar ceros inválidos | int16 y pgtype.Date | integer y string date | A períodos T11 |
| TIME T | time para hora civil, duración en segundos firmados si excede un día | pgtype.Time o int64 | string de hora o integer | A turnos T12 |
| DATETIME M/T | timestamp sin zona para hora civil | pgtype.Timestamp a componentes locales | string local con patrón | A desplazamiento T12 |
| TIMESTAMP M/T | timestamptz para instante tras confirmar zona de origen | pgtype.Timestamptz a time.Time | string date-time con offset | C corte T12 |

Usar Valid de pgtype o punteros configurados para anulables. En OpenAPI 3.1 distinguir propiedad omitida, tipo que admite null y cero. No generar valores por defecto en cliente que oculten omisión. Los DEFAULT temporales y ON UPDATE requieren política explícita de escritura y reloj (D05, T13). Si BIGINT excede int64, preservar identificador externo y asignar clave interna con equivalencia única. Evitar conversión por Number en el navegador. Ver [precisión](05-precision-monetaria.md).
