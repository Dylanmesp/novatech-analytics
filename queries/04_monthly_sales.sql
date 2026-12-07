
-- =========================================
-- PROJECT: NOVATECH ANALYTICS
-- FILE: 04_monthly_sales.sql
-- DESCRIPTION: Monthly sales analysis
-- =========================================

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
    EXTRACT(MONTH FROM v.fecha_venta)
ORDER BY anio, mes;
