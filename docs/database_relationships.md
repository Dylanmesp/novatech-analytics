
# NovaTech Analytics - Entity Relationship Diagram

This diagram represents the relational database structure of NovaTech Analytics.

```mermaid
erDiagram
    CLIENTES ||--o{ VENTAS : realiza
    VENTAS ||--|{ DETALLE_VENTA : contiene
    PRODUCTOS ||--o{ DETALLE_VENTA : incluye

    CLIENTES {
        int id_cliente PK
        varchar nombre
        varchar correo
        varchar telefono
        date fecha_registro
    }

    VENTAS {
        int id_venta PK
        int id_cliente FK
        date fecha_venta
        varchar estado
    }

    PRODUCTOS {
        int id_producto PK
        varchar nombre
        varchar categoria
        decimal precio_unitario
    }

    DETALLE_VENTA {
        int id_detalle PK
        int id_venta FK
        int id_producto FK
        int cantidad
        decimal precio_venta
    }
```
