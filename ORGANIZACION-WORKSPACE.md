# Organizacion del Workspace - Contoso Sales Model

## Objetivo
Este documento describe la estructura oficial del workspace para mantener orden, trazabilidad y mantenimiento del proyecto Power BI.

## Regla de raiz
- En raiz solo debe haber archivos de arranque del proyecto:
- `Contoso-Sales-Model_M01.pbix`
- `ORGANIZACION-WORKSPACE.md`

## Excepcion tecnica
- La carpeta `.github` se mantiene en raiz por compatibilidad de agentes, skills e instrucciones.
- Mover `.github` fuera de raiz puede romper automatizaciones de Copilot.

## Estructura actual

### `.github`
- Configuracion de agentes e instrucciones del workspace.

### `01_Documentacion`
- `.md`
- `analisis tablas csv.md`
- `modelo-powerbi-resumen.md`

### `02_Contexto-Negocio-y-Briefing`
- `contextodenegocio.md`
- `ejercicio-modelo-powerbi.txt`

### `03_Themes`
- `BRANDING-CONTOSO-BIKES.md`
- `tema-contoso-bikes.json`
- `tema-contoso-bikes-transparent.json`

### `04_Reglas`
- `reglas-creacion-medidas.md`
- `reglas_limpieza y optimizacion del modelo.md` *(archivo original con tilde en nombre)*

### `05_Datos-Fuente`
- `01_productos_1000.csv`
- `02_vendedor_1000.csv`
- `03_clientes_1000.csv`
- `04_direccion_1000.csv`
- `Funcion M para horizontalizar una jerarquia padre-hijo/`
	- `contoso_bikes_hierarchy_nodes.csv.csv`

### `06_Consultas-PowerQuery`
- `Consultas/`
	- `contoso_bikes_hierarchy_nodes_ext.pq`
	- `dClientes.pq`
	- `dDirecciones.pq`
	- `dProductos.pq`
	- `dVendedores.pq`
	- `dVentas.pq`
	- `fVentas.pq`
	- `fxHorizontalizarPadreHijo.pq`
- `Modelo-cero/`
	- `Consultaprueba.pq`

### `07_Layout`
- `PLAN_LAYOUT_CONTOSO.md`
- `Exportacion/`
- `Referencias/`
- `Automatizaciones/`
	- `Deneb/`
		- `deneb_vega_ventas_trend.json`
	- `Html/`
		- `layout-detalle-v01.html`
		- `layout-navegacion-v01.html`
		- `layout-navegacion-v02.html`
		- `medida-html-ventas-netas-v01.html`
	- `Prompts/`
		- `prompt_html_storytelling_bicicletas_carrusel.txt`
- `Disenos/`
	- `Previews/`
		- `layout-detalle-v01.png`
		- `layout-navegacion-v01.png`
		- `layout-navegacion-v02.png`

## Criterio de ubicacion para nuevos archivos
- Reglas y estandares: `04_Reglas`
- Contexto funcional, alcance y briefing: `02_Contexto-Negocio-y-Briefing`
- Documentacion de analisis y resumenes: `01_Documentacion`
- Temas y branding: `03_Themes`
- Archivos de datos crudos: `05_Datos-Fuente`
- Consultas M y objetos de Power Query: `06_Consultas-PowerQuery`
- Layouts, automatizaciones visuales y exportables: `07_Layout`
