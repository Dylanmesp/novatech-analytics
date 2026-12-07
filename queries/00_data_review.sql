
-- =========================================
-- PROJECT: NOVATECH ANALYTICS
-- FILE: 00_data_review.sql
-- DESCRIPTION: Initial data review
-- =========================================

-- Review products
SELECT *
FROM productos;

-- Review table structure
SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'productos'
ORDER BY ordinal_position;

-- General product indicators
SELECT
    COUNT(*) AS cantidad_productos,
    ROUND(AVG(precio_unitario), 2) AS precio_promedio,
    MAX(precio_unitario) AS precio_maximo,
    MIN(precio_unitario) AS precio_minimo
FROM productos;

-- Verify customers
SELECT *
FROM clientes
ORDER BY id_cliente;

-- Verify sales
SELECT *
FROM ventas
ORDER BY id_venta;

-- Verify sale details
SELECT *
FROM detalle_venta
ORDER BY id_detalle;
