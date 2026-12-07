
-- =========================================
-- PROJECT: NOVATECH ANALYTICS
-- DATABASE: PostgreSQL 18
-- FILE: 02_insert_data.sql
-- DESCRIPTION: Insert sample business data
-- NOTE: All records are fictional
-- =========================================

-- =========================================
-- 1. INSERT PRODUCTS
-- =========================================

INSERT INTO productos (
    id_producto,
    nombre,
    categoria,
    precio_unitario
)
VALUES
    (1, 'Monitor Samsung', 'Monitores', 750.00),
    (2, 'RAM Corsair', 'Componentes', 160.00),
    (3, 'SSD Kingston', 'Almacenamiento', 220.00),
    (4, 'Mouse Logitech', 'Perifericos', 65.00),
    (5, 'Teclado Mecanico', 'Perifericos', 180.00)
ON CONFLICT DO NOTHING;


-- =========================================
-- 2. INSERT CUSTOMERS
-- =========================================

INSERT INTO clientes (
    id_cliente,
    nombre,
    correo,
    telefono
)
VALUES
    (1, 'Carlos Mendoza', 'carlos@email.com', '999111111'),
    (2, 'Andrea Torres', 'andrea@email.com', '999222222'),
    (3, 'Luis Ramirez', 'luis@email.com', '999333333'),
    (4, 'Maria Fernandez', 'maria@email.com', '999444444'),
    (5, 'Jose Castillo', 'jose@email.com', '999555555')
ON CONFLICT DO NOTHING;


-- =========================================
-- 3. INSERT SALES
-- =========================================

INSERT INTO ventas (
    id_venta,
    id_cliente,
    fecha_venta,
    estado
)
VALUES
    (1, 1, '2026-01-05', 'Completada'),
    (2, 2, '2026-01-08', 'Completada'),
    (3, 3, '2026-01-12', 'Completada'),
    (4, 1, '2026-01-15', 'Pendiente'),
    (5, 4, '2026-01-20', 'Completada'),
    (6, 5, '2026-01-25', 'Completada')
ON CONFLICT DO NOTHING;


-- =========================================
-- 4. INSERT SALE DETAILS
-- =========================================

INSERT INTO detalle_venta (
    id_detalle,
    id_venta,
    id_producto,
    cantidad,
    precio_venta
)
VALUES
    (1, 1, 1, 1, 750.00),
    (2, 1, 2, 2, 160.00),
    (3, 2, 3, 1, 220.00),
    (4, 2, 4, 2, 65.00),
    (5, 3, 5, 1, 180.00),
    (6, 3, 2, 1, 160.00),
    (7, 4, 1, 1, 750.00),
    (8, 5, 4, 3, 65.00),
    (9, 5, 3, 2, 220.00),
    (10, 6, 5, 2, 180.00)
ON CONFLICT DO NOTHING;


-- =========================================
-- 5. SYNCHRONIZE IDENTITY SEQUENCES
-- =========================================

SELECT setval(
    pg_get_serial_sequence('public.clientes', 'id_cliente'),
    (SELECT MAX(id_cliente) FROM clientes),
    true
);

SELECT setval(
    pg_get_serial_sequence('public.ventas', 'id_venta'),
    (SELECT MAX(id_venta) FROM ventas),
    true
);

SELECT setval(
    pg_get_serial_sequence('public.detalle_venta', 'id_detalle'),
    (SELECT MAX(id_detalle) FROM detalle_venta),
    true
);
