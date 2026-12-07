
-- =========================================
-- PROJECT: NOVATECH ANALYTICS
-- FILE: 03_sales_by_category.sql
-- DESCRIPTION: Sales analysis by category
-- =========================================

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
GROUP BY p.categoria
ORDER BY ingresos_totales DESC;
