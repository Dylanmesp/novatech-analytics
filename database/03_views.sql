
-- =========================================
-- PROJECT: NOVATECH ANALYTICS
-- DATABASE: PostgreSQL 18
-- FILE: 03_views.sql
-- DESCRIPTION: Business analytics views
-- =========================================


-- =========================================
-- VIEW 1: SALES BY CUSTOMER
-- =========================================

CREATE OR REPLACE VIEW vw_ventas_por_cliente AS
SELECT
    c.id_cliente,
    c.nombre AS cliente,
    COUNT(DISTINCT v.id_venta) AS total_compras,
    SUM(dv.cantidad) AS unidades_compradas,
    SUM(dv.cantidad * dv.precio_venta) AS total_gastado
FROM clientes c
INNER JOIN ventas v
    ON c.id_cliente = v.id_cliente
INNER JOIN detalle_venta dv
    ON v.id_venta = dv.id_venta
WHERE v.estado = 'Completada'
GROUP BY c.id_cliente, c.nombre;


-- =========================================
-- VIEW 2: PRODUCT RANKING
-- =========================================

CREATE OR REPLACE VIEW vw_ranking_productos AS
SELECT
    p.id_producto,
    p.nombre AS producto,
    p.categoria,
    SUM(dv.cantidad) AS unidades_vendidas,
    SUM(dv.cantidad * dv.precio_venta) AS ingresos_generados
FROM productos p
INNER JOIN detalle_venta dv
    ON p.id_producto = dv.id_producto
INNER JOIN ventas v
    ON dv.id_venta = v.id_venta
WHERE v.estado = 'Completada'
GROUP BY p.id_producto, p.nombre, p.categoria;


-- =========================================
-- VIEW 3: SALES BY CATEGORY
-- =========================================

CREATE OR REPLACE VIEW vw_ventas_por_categoria AS
SELECT
    p.categoria,
    SUM(dv.cantidad) AS unidades_vendidas,
    COUNT(DISTINCT v.id_venta) AS ventas_realizadas,
    SUM(dv.cantidad * dv.precio_venta) AS ingresos_totales
FROM productos p
INNER JOIN detalle_venta dv
    ON p.id_producto = dv.id_producto
INNER JOIN ventas v
    ON dv.id_venta = v.id_venta
WHERE v.estado = 'Completada'
GROUP BY p.categoria;


-- =========================================
-- VIEW 4: MONTHLY SALES
-- =========================================

CREATE OR REPLACE VIEW vw_ventas_mensuales AS
SELECT
    EXTRACT(YEAR FROM v.fecha_venta) AS anio,
    EXTRACT(MONTH FROM v.fecha_venta) AS mes,
    COUNT(DISTINCT v.id_venta) AS total_ventas,
    SUM(dv.cantidad) AS unidades_vendidas,
    SUM(dv.cantidad * dv.precio_venta) AS ingresos_totales
FROM ventas v
INNER JOIN detalle_venta dv
    ON v.id_venta = dv.id_venta
WHERE v.estado = 'Completada'
GROUP BY
    EXTRACT(YEAR FROM v.fecha_venta),
    EXTRACT(MONTH FROM v.fecha_venta);
