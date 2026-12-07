# NovaTech Analytics

**Análisis comercial y gestión de datos utilizando PostgreSQL 18 y SQL.**

## Descripción del proyecto

NovaTech Analytics es un proyecto de análisis de datos desarrollado con PostgreSQL 18. Su objetivo es analizar las operaciones comerciales de una tienda ficticia de tecnología mediante consultas SQL, relaciones entre tablas y vistas analíticas.

El proyecto permite obtener información sobre clientes, ventas, productos, categorías e ingresos.

> Todos los datos utilizados en este proyecto son ficticios y tienen fines educativos y demostrativos.

## Tecnologías utilizadas

- PostgreSQL 18
- SQL
- pgAdmin 4
- Git y GitHub

## Modelo de base de datos

El proyecto utiliza cuatro tablas relacionadas:

| Tabla | Descripción |
|---|---|
| `productos` | Catálogo de productos y precios. |
| `clientes` | Información de los clientes. |
| `ventas` | Registro de operaciones comerciales. |
| `detalle_venta` | Productos, cantidades y precios de cada venta. |

### Diagrama entidad-relación

El siguiente diagrama representa la estructura de la base de datos y las relaciones entre sus tablas.

[Ver diagrama entidad-relación](docs/database_relationships.md)

## Análisis comerciales

El proyecto incluye cinco análisis desarrollados mediante consultas SQL:

### 1. Ventas por cliente

Identifica el gasto total y las unidades compradas por cada cliente.

![Ventas por cliente](docs/screenshots/01_sales_by_customer.png)

### 2. Ranking de productos

Identifica los productos más vendidos y sus ingresos generados.

![Ranking de productos](docs/screenshots/02_product_ranking.png)

### 3. Ventas por categoría

Compara el rendimiento comercial de cada categoría de productos.

![Ventas por categoría](docs/screenshots/03_sales_by_category.png)

### 4. Ingresos mensuales

Analiza las ventas completadas, unidades vendidas e ingresos según el periodo.

![Ingresos mensuales](docs/screenshots/04_monthly_sales.png)

### 5. Detalle de ventas

Muestra el detalle de las transacciones, incluyendo clientes, productos, cantidades, precios y estados de las ventas.

![Detalle de ventas](docs/screenshots/05_sales_details.png)

## Resultados y hallazgos

A partir de las consultas realizadas se identificaron los siguientes resultados:

- **Cliente con mayor gasto:** Carlos Mendoza, con S/ 1,070.
- **Producto con más unidades vendidas:** Mouse Logitech, con 5 unidades.
- **Categoría con mayores ingresos:** Periféricos, con S/ 865.
- **Ingresos de enero de 2026:** S/ 2,755, correspondientes a 5 ventas completadas y 15 unidades vendidas.

Estos resultados permiten comprender el comportamiento comercial de la tienda y demostrar cómo SQL puede utilizarse para transformar datos en información útil para la toma de decisiones.

## Vistas SQL

Se desarrollaron cuatro vistas para facilitar la reutilización de consultas analíticas:

- `vw_ventas_por_cliente`
- `vw_ranking_productos`
- `vw_ventas_por_categoria`
- `vw_ventas_mensuales`

## Estructura del proyecto

```text
novatech-analytics/
│
├── README.md
│
├── database/
│   ├── 01_create_tables.sql
│   ├── 02_insert_data.sql
│   └── 03_views.sql
│
├── queries/
│   ├── 00_data_review.sql
│   ├── 01_sales_by_customer.sql
│   ├── 02_product_ranking.sql
│   ├── 03_sales_by_category.sql
│   ├── 04_monthly_sales.sql
│   └── 05_sales_details.sql
│
└── docs/
    ├── database_relationships.md
    └── screenshots/
        ├── 01_sales_by_customer.png
        ├── 02_product_ranking.png
        ├── 03_sales_by_category.png
        ├── 04_monthly_sales.png
        └── 05_sales_details.png
```

## Cómo ejecutar el proyecto

1. Crear una base de datos en PostgreSQL.
2. Ejecutar `database/01_create_tables.sql`.
3. Ejecutar `database/02_insert_data.sql`.
4. Ejecutar `database/03_views.sql`.
5. Explorar las consultas disponibles en la carpeta `queries/`.

## Objetivos de aprendizaje

- Diseño de bases de datos relacionales.
- Uso de claves primarias y foráneas.
- Consultas SQL con JOIN.
- Agrupación y agregación de datos.
- Creación de vistas SQL.
- Análisis de información comercial.

## Autor

**Dylan Mendoza**

GitHub: [@Dylanmesp](https://github.com/Dylanmesp)

---

*Proyecto desarrollado con fines educativos y como parte de un portafolio de desarrollo tecnológico y análisis de datos.*
