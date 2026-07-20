---
name: reglas-limpieza-optimizacion-modelo
description: 'Aplicar reglas de limpieza y optimizacion de modelo Power BI por tabla y columna. Usar para metadatos, calendario, jerarquias, tabla medida, ocultacion tecnica e higiene de modelo.'
argument-hint: 'Tabla, columna o bloque del modelo a normalizar'
user-invocable: true
---

# Reglas de Limpieza y Optimizacion del Modelo

## Cuando usar

1. Al estructurar o refinar un modelo semantico Power BI.
2. Al estandarizar tablas, columnas, jerarquias y visibilidad.
3. Al preparar un modelo para consumo de negocio y autoservicio controlado.

## Objetivo

Aplicar un marco uniforme de limpieza, documentacion y optimizacion para asegurar calidad analitica y gobernanza del modelo.

## Procedimiento

1. Inventario inicial.
- Listar tablas, relaciones, columnas, medidas y estados.

2. Metadatos.
- Descripcion de negocio obligatoria en tablas y columnas visibles.
- Sinonimos en campos de negocio cuando aplique.

3. Estandares de columna.
- Data Category correcta para geografia, email, imagen y otros campos especiales.
- SummarizeBy = None en campos no aditivos.
- SortByColumn en campos descriptivos con orden natural.

4. Calendario.
- La implementacion de dCalendario se rige por el documento especifico de calendario.
- Este skill controla validacion de uso: relacion activa con hechos, marcado Date Table y jerarquias de tiempo.

Regla DAX base obligatoria para dCalendario:

Plantilla A (modelo estandar con fVentas):

```DAX
dCalendario =
VAR MinDate = MIN ( fVentas[Fecha] )
VAR MaxDate = MAX ( fVentas[Fecha] )
RETURN
ADDCOLUMNS (
	CALENDAR ( MinDate, MaxDate ),
	"Day", DAY ( [Date] ),
	"Month", MONTH ( [Date] ),
	"Month Name", FORMAT ( [Date], "MMMM" ),
	"Quarter", "Q" & FORMAT ( [Date], "Q" ),
	"Year", YEAR ( [Date] ),
	"Fiscal Year", YEAR ( EDATE ( [Date], -1 ) ),
	"Fiscal Month", MONTH ( EDATE ( [Date], -1 ) ),
	"Fiscal Month Name", FORMAT ( EDATE ( [Date], -1 ), "MMMM" ),
	"Fiscal Quarter", "Q" & FORMAT ( ROUNDUP ( MONTH ( EDATE ( [Date], -1 ) ) / 3, 0 ), "0" ),
	"Year-Month", FORMAT ( [Date], "YYYY-MM" ),
	"Weekday", WEEKDAY ( [Date], 2 ),
	"Weekday Name", FORMAT ( [Date], "dddd" )
)
```

Plantilla B (modelo actual xerppasm):

```DAX
dCalendario =
VAR MinDate = MIN ( xerppasm_AlbaranCabecera[xerppasm_fechaalbaran] )
VAR MaxDate = MAX ( xerppasm_AlbaranCabecera[xerppasm_fechaalbaran] )
RETURN
ADDCOLUMNS (
	CALENDAR ( MinDate, MaxDate ),
	"Day", DAY ( [Date] ),
	"Month", MONTH ( [Date] ),
	"Month Name", FORMAT ( [Date], "MMMM" ),
	"Quarter", "Q" & FORMAT ( [Date], "Q" ),
	"Year", YEAR ( [Date] ),
	"Fiscal Year", YEAR ( EDATE ( [Date], -1 ) ),
	"Fiscal Month", MONTH ( EDATE ( [Date], -1 ) ),
	"Fiscal Month Name", FORMAT ( EDATE ( [Date], -1 ), "MMMM" ),
	"Fiscal Quarter", "Q" & FORMAT ( ROUNDUP ( MONTH ( EDATE ( [Date], -1 ) ) / 3, 0 ), "0" ),
	"Year-Month", FORMAT ( [Date], "YYYY-MM" ),
	"Weekday", WEEKDAY ( [Date], 2 ),
	"Weekday Name", FORMAT ( [Date], "dddd" )
)
```

Regla de seleccion de origen fecha:

1. Usar siempre la columna de fecha del hecho activo del modelo.
2. Si el modelo no tiene fVentas[Fecha], sustituir por la columna equivalente de hechos vigente.
3. Mantener intacta la estructura de atributos del calendario.

Validaciones minimas obligatorias de calendario:

1. Relacion activa desde la tabla de hechos hacia dCalendario[Date].
2. Tabla marcada como Date Table usando columna Date.
3. SortByColumn: Month Name -> Month, Fiscal Month Name -> Fiscal Month, Weekday Name -> Weekday.
4. Jerarquias: Calendario y Fiscal.

5. Medidas.
- La creacion y estilo de medidas se rige por reglas-creacion-medidas.
- Verificar estructura de carpetas: Medidas Base e Inteligencia Temporal.

6. Jerarquias.
- Definir jerarquias por dimensiones (geografia, producto, tiempo, segmento) segun diseño funcional.

7. Ocultacion tecnica.
- Ocultar IDs y campos tecnicos en capa de reporte.
- Evaluar ocultar tabla de hechos completa para usuario final segun gobernanza.

8. Cierre y evidencia.
- Ejecutar checklist de cumplimiento.
- Registrar resultado en bitacora del proyecto.

## Criterios obligatorios

1. Reglas aplicadas por tabla y por columna.
2. Calendario y medidas gobernados por sus documentos especificos.
3. IDs tecnicos ocultos antes de cierre funcional.
4. Checklist final con estado de cumplimiento.

## Referencia base

Reglas consolidadas desde el documento maestro de limpieza y optimizacion del modelo del proyecto.
