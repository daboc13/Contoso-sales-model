---
name: reglas-formato-m-aplicadas
description: 'Aplicar reglas de formato y optimizacion M en Power Query. Usar cuando se editen consultas .pq para mejorar legibilidad, rendimiento y mantenimiento sin cambiar la logica ni el resultado.'
argument-hint: 'Ruta de consulta .pq o tabla objetivo a estandarizar'
user-invocable: true
---

# Reglas de Formato M Aplicadas

## Cuando usar

1. Al formatear consultas M sin alterar resultados.
2. Al optimizar pasos de transformacion para reducir trabajo del motor.
3. Al revisar calidad tecnica de consultas Power Query en modelos Power BI.

## Objetivo

Estandarizar consultas M para que sean legibles, eficientes y mantenibles, sin modificar la logica del flujo ni el resultado final.

## Procedimiento

1. Conservar logica existente.
- No cambiar nombres de pasos, columnas ni tipos finales salvo solicitud explicita.

2. Aplicar formato visual consistente.
- Indentacion uniforme.
- Llamadas largas en multilinea.
- Estructura clara de bloques let / in.

3. Añadir comentarios funcionales breves por bloque.
- Un comentario corto por bloque de transformacion.
- Evitar comentar linea a linea.

4. Optimizar temprano.
- Mover Table.SelectColumns lo mas arriba posible.
- Tipar solo columnas que llegan al resultado final.
- Consolidar transformaciones similares (por ejemplo, TransformColumns).

5. Evitar redundancia al cierre.
- Eliminar selecciones o eliminaciones de columnas duplicadas al final.

6. Validar resultado.
- Mismo numero de filas.
- Mismos nombres, tipos y orden de columnas finales.
- Sin errores en campos clave o especiales.

## Criterios obligatorios

1. No alterar la logica de negocio.
2. No alterar el esquema final esperado.
3. Priorizar performance sin perder trazabilidad.
4. Mantener null-safety en transformaciones de texto.

## Referencia base

Reglas consolidadas desde el documento del proyecto sobre formato y optimizacion de consultas M.
