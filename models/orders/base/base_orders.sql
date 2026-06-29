/*
La capa base es una capa intermedia limpia que sirve como “versión confiable” de una entidad. Reglas como:

- filtrar registros inválidos
- deduplicar
- agregar campos técnicos
- estandarizar lógica reutilizable
- crear columnas derivadas básicas

NOTA: En algunas empresas, base suele servir para que otros modelos no dependan directamente de stg, sino de una versión más preparada.

Otras reglas del negocio:
- solo órdenes válidas
- sin IDs nulos
- campos derivados de fecha
- normalización general
*/


with stg_orders as (

    select *
    from {{ ref('orders_stg') }}

),

deduplicated as (

    select *
    from (
        select
            *,
            row_number() over (
                partition by order_id
                order by order_date desc
            ) as rn
        from stg_orders
    ) t
    where rn = 1

),

valid_orders as (

    select
        order_id
        customer_name,
        amount,
        order_date
    from deduplicated
    where order_id is not null
      and amount > 500

)

select *
from valid_orders