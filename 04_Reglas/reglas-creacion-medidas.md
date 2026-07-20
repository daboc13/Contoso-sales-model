# Guia profesional de creacion de medidas DAX (Power BI)

## 1) Premisa operativa
1. Se solicita plan.
2. Se entrega plan sin ejecutar.
3. Se aprueba plan.
4. Se ejecuta en el modelo.
5. Se confirma resultado.
6. Se documenta en bitacora.

## 2) Estandar de calidad

### 2.1 Nombre
- Debe ser corto, claro y orientado al negocio.
- Evitar abreviaturas ambiguas.
- Priorizar lectura en visuales y panel de campos.

Ejemplos recomendados:
- Ventas
- Margen bruto
- Precio medio
- Ventas YTD

### 2.2 Expresion DAX
- Debe ser legible y mantenible.
- En medidas compuestas o de logica no trivial, usar variables `VAR` y `RETURN`.
- Reutilizar medidas base para evitar duplicidad.
- Cuando una medida requiera una division, usar siempre `DIVIDE` y nunca el operador `/`.
- En `DIVIDE`, usar el valor alternativo opcional `1`.

Patron recomendado para medidas compuestas:
```DAX
<Nombre medida> =
VAR _base = <expresion>
VAR _ajuste = <expresion>
RETURN
DIVIDE ( _base, _ajuste, 1 )
```

### 2.3 Descripcion de negocio
- Toda medida debe incluir descripcion funcional (metadato).
- Debe explicar: que calcula, alcance funcional y contexto de filtro.
- Debe redactarse en lenguaje de negocio, no solo tecnico.

Plantilla de descripcion:
- <Indicador> que representa <calculo principal> en el contexto de <filtros relevantes>.

### 2.4 Formato
- Regla general: usar formato predeterminado del modelo.
- Personalizar solo cuando sea necesario y este aprobado.
- Si se personaliza, documentar la justificacion.

Ejemplo de formato personalizado aprobado:
- `#,0.00` para miles y dos decimales.

### 2.5 Inteligencia temporal
- Toda medida nueva debe vivir en la tabla `medida`.
- Si la tabla `medida` no existe, debe crearse como tabla tecnica desacoplada.
- Si la materializacion tecnica requiere una columna placeholder, dicha columna debe quedar oculta.
- Toda medida de inteligencia temporal debe construirse sobre la tabla calendario oficial del modelo.
- La referencia estandar es `dCalendario[Date]`.
- No se debe usar directamente la fecha de la tabla de hechos para funciones TI.
- Si el modelo usa otro nombre para la tabla calendario, se debe sustituir la referencia por la columna marcada como Date Table.

Patron base previo obligatorio:

```DAX
Ventas =
SUM ( fVentas[TNeto] )
```

Patron equivalente cuando cambie la tabla de hechos:

```DAX
Ventas =
SUM ( <TablaHechoActiva>[<ColumnaImporteNeto>] )
```

Patrones base recomendados:

```DAX
Ventas YTD =
TOTALYTD ( [Ventas], dCalendario[Date] )
```

```DAX
Ventas LY =
CALCULATE ( [Ventas], DATEADD ( dCalendario[Date], -1, YEAR ) )
```

```DAX
Ventas YoY =
[Ventas] - [Ventas LY]
```

```DAX
Ventas YoY% =
DIVIDE ( [Ventas YoY], [Ventas LY], 1 )
```

Estructura de carpetas obligatoria:
1. `Ventas` en `Medidas Base`.
2. Bloque temporal en `Inteligencia Temporal\Ventas`.

Validaciones minimas:
1. La tabla calendario existe y esta marcada como Date Table.
2. Existe relacion activa entre calendario y hecho.
3. La medida TI reutiliza una medida base.
4. Los comparativos porcentuales usan `DIVIDE ( ..., ..., 1 )`.
5. La tabla `medida` no deja columnas tecnicas visibles.

## 3) Catalogo vigente de medidas base (tabla `medida`)

### 3.1 Grupo `01 Valor economico`

1. Ventas
```DAX
Ventas =
SUM ( fVentas[TNeto] )
```
- Formato: `#,0.00`
- Descripcion: Importe total neto de ventas, posterior a descuentos, segun el contexto de filtro aplicado.

2. Coste
```DAX
Coste =
SUM ( fVentas[TCoste] )
```
- Formato: `#,0.00`
- Descripcion: Importe total de coste asociado a las ventas en el contexto de filtro aplicado.

3. Descuento
```DAX
Descuento =
SUM ( fVentas[TDescuento] )
```
- Formato: `#,0.00`
- Descripcion: Importe total de descuentos aplicados a las ventas en el contexto de filtro aplicado.

### 3.2 Grupo `02 Volumen y actividad`

4. Unidades
```DAX
Unidades =
SUM ( fVentas[TCantidad] )
```
- Formato: `#,0`
- Descripcion: Unidades totales vendidas en el contexto de filtro aplicado.

5. Numero de ventas
```DAX
Numero de ventas =
DISTINCTCOUNT ( fVentas[IdAlbaran] )
```
- Formato: `#,0`
- Descripcion: Numero de ventas unicas (albaranes unicos) en el contexto de filtro aplicado.

6. Numero de clientes
```DAX
Numero de clientes =
DISTINCTCOUNT ( fVentas[IdCliente] )
```
- Formato: `#,0`
- Descripcion: Numero de clientes unicos con ventas en el contexto de filtro aplicado.

7. Numero de productos
```DAX
Numero de productos =
DISTINCTCOUNT ( fVentas[IdProducto] )
```
- Formato: `#,0`
- Descripcion: Numero de productos unicos vendidos en el contexto de filtro aplicado.

### 3.3 Grupo `03 Unitarios`

8. Precio unitario
```DAX
Precio unitario =
AVERAGE ( fVentas[Precio_Unitario] )
```
- Formato: `#,0.00`
- Descripcion: Precio unitario promedio de las lineas de venta en el contexto de filtro aplicado.

9. Coste unitario
```DAX
Coste unitario =
AVERAGE ( fVentas[TCoste_Unitario] )
```
- Formato: `#,0.00`
- Descripcion: Coste unitario promedio de las lineas de venta en el contexto de filtro aplicado.

### 3.4 Grupo `04 Margen` (compuestas con variables)

10. Margen bruto
```DAX
Margen bruto =
VAR _ventas = [Ventas]
VAR _coste = [Coste]
RETURN
_ventas - _coste
```
- Formato: `#,0.00`
- Descripcion: Diferencia entre ventas netas y coste total en el contexto de filtro aplicado.

11. Margen %
```DAX
Margen % =
VAR _ventas = [Ventas]
VAR _margen = [Margen bruto]
RETURN
DIVIDE ( _margen, _ventas, 1 )
```
- Formato: `0.00%`
- Descripcion: Porcentaje de margen sobre ventas netas en el contexto de filtro aplicado.

## 4) Plantilla obligatoria previa a ejecucion

Usar este formato para presentar cada nueva medida antes de implementarla:

1. Nombre
- <Nombre corto y claro>

2. Medida DAX
```DAX
<expresion>
```

3. Descripcion de negocio (metadato)
- <descripcion funcional>

4. Formato
- Predeterminado del modelo
- o personalizado (si fue solicitado y aprobado)

## 5) Checklist de validacion posterior
1. La medida existe en la tabla objetivo.
2. La medida devuelve resultado esperado en prueba DAX.
3. La descripcion de negocio esta aplicada.
4. El formato esta aplicado segun lo aprobado.
5. El usuario confirma el resultado.
6. Se registra en la bitacora.
