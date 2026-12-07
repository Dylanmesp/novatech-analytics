
-- =========================================
-- PROJECT: NOVATECH ANALYTICS
-- FILE: 02_product_ranking.sql
-- DESCRIPTION: Product sales ranking
-- =========================================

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
GROUP BY
    p.id_producto,
    p.nombre,
    p.categoria
ORDER BY unidades_vendidas DESC;
