# Analisis Tablas CSV

Fecha de ejecucion: 2026-07-04  
Fuente: archivos CSV locales exportados desde el modelo

## 1) Alcance

Este documento reemplaza el analisis centrado solo en clientes y consolida el analisis de los 4 CSV actuales del proyecto:

1. 01_productos_1000.csv
2. 02_vendedor_1000.csv
3. 03_clientes_1000.csv
4. 04_direccion_1000.csv

## 2) Resumen ejecutivo

Hallazgos principales:

1. La extraccion no quedo balanceada entre tablas: Productos tiene 795 registros, Vendedor 17, y Clientes/Direccion 1000 cada una.
2. Hay diferencia fuerte de estructura de encabezados entre tablas: algunas columnas vienen con formato tabla[columna] y otras con nombres planos.
3. Productos concentra nulos altos en atributos de proveedor y detalle tecnico, mientras Vendedor, Clientes y Direccion llegan con completitud total en esta muestra.
4. Direccion parece sesgada a un solo codigo de pais en el corte exportado, lo que limita analitica geografica global si se usa sin ampliar.
5. El set actual sirve para pruebas de modelado y reglas de calidad, pero requiere estandarizacion de esquema antes de integrar en un modelo estrella robusto.

## 3) Perfil estructural por CSV

### 3.1 Productos

Archivo: 01_productos_1000.csv  
Registros: 795  
Columnas: 20

Columnas con mayor vacio en la muestra:

1. [xerppasm_nombreproveedor]: 100.00%
2. [xerppasm_foto]: 100.00%
3. [xerppasm_idproveedor]: 100.00%
4. [xerppasm_peso]: 74.21%
5. [xerppasm_idfamilia], [xerppasm_idmodelo], [xerppasm_modelo], [xerppasm_idsubfamilia]: 62.89%

Lectura analitica:

1. La tabla es util para catalogo de producto y precios, pero incompleta para trazabilidad de proveedor.
2. El vacio de foto fue intencional en la exportacion para evitar payload pesado.
3. Conviene separar atributos de maestro producto versus atributos tecnicos opcionales.

### 3.2 Vendedor

Archivo: 02_vendedor_1000.csv  
Registros: 17  
Columnas: 3

Estado de calidad:

1. Sin nulos en los 3 campos.
2. Tabla compacta y lista para dimension de referencia.

Lectura analitica:

1. Es una dimension limpia y estable para relacionar ventas o clientes cuando exista clave foranea poblada en tablas de hechos o dimensiones.

### 3.3 Clientes

Archivo: 03_clientes_1000.csv  
Registros: 1000  
Columnas: 22

Estado de calidad en este CSV:

1. Completitud total en la muestra actual (sin nulos detectados por perfilado rapido).
2. Esquema amplio: identificacion, contacto, geografia y atributos comerciales.

Lectura analitica:

1. Es la tabla con mayor valor para analitica comercial y segmentacion.
2. Debe mantenerse una validacion adicional de formato para email, telefono y consistencia geografica por pais antes de pasar a capa semantica final.

### 3.4 Direccion

Archivo: 04_direccion_1000.csv  
Registros: 1000  
Columnas: 9

Estado de calidad:

1. Sin nulos en la muestra.
2. Columnas con nombre generico (Column1..Column9), lo que requiere diccionario de datos para uso de negocio.

Lectura analitica:

1. Es una tabla de soporte geografico util para enriquecimiento.
2. La ausencia de nombres semanticos de columna aumenta riesgo de errores de mapeo.
3. Debe estandarizarse nomenclatura y documentarse equivalencia funcional por columna.

## 4) Hallazgos cruzados entre tablas

1. Desalineacion de nombres de columna:
- Productos, Vendedor y Direccion incluyen prefijos/formato de origen en encabezados.
- Clientes esta en formato plano.

2. Desbalance de volumen:
- Productos (795) y Vendedor (17) no alcanzan el umbral 1000 usado en el nombre de archivo.
- Esto no es error tecnico, pero debe quedar documentado para evitar expectativas incorrectas.

3. Riesgo de integracion:
- Sin un estandar de nombres y tipos, la relacion entre tablas se vuelve fragil en Power Query o en el modelo semantico.

## 5) Recomendaciones de transformacion

Prioridad alta:

1. Estandarizar encabezados de las 4 tablas a nombres de negocio homogéneos.
2. Definir tipos de datos explicitamente (entero, decimal, texto, fecha) antes de cargar al modelo.
3. Documentar reglas de calidad minimas por tabla (completitud, unicidad, dominios validos).

Prioridad media:

1. Crear diccionario de datos para Direccion (Column1..Column9).
2. Separar en Productos los campos opcionales y derivar una vista curada para analitica.
3. Añadir trazabilidad de origen: fecha de exportacion, version y criterio de muestra.

Prioridad baja:

1. Homologar el sufijo _1000 a una convencion basada en filas reales o mantenerlo como etiqueta de objetivo de extraccion con nota explicativa.

## 6) Propuesta de estructura futura

1. DimProducto curada desde 01_productos_1000.csv.
2. DimVendedor desde 02_vendedor_1000.csv.
3. DimCliente desde 03_clientes_1000.csv.
4. DimGeografia desde 04_direccion_1000.csv (renombrando columnas).
5. Reglas de QA automatizadas previas a carga al modelo final.

## 7) Conclusión

El analisis consolidado de tablas CSV confirma que ya existe una base funcional para modelado BI, pero todavia con deuda de estandarizacion estructural. El siguiente paso recomendable es normalizar esquema y diccionario de datos, y luego construir dimensiones limpias para consumo analitico estable.
