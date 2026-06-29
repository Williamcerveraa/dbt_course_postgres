/*

La capa stg es para dejar la tabla limpia y estandarizada. Las cosas que se pueden realizar en esta capa son:
- renombrar columnas
- castear tipos de datos
- normalizar nombres
- quitar columnas innecesarias

Regla práctica
Un modelo stg normalmente representa una sola tabla fuente. Es decir: public.orders → stg_orders
No debería hacer joins complejos aquí.
*/

select
    id as order_id,
    customer_name,
    amount::numeric(10,2) as amount,
    order_date::date as order_date
from {{ source('public', 'orders') }}