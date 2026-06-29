dbt_course_postgres/
│
├── dbt_project.yml
├── profiles.yml
│
├── models/
│   ├── sources/
│   │   └── orders.yml
│   │
│   ├── staging/
│   │   └── orders/
│   │       └── stg_orders.sql
│   │
│   ├── base/
│   │   └── orders/
│   │       └── base_orders.sql
│   │
│   ├── intermediate/
│   │   └── orders/
│   │       └── int_customer_orders.sql
│   │
│   └── marts/
│       └── sales/
│           └── mart_customer_revenue.sql
│
├── seeds/
├── tests/
├── macros/
└── snapshots/

NOTA: Importante: mete el YAML del source dentro de models/, no en una carpeta raíz llamada sources, a menos que configures model-paths para leerla.