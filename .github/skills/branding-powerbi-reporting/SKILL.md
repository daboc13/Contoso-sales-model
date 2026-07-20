---
name: branding-powerbi-reporting
description: 'Crear branding estrategico y tema JSON de Power BI a partir de contexto de negocio, colores corporativos, logo e imagenes. Usar para estandarizar identidad visual y lineamientos de reporting.'
argument-hint: 'Contexto de negocio, paleta HEX, logo, imagenes de referencia y preferencias visuales'
user-invocable: true
---

# Skill: Branding + Tema JSON para Power BI

## Cuando usar

1. Cuando el usuario necesita un documento de branding para un modelo Power BI.
2. Cuando el usuario quiere un tema JSON alineado con identidad corporativa.
3. Cuando se reciben activos de marca: paleta, logo, imagenes y lineamientos.
4. Cuando se requiere adaptar branding y tema a nuevas preferencias de diseno.

## Objetivo

Convertir insumos de marca y contexto de negocio en dos entregables listos para uso:

1. Documento de branding en formato .md.
2. Archivo de tema Power BI en formato .json importable.

## Entradas esperadas

1. Contexto de negocio:
- Documento, texto o resumen funcional de la empresa.
- Modelo comercial, canales, productos, clientes y objetivos de analisis.

2. Identidad visual:
- Colores corporativos en HEX.
- Logo (ruta local o archivo disponible).
- Imagenes de referencia (campanas, producto, sitio web, etc.).

3. Preferencias de reporteo:
- Estilo visual (formal, minimal, dinamico, ejecutivo).
- Reglas de layout (bordes, sombras, titulos, ejes, leyendas, fondo).
- Requerimientos de accesibilidad o contraste.

## Procedimiento estandar

1. Plan de trabajo antes de ejecutar.
- Presentar plan corto en secuencia: analizar, disenar, generar, validar.
- Confirmar alcance si el usuario lo exige.

2. Analisis profundo de contexto.
- Revisar documentos del workspace (contexto, modelo, tablas, reglas).
- Identificar narrativa de marca, propuesta de valor y ejes KPI.
- Detectar atributos diferenciales para reporting.

3. Diseno de branding para BI.
- Definir identidad de marca orientada a dashboards.
- Definir paleta primaria y secundaria con uso semantico.
- Definir guidelines: tipografia, jerarquia, visuales recomendados, estructura de paginas.

4. Generacion de documento branding.
- Crear archivo .md con secciones estrategicas y operativas.
- Incluir: identidad, analisis, segmentos, KPIs, paleta, guidelines y estructura de informes.

5. Generacion de tema JSON Power BI.
- Crear archivo .json con al menos:
  - name
  - dataColors
  - background
  - foreground
  - tableAccent
  - good, neutral, bad
  - visualStyles base para titulos, ejes, leyendas, tablas, slicers, cards
- Aplicar preferencias solicitadas (ejemplo: sin bordes, con sombra, ejes ocultos, tipografia compacta).

6. Validacion tecnica.
- Validar sintaxis JSON con parseo.
- Confirmar que el archivo es importable por Power BI.

7. Cierre y entrega.
- Reportar archivos creados/actualizados.
- Explicar que cambios corresponden a branding y cuales al tema JSON.

## Estructura recomendada del entregable .md

1. Identidad de marca.
2. Analisis estrategico del negocio.
3. Segmentos y portafolio.
4. Canales y estrategia comercial.
5. KPIs para reporting.
6. Paleta de colores para BI.
7. Guidelines de visualizacion.
8. Estructura recomendada de reportes.

## Reglas de calidad

1. Trazabilidad: toda decision visual debe derivarse del contexto de negocio o de los activos de marca.
2. Consistencia: mismos colores semanticos en branding y JSON.
3. Legibilidad: jerarquia tipografica clara y ruido visual controlado.
4. Compatibilidad: JSON valido y sin propiedades inconsistentes para importacion.
5. Adaptabilidad: soportar iteraciones rapidas por feedback del usuario.

## Mapeo semantico sugerido de color

1. Ingresos: color corporativo principal.
2. Rentabilidad positiva: good.
3. Alertas y caidas: bad.
4. Neutralidad y comparativos: neutral o gris corporativo.
5. Canales: colores diferenciados de alto contraste.

## Plantilla minima de respuesta al usuario

1. Archivos generados.
2. Resumen de cambios visuales.
3. Confirmacion de validacion JSON.
4. Proximo ajuste opcional (por ejemplo, variante ejecutiva o minimal).

## Limitaciones y alternativa

1. Si no hay logo o imagenes disponibles, construir branding con contexto y paleta y dejar seccion de placeholders.
2. Si faltan colores corporativos, proponer paleta temporal y marcar pendiente de validacion.
3. Si no se puede inferir tipografia corporativa, usar Segoe UI como fallback para Power BI.

## Referencia de uso

Invocar esta skill cuando el usuario pida:
- Crear branding para modelo Power BI.
- Crear o ajustar tema JSON segun identidad corporativa.
- Adaptar diseno por feedback de UX visual del informe.
