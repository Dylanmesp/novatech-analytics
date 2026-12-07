
-- =========================================
-- PROJECT: NOVATECH ANALYTICS
-- FILE: 05_sales_details.sql
-- DESCRIPTION: Detailed sales transactions
-- =========================================

SELECT
    v.id_venta,
    c.nombre AS cliente,
    v.fecha_venta,
    v.estado,
    p.nombre AS producto,
    dv.cantidad,
    dv.precio_venta,
    (dv.cantidad * dv.precio_venta) AS subtotal
FROM ventas v
INNER JOIN clientes c
    ON v.id_cliente = c.id_cliente
INNER JOIN detalle_venta dv
    ON v.id_venta = dv.id_venta
INNER JOIN productos p
    ON dv.id_producto = p.id_producto
ORDER BY v.id_venta;
