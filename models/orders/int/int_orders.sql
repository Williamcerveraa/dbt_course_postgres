/*

La capa int, o intermediate, es para lógica de negocio parcial. Se puede hacer:

- joins
- agregaciones
- reglas de negocio
- cálculos intermedios
- combinación de varias tablas

NOTA: Este modelo todavía no necesariamente es el producto final. Es una pieza reutilizable para construir marts.

Este modelo ya contiene una agregación de negocio:

- ventas por cliente

Pero todavía no es necesariamente el modelo final para un dashboard.
*/
{{ config(materialized='table') }}

with orders as (

    select *
    from {{ ref('base_orders') }}

),

customer_orders as (

    select
        customer_name,
        count(*) as total_orders,
        sum(amount) as total_amount,
        avg(amount) as avg_order_amount,
        min(order_date) as first_order_date,
        max(order_date) as last_order_date
    from orders
    group by customer_name

),

customers_types as(

    select
        *,
        case
            when total_amount >= 1000 then 'frecuent client'
            when total_amount >= 500 then 'regular client'
            else 'casual client'
        end as customer_type
    from customer_orders

)

select *
from customers_types