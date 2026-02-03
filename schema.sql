/*
1.-
El estudiante debe diseñar un modelo Entidad–Relación (ER) que represente la estructura de datos
del e-commerce, considerando al menos las siguientes entidades:
• Usuarios
• Productos
• Categorías
• Pedidos
• Detalle de pedidos (productos y cantidades)
• Stock de productos
El modelo debe permitir:
• Asociar pedidos a usuarios.
• Asociar productos a categorías.
• Registrar múltiples productos dentro de un pedido.
• Controlar la disponibilidad de stock por producto.
• Distinguir conceptualmente a los usuarios que administran el catálogo.

2.-
A partir del modelo ER, se debe crear la base de datos utilizando SQL, definiendo:
• Tablas con sus respectivos campos y tipos de datos.
• Llaves primarias para identificar los registros.
• Llaves foráneas para relacionar las tablas.
• Restricciones básicas que aseguren la integridad de la información.
*/

CREATE TABLE usuarios (
    usuario_id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    es_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE categorias (
    categoria_id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE productos (
    producto_id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10,2) NOT NULL CHECK (precio >= 0),
    categoria_id INT NOT NULL,
    FOREIGN KEY (categoria_id) REFERENCES categorias(categoria_id)
);

CREATE TABLE stock_productos (
    producto_id INT PRIMARY KEY,
    cantidad INT NOT NULL CHECK (cantidad >= 0),
    FOREIGN KEY (producto_id) REFERENCES productos(producto_id)
);

CREATE TABLE pedidos (
    pedido_id SERIAL PRIMARY KEY,
    usuario_id INT NOT NULL,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total DECIMAL(10,2) NOT NULL CHECK (total >= 0),
    FOREIGN KEY (usuario_id)
        REFERENCES usuarios(usuario_id)
);

CREATE TABLE detalle_pedidos (
    detalle_pedido_id SERIAL PRIMARY KEY,
    pedido_id INT NOT NULL,
    producto_id INT NOT NULL,
    cantidad INT NOT NULL CHECK (cantidad > 0),
    precio_unitario DECIMAL(10,2) NOT NULL CHECK (precio_unitario >= 0),
    FOREIGN KEY (pedido_id) REFERENCES pedidos(pedido_id),
    FOREIGN KEY (producto_id) REFERENCES productos(producto_id)
);


