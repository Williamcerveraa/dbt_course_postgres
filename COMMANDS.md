# Notas rápidas sobre dbt

Este archivo contiene comandos y una plantilla de notas para el proyecto dbt.

## Comandos comunes

```bash
dbt run -s stg_orders
dbt run -s base_orders
dbt run -s int_customer_orders
dbt run -s mart_customer_revenue
```

También puedes ejecutar todo lo que depende de `stg_orders`:

```bash
dbt run -s stg_orders+
```

El sufijo `+` significa ejecutar el modelo y sus dependientes (hijos).

## Estructura conceptual (cómo pensarlo)

- **source**: dónde están los datos originales (fuentes externas o raw)
- **stg**: limpieza y normalización por tabla fuente
- **base**: entidad confiable y reutilizable (estructuras base)
- **int**: lógica intermedia y transformaciones de negocio
- **mart**: tablas finales consumidas por negocio/analítica

## Caso del proyecto (ejemplo aplicable aquí)

- **source** = `public.orders`
- **stg**: renombrar y castear campos de `orders`
- **base**: limpiar `orders` y agregar campos derivados
- **int**: calcular ventas por cliente
- **mart**: tabla final de revenue por cliente

## Consejos rápidos

- Usa `dbt run -s model_name` para ejecutar un modelo específico.
- Usa `dbt run -s model_name+` para ejecutar el modelo y sus hijos.
- Para ejecutar todo lo que depende de un modelo padre usa `+` a la derecha.
- Para incluir dependencias hacia arriba (padres) usa `+model_name` o `+model_name+` según necesites.

---

Mantén esta plantilla para añadir más notas por modelo, enlaces a tests, y ejemplos de SQL.
