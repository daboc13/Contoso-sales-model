---
name: layout-powerbi-reporting
description: 'Crear, versionar y exportar layouts funcionales para fondos de Power BI (HTML base 1280x720 y export JPG/PNG x4), incluyendo reglas de navegacion analitica, limpieza visual y transparencia de visualizaciones. Prohibido trabajar mockups.'
argument-hint: 'Tipo de pagina, estilo visual, estructura de bloques, logo disponible y formato de exportacion'
user-invocable: true
---

# Skill: Layouts Funcionales Para Power BI

## Cuando usar

1. Cuando el usuario solicita disenar fondos de informe para Power BI sin mockups.
2. Cuando se requiere convertir una estructura visual en layout funcional reusable.
3. Cuando se necesita producir HTML y exportables JPG/PNG en alta resolucion.
4. Cuando se quiere estandarizar navegacion analitica entre portada, indice, navegacion y detalle.

## Objetivo

Transformar un requerimiento visual en entregables listos para uso real en Power BI:

1. Layout HTML en canvas 1280x720.
2. Imagen final para fondo (JPG o PNG) en 5120x2880.
3. Estructura de navegacion analitica consistente.

Regla dura:
- Esta skill nunca debe producir mockups, bocetos conceptuales ni renders decorativos aislados. Solo layouts funcionales listos para implementar en Power BI.

## Entradas esperadas

1. Tipo de pagina:
- Portada o resumen ejecutivo.
- Indice.
- Navegacion.
- Detalle.

2. Reglas visuales:
- Fondo claro u oscuro.
- Uso de logo.
- Presencia o ausencia de titulos auxiliares en bloques.
- Preferencia de bordes, sombras y transparencia.

3. Restricciones tecnicas:
- Canvas de reporte: 1280x720.
- Export final: 5120x2880.

## Procedimiento estandar

1. Proponer plan breve y esperar aprobacion si la solicitud lo exige.
2. Crear o actualizar HTML fuente del layout en carpeta `Layout/Html`.
3. Mantener estructura funcional por zonas (header, KPIs, bloques de analisis, detalle).
4. Evitar textos de demo en export final cuando el usuario lo solicite.
5. Renderizar PNG desde el HTML en la resolucion objetivo.
6. Convertir a JPG cuando el usuario lo requiera para Power BI.
7. Guardar exportables en `Layout/Exportacion/JPG_x4`.
8. Confirmar archivos generados y rutas finales.

## Reglas de calidad

1. No confundir layout funcional con mockup decorativo.
2. Mantener proporciones reales de uso para visuales de Power BI.
3. Respetar margenes y zonas de seguridad para no cortar contenido.
4. Entregar version limpia para fondo (sin textos placeholder) cuando se pida.
5. Si hay logo y no existe archivo local, usar placeholder y dejar ruta esperada.
6. Rechazar cualquier salida que se parezca a un mockup si el objetivo es un fondo operativo para informe.

## Navegacion analitica recomendada

1. Portada -> Indice.
2. Indice -> Navegacion.
3. Navegacion -> Detalle.
4. Detalle -> Navegacion.
5. Navegacion -> Indice.

## Convenciones de nombres

HTML:
1. layout-portada-v01.html
2. layout-indice-v01.html
3. layout-navegacion-v01.html
4. layout-detalle-v01.html

Export JPG/PNG:
1. fondo-portada-v01-5120x2880.jpg
2. fondo-indice-v01-5120x2880.jpg
3. fondo-navegacion-v01-5120x2880.jpg
4. fondo-detalle-v01-5120x2880.jpg

## Validaciones minimas

1. Verificar que el HTML exista en `Layout/Html`.
2. Verificar que el export exista en `Layout/Exportacion/JPG_x4`.
3. Verificar resolucion final 5120x2880.
4. Verificar ausencia de placeholders si el usuario pidio fondo limpio.

## Salida esperada

1. Archivos creados o actualizados.
2. Ruta de HTML fuente.
3. Ruta de PNG y/o JPG final.
4. Confirmacion de compatibilidad con Power BI.
