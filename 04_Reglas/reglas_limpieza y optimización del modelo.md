# Bitacora maestra de limpieza y optimizacion del modelo

Fecha: 2026-07-05
Fuente principal: ejercicio-modelo-powerbi.txt
Modelo base: Contoso-Sales-Model_M01.pbix

## 1) Objetivo del documento

Consolidar en un solo lugar todas las tareas ejecutadas para limpieza, estandarizacion y optimizacion del modelo Power BI, y dejar una guia operativa para aplicar las reglas a cada tabla y a cada columna.

## 2) Alcance aplicado

1. Conexion y levantamiento de inventario del modelo.
2. Documentacion funcional de tablas y columnas.
3. Estandarizacion de fechas y categorias de datos.
4. Ajustes de sumarizacion y orden semantico.
5. Creacion de jerarquias de negocio.
6. Creacion de tabla calendario y relacion con hechos.
7. Creacion y gobierno de tabla de medidas.
8. Implementacion de inteligencia temporal.
9. Parametros dinamicos de analisis y escala visual.
10. Definicion de ocultacion tecnica de IDs y campos de hecho.

## 2.1 Documentos especificos de referencia

1. Medidas DAX:
- Referencia normativa principal: reglas-creacion-medidas.md
- Criterio: toda creacion, ajuste y validacion de medidas se rige por ese documento.

2. Calendario:
- Referencia normativa principal: documento especifico de calendario.
- Criterio: la creacion y mantenimiento de dCalendario se ejecuta siguiendo ese documento, no este resumen.

## 3) Resumen ejecutivo de tareas realizadas

Estado general: Implementacion avanzada completada en modelado, metadatos, medidas y navegacion analitica.

Tareas completadas en bitacora:

1. Inventario de tablas, relaciones, columnas y medidas.
2. Creacion de tabla calendario dinamica dCalendario.
3. Relacion activa fVentas[Fecha] -> dCalendario[Date].
4. Marcado de dCalendario como tabla de fechas.
5. Descripciones y sinonimos aplicados a tablas y campos.
6. Formato de fecha corta aplicado a columnas DateTime.
7. Categorias de datos aplicadas (email, direccion, geografia, imagen, color).
8. SummarizeBy = None en campos no aditivos.
9. SortByColumn configurado para campos de orden semantico.
10. Jerarquias creadas en clientes, productos, direccion y calendario.
11. Tabla medida creada y luego refinada con catalogo base final.
12. Medidas base creadas y validadas.
13. Medidas de inteligencia temporal creadas y organizadas por carpeta.
14. Agrupacion geografica por continente via tabla de soporte dGeografiaGrupo.
15. Field Parameter dParametroFiltro implementado para analisis dinamico.
16. Escala visual dinamica implementada con dEscalaVisual y formatStringExpression.

## 4) Reglas maestras por tabla y columna

### 4.1 Reglas generales del modelo

1. Toda tabla debe tener descripcion de negocio.
2. Toda columna visible al negocio debe tener descripcion clara.
3. Las columnas tecnicas (IDs, llaves, campos puente) deben ocultarse en capa de reporte.
4. Los campos numericos no aditivos deben usar summarizeBy = None.
5. Todo campo textual con orden natural debe tener sortByColumn cuando aplique.
6. La inteligencia temporal debe basarse en dCalendario.
7. Las medidas deben vivir en tabla medida, no en tablas transaccionales.

### 4.2 Reglas por tipo de columna

1. Identificadores:
- Aplica a: IdAlbaran, IdCliente, IdDireccion, IdProducto, IdVendedor, MeasureKey y equivalentes.
- Regla: mantener para relacion/modelo, ocultar en reportes.

2. Fechas:
- Regla: formato fecha corta para columnas DateTime en visuales.
- Regla: usar dCalendario como dimension oficial de tiempo.

3. Geografia:
- Regla: aplicar Data Category correcta (CountryRegion, StateOrProvince, City, PostalCode, Latitude, Longitude).
- Regla: no sumarizar latitud/longitud.

4. Atributos descriptivos:
- Regla: agregar descripcion + sinonimos.
- Regla: definir sortByColumn para nombres de mes, dia y etiquetas de orden.

5. Medidas:
- Regla: nombre de negocio, descripcion y formato.
- Regla: estructura de carpetas: Medidas Base e Inteligencia Temporal.
- Regla: toda division DAX debe usar DIVIDE y valor alternativo 1 (nunca usar /).

## 5) Implementacion por tabla

### 5.1 fVentas (hechos)

Aplicado:

1. Inventariada y relacionada a dimensiones.
2. Fecha vinculada con dCalendario.
3. Medidas de negocio derivadas desde sus importes y cantidades.

Regla de visibilidad recomendada:

1. Ocultar en reporte las llaves: IdAlbaran, IdProducto, IdVendedor, IdCliente, IdDireccion.
2. Mantener visible solo lo estrictamente util para analisis directo si se requiere.
3. En enfoque de autoservicio controlado, ocultar toda la tabla de hechos al usuario final y exponer medidas + dimensiones.

### 5.2 dClientes

Aplicado:

1. Metadatos completos (descripcion y sinonimos).
2. Categorias de datos para contacto y geografia.
3. Jerarquias: Geografia Cliente y Segmento Cliente.
4. Orden semantico en campos de ubicacion.

Regla de visibilidad recomendada:

1. Ocultar IdCliente.
2. Mantener visibles atributos de negocio (Cliente, Grupo Cliente, geografia, contacto).

### 5.3 dProductos

Aplicado:

1. Metadatos completos.
2. Categoria de Color y Foto.
3. Jerarquias: Producto y Producto-Modelo.
4. Orden semantico en niveles de catalogo.

Regla de visibilidad recomendada:

1. Ocultar IdProducto.
2. Mantener visibles Familia, SubFamilia, Producto, Modelo, Color.
3. Foto visible solo si aporta valor en reportes.

### 5.4 dVendedores

Aplicado:

1. Metadatos de tabla y columnas.

Regla de visibilidad recomendada:

1. Ocultar IdVendedor.
2. Mantener visible Vendedor.

### 5.5 dDireccion

Aplicado:

1. Metadatos completos.
2. Categorias de datos geograficas.
3. Jerarquia Ubicacion.
4. Orden semantico por codigo pais/codigo postal.

Regla de visibilidad recomendada:

1. Ocultar IdDireccion.
2. Mantener visibles pais, provincia, poblacion y codigo postal.

### 5.6 dVentas

Aplicado:

1. Inventariada y documentada.
2. Fecha tipada y formateada.

Regla de visibilidad recomendada:

1. Ocultar IdAlbaran, IdCliente, IdDireccion (uso tecnico).
2. Mantener visible Documento solo si tiene uso funcional en reportes.

### 5.7 dCalendario

Aplicado:

1. Tabla creada, marcada como Date Table y relacionada al hecho.
2. Metadatos y sinonimos completos.
3. Jerarquias Calendario y Fiscal.
4. SortByColumn para Month Name, Fiscal Month Name y Weekday Name.
5. summarizeBy = None en componentes numericos de fecha.

Regla de gobierno:

1. Toda modificacion de calendario debe ejecutarse segun el documento especifico de calendario.
2. Este documento solo registra estado y cumplimiento.

### 5.8 medida (tabla de medidas)

Aplicado:

1. Tabla de medidas creada y consolidada.
2. Medidas base creadas y validadas (Ventas, Coste, Descuento, Unidades, numeros, unitarios, margenes).
3. Inteligencia temporal creada para base y organizada por carpeta.
4. Formatos y descripciones aplicados.

Regla de gobierno:

1. Toda nueva medida entra por tabla medida.
2. Carpeta obligatoria: Medidas Base o Inteligencia Temporal.
3. Sin descripciones vacias.
4. Toda regla de sintaxis, estilo y validacion de medidas se toma de reglas-creacion-medidas.md.

## 6) Objetos auxiliares de optimizacion

1. dGeografiaGrupo:
- Implementa agrupacion por continente sin agregar columnas calculadas en dimensiones de negocio.

2. dParametroFiltro:
- Permite alternar dinamicamente eje de analisis (Cliente, Vendedor, Producto, Familia).

3. dEscalaVisual:
- Controla formato dinamico con sufijos (valor, K, M) sin alterar valores base.

## 7) Checklist final de cumplimiento del modelo

### 7.1 Limpieza y metadatos

1. Tablas con descripcion funcional: OK
2. Columnas con descripcion y sinonimos: OK
3. DateTime estandarizadas a fecha corta: OK
4. Categorias de datos especiales aplicadas: OK

### 7.2 Modelado y navegacion

1. Tabla calendario creada y marcada: OK
2. Relacion calendario-hechos activa: OK
3. Jerarquias en dimensiones: OK
4. SortByColumn en campos descriptivos clave: OK

### 7.3 Medidas y analitica

1. Tabla medida creada: OK
2. Medidas base disponibles: OK
3. Inteligencia temporal estructurada: OK
4. Parametros dinamicos (objeto y escala): OK

### 7.4 Ocultacion tecnica (IDs y hechos)

Estado sugerido para cierre funcional:

1. Ocultar todos los identificadores tecnicos en dimensiones y tabla de hechos.
2. Ocultar columnas tecnicas de tablas de control (ejemplo: Selector Order, MeasureKey).
3. Definir si fVentas queda oculta completa para consumo self-service (recomendado) o parcialmente visible segun gobernanza.

## 8) Matriz de ocultacion recomendada

Columnas a ocultar prioritariamente:

1. fVentas: IdAlbaran, IdProducto, IdVendedor, IdCliente, IdDireccion
2. dClientes: IdCliente
3. dProductos: IdProducto
4. dVendedores: IdVendedor
5. dDireccion: IdDireccion
6. dVentas: IdAlbaran, IdCliente, IdDireccion
7. medida: MeasureKey (si existe como columna tecnica)
8. dParametroFiltro: Selector Order

## 9) Criterio de cierre del proceso

El proceso de limpieza y optimizacion se considera cerrado cuando:

1. Se confirma que las reglas por tabla y columna estan aplicadas.
2. Se valida la ocultacion tecnica de IDs y, segun decision de gobierno, de la tabla de hechos.
3. Se prueba navegacion por jerarquias y medidas temporales en al menos una pagina de reporte.
4. Se registra el estado final en bitacora.

## 10) Observacion de gobierno

Este documento queda como referencia operativa para repetir el mismo patron en nuevos modelos: inventario, metadatos, estandar de columnas, calendario, medidas, jerarquias, parametros y ocultacion tecnica.
