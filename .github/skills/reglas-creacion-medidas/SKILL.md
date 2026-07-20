---
name: reglas-creacion-medidas
description: 'Crear y estandarizar medidas DAX en Power BI con reglas de nombre, descripcion, formato y validacion. Usar para medidas base, compuestas e inteligencia temporal en la tabla medida.'
argument-hint: 'Objetivo de medida o lista de medidas a crear'
user-invocable: true
---

# Reglas de Creacion de Medidas DAX

## Cuando usar

1. Al crear nuevas medidas en el modelo.
2. Al refactorizar medidas existentes.
3. Al revisar calidad de metadatos y formatos de medidas.

## Objetivo

Garantizar medidas DAX legibles, mantenibles y orientadas al negocio, con gobierno uniforme en tabla medida.

## Procedimiento

1. Definir nombre de negocio.
- Corto, claro y sin abreviaturas ambiguas.

2. Escribir expresion DAX mantenible.
- Usar VAR y RETURN en logica no trivial.
- Reutilizar medidas base en lugar de duplicar expresiones.

3. Aplicar regla de division obligatoria.
- Usar siempre DIVIDE.
- Nunca usar operador /.
- Usar siempre valor alternativo 1: DIVIDE ( numerador, denominador, 1 ).

4. Completar metadatos de negocio.
- Descripcion funcional obligatoria para cada medida.

5. Definir formato.
- Predeterminado salvo requerimiento aprobado.
- Documentar justificacion si se personaliza.

6. Ubicar en carpeta correcta.
- Medidas Base o Inteligencia Temporal.

Regla previa de tabla medida:

1. Toda medida nueva debe vivir en la tabla medida.
2. Si la tabla medida no existe, debe crearse como tabla tecnica desacoplada.
3. Si la tabla tecnica usa una columna placeholder para materializarse, esa columna debe quedar oculta.

Regla adicional para Inteligencia Temporal:
- Las medidas TI deben usar dCalendario[Date] como referencia oficial de tiempo.

Plantilla base previa obligatoria:

```DAX
Ventas =
SUM ( fVentas[TNeto] )
```

Plantilla equivalente cuando cambie la tabla de hechos:

```DAX
Ventas =
SUM ( <TablaHechoActiva>[<ColumnaImporteNeto>] )
```

Plantilla A (acumulado anual):

```DAX
Ventas YTD =
TOTALYTD ( [Ventas], dCalendario[Date] )
```

Plantilla B (comparacion anual):

```DAX
Ventas LY =
CALCULATE ( [Ventas], DATEADD ( dCalendario[Date], -1, YEAR ) )
```

Plantilla C (variacion porcentual anual):

```DAX
Ventas YoY =
[Ventas] - [Ventas LY]
```

Plantilla D (variacion porcentual anual):

```DAX
Ventas YoY% =
DIVIDE ( [Ventas YoY], [Ventas LY], 1 )
```

Regla de seleccion de referencia temporal:

1. Usar siempre la columna oficial de la tabla calendario del modelo.
2. No construir TI directamente sobre la fecha de la tabla de hechos.
3. Si el calendario del modelo tiene otro nombre, sustituir dCalendario[Date] por la columna fecha marcada como Date Table.
4. Si la tabla de hechos no es fVentas, sustituir la medida base por la columna neta equivalente del hecho activo.

Estructura obligatoria de carpetas:

1. Medida base en Medidas Base.
2. Bloque temporal en Inteligencia Temporal\<Nombre Medida Base>.

Validaciones minimas obligatorias para TI:

1. dCalendario debe estar relacionada activamente con la tabla de hechos.
2. dCalendario debe estar marcada como Date Table.
3. La medida TI debe reutilizar una medida base existente.
4. Toda division en comparativos o porcentajes debe usar DIVIDE con alternativo 1.
5. La medida debe ubicarse en la carpeta Inteligencia Temporal.
6. La tabla medida debe quedar sin columnas visibles de soporte tecnico.

7. Validar en modelo.
- Medida creada en tabla objetivo.
- Resultado esperado en prueba DAX.
- Descripcion y formato aplicados.

## Criterios obligatorios

1. Toda medida debe tener descripcion de negocio.
2. Toda division usa DIVIDE con alternativo 1.
3. Toda medida se implementa en tabla medida salvo excepcion aprobada.
4. Se registra en bitacora tras validacion.

## Referencia base

Reglas consolidadas desde el documento del proyecto de creacion de medidas DAX.
