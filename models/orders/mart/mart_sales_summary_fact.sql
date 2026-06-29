/*

La capa mart es la salida final para consumo. Aquí ya se produce tablas listas para:

- dashboards
- Power BI
- reportes
- usuarios de negocio
- análisis final

NOTA: Aquí el nombre ya debería representar algo de negocio
*/

with customer_orders as (

    select *
    from {{ ref('int_orders') }}

),

final as (

    select
        customer_name,
        total_orders,
        total_amount,
        avg_order_amount,
        customer_segment
    from customer_orders

)

select *
from final