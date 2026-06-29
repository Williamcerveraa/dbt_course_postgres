# Notas rápidas sobre dbt

Este archivo contiene notas sobre dudas

## Comprensión de CTEs

Si la CTE limpia una tabla fuente → stg
Si la CTE deja una entidad confiable/reutilizable → base
Si la CTE combina/agrega/aplica lógica de negocio → int
Si la CTE prepara la salida final para negocio → mart

## Base
La capa base puede tener CTEs de limpieza más importantes que stg.

## Base
En int es muy común ver varias CTEs, porque aquí vive mucha lógica intermedia.
