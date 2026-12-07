
-- =========================================
-- PROJECT: NOVATECH ANALYTICS
-- FILE: 01_sales_by_customer.sql
-- DESCRIPTION: Sales analysis by customer
-- =========================================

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
GROUP BY c.id_cliente, c.nombre
ORDER BY total_gastado DESC;
