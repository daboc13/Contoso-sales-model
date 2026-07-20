# PLAN_LAYOUT_CONTOSO

## Objetivo

Definir, validar y producir layouts funcionales para el informe Contoso en formato 1280x720, con salida final JPG x4 para uso directo como fondo en Power BI.

Regla principal:
1. No son mockups.
2. Son layouts de produccion para guiar composicion real, navegacion y lectura analitica.

## Estructura de carpeta

1. Exportacion
2. Html
3. Referencias
4. PLAN_LAYOUT_CONTOSO.md

Detalle por carpeta:
1. Exportacion
- JPG_x4: fondos finales a 5120x2880.
- Aprobados: versiones finales validadas.

2. Html
- Layouts en HTML por tipo de pagina para revision y ajustes.

3. Referencias
- Estructura_Base: material de apoyo de reticula, guias y referencias visuales.

## Especificacion base del lienzo

1. Tamano de pagina: 1280x720 (HD).
2. Exportacion final: 5120x2880 (x4).
3. Margen de seguridad recomendado: 32 px a 40 px.
4. Header recomendado: 56 px a 72 px.
5. Footer tecnico opcional: 24 px a 32 px.
6. Reticula: 12 columnas con separacion uniforme.

## Alcance

1. Portada o Resumen Ejecutivo
2. Indice
3. Navegacion (hub)
4. Detalle

## Fases

1. Analisis de referencias
- Revisar ejemplos visuales y lineamientos de marca.
- Identificar patrones de composicion reutilizables.

2. Estructura funcional
- Definir reticula, margenes y zonas por tipo de pagina.
- Definir rutas de navegacion analitica.

3. Construccion HTML
- Crear 4 layouts HTML en 1280x720.
- Validar legibilidad, jerarquia y equilibrio visual.

4. Validacion funcional
- Revisar contigo la navegacion real: portada, indice, hub y detalle.
- Ajustar zonas de visuales segun uso en Power BI.

5. Exportacion final
- Generar JPG a 5120x2880 de cada layout aprobado.
- Guardar versiones finales en Exportacion/Aprobados.

## Arquitectura de navegacion analitica

Flujo principal de lectura:
1. Portada o Resumen Ejecutivo
2. Indice
3. Navegacion (hub tematico)
4. Detalle

Reglas de transicion:
1. Desde Portada siempre debe existir acceso a Indice y Navegacion.
2. Desde Indice se entra a cada area de analisis.
3. Desde Navegacion se salta a paginas de detalle por tema.
4. Toda pagina de Detalle debe tener retorno a Navegacion y a Indice.
5. Boton Home disponible en todas las paginas.

## Mapa de navegacion

1. Portada -> Indice
2. Indice -> Navegacion
3. Navegacion -> Detalle
4. Detalle -> Navegacion
5. Navegacion -> Indice
6. Indice -> Portada

## Tipos de layout y funcion analitica

1. Portada o Resumen Ejecutivo
- Objetivo: estado general en menos de 10 segundos.
- Zonas sugeridas: titulo, corte temporal, KPIs principales, tendencia macro y alertas.

2. Indice
- Objetivo: orientar el recorrido del informe.
- Zonas sugeridas: menu por dominios, descripcion breve por seccion y accesos directos.

3. Navegacion
- Objetivo: actuar como hub de exploracion por tema.
- Zonas sugeridas: botones tematicos, filtros globales, mini KPIs y atajos a detalle.

4. Detalle
- Objetivo: analisis profundo, comparativo y accionable.
- Zonas sugeridas: breadcrumb, filtros laterales, visual principal, visual secundario y tabla/matriz.

## Patron de componentes por pagina

1. Header
- Marca, nombre de pagina y botones de navegacion.

2. Banda de filtros
- Filtros globales visibles (periodo, canal, geografia, producto).

3. Zona central
- Visuales analiticos segun el tipo de pagina.

4. Acciones
- Botones de volver, home, siguiente y saltos a detalle.

## Implementacion en Power BI

1. Aplicar cada JPG de fondo segun tipo de pagina.
2. Posicionar visuales sobre las zonas definidas del layout.
3. Crear botones transparentes para respetar la capa visual del fondo.
4. Usar bookmarks y acciones para navegacion entre portada, indice, hub y detalle.
5. Validar contraste y legibilidad con datos reales.

## Entregables

1. 4 HTML de layout
2. 4 JPG x4
3. Plan maestro de ejecucion (este documento)

## Convencion de nombres

HTML:
1. layout-portada-v01.html
2. layout-indice-v01.html
3. layout-navegacion-v01.html
4. layout-detalle-v01.html

JPG:
1. fondo-portada-v01-5120x2880.jpg
2. fondo-indice-v01-5120x2880.jpg
3. fondo-navegacion-v01-5120x2880.jpg
4. fondo-detalle-v01-5120x2880.jpg

Versionado:
1. v01: primera propuesta
2. v02: ajustes por feedback
3. v03: cierre

## Criterios de aprobacion

1. Coherencia visual entre todas las paginas.
2. Navegacion intuitiva sin pasos ambiguos.
3. Espacios suficientes para visuales reales de negocio.
4. Exportables listos para aplicar en Power BI sin reproceso.

## Checklist de calidad

1. El layout respeta 1280x720 y margenes de seguridad.
2. La navegacion entre paginas funciona sin pasos muertos.
3. Los botones clave son visibles y consistentes.
4. La lectura ejecutiva es inmediata en portada.
5. El detalle permite analisis sin saturacion visual.
