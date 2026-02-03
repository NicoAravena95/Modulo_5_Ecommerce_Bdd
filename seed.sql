/*
3.-
Se deben insertar datos de prueba que permitan trabajar y validar la base de datos, incluyendo como
mínimo:
• Al menos 3 categorías.
• Al menos 10 productos asociados a categorías.
• Al menos 5 usuarios (incluyendo uno con rol administrador).
• Información de stock para cada producto.
• Al menos 3 pedidos con sus respectivos ítems.
*/

-- Insertar categorías

INSERT INTO categorias (nombre) VALUES
('Electrónica'),
('Ropa'),
('Hogar'),
('Deportes'),
('Libros');

-- Insertar productos

INSERT INTO productos (nombre, descripcion, precio, categoria_id) VALUES
('Teléfono', 'Teléfono inteligente de gama alta, ideal para uso diario y redes sociales', 699990, 1),
('Notebook', 'Notebook para trabajo, estudio y entretenimiento en el hogar', 999990, 1),
('Camiseta', 'Camiseta de algodón unisex, cómoda para uso diario', 19990, 2),
('Jeans', 'Pantalón de mezclilla clásico, corte tradicional', 49990, 2),
('Sofá', 'Sofá de tres cuerpos, cómodo para living o sala de estar', 499990, 3),
('Mesa de comedor', 'Mesa de comedor para seis personas, ideal para el hogar', 299990, 3),
('Auriculares', 'Audífonos inalámbricos con cancelación de ruido', 149990, 1),
('Chaqueta', 'Chaqueta impermeable para clima frío y lluvioso', 89990, 2),
('Lámpara de mesa', 'Lámpara de mesa moderna con iluminación LED', 39990, 3),
('Monitor', 'Monitor Full HD para computador, ideal para oficina o gaming básico', 199990, 1);

-- Insertar usuarios

INSERT INTO usuarios (nombre, email, es_admin) VALUES
('Juan Pérez', 'juan.perez@example.com', FALSE),
('María Gómez', 'maria.gomez@example.com', FALSE),
('Nicolas Aravena', 'nicolas.aravena@example.com', TRUE),
('Ana Martínez', 'ana.martinez@example.com', FALSE),
('Luis Fernández', 'luis.fernandez@example.com', FALSE),
('Sofía López', 'sofia.lopez@example.com', FALSE);

-- Insertar stock de productos

INSERT INTO stock_productos (producto_id, cantidad) VALUES
(1, 50),
(2, 30),
(3, 100),
(4, 80),
(5, 20),
(6, 15),
(7, 60),
(8, 40),
(9, 70),
(10, 25);

-- Insertar pedidos

INSERT INTO pedidos (usuario_id, total) VALUES
(1, 719980),
(2, 249980),
(4, 199990);

-- Insertar detalle de pedidos

INSERT INTO detalle_pedidos (pedido_id, producto_id, cantidad, precio_unitario)
VALUES
(1, 1, 1, 699990),
(1, 3, 1, 19990),
(2, 4, 1, 49990),
(2, 9, 1, 39990),
(3, 10, 1, 199990);

