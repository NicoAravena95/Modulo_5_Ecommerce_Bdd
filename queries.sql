/*
4.-
El estudiante debe construir consultas SQL que permitan obtener información típica de un e-
commerce, tales como:

• Listar todos los productos junto a su categoría.
• Buscar productos por nombre.
• Filtrar productos por categoría.
• Mostrar los productos asociados a un pedido.
• Calcular el total de un pedido.
• Identificar productos con stock bajo.
*/

-- Listar todos los productos junto a su categoría
SELECT p.nombre AS producto, c.nombre AS categoria
FROM productos p
JOIN categorias c ON p.categoria_id = c.categoria_id;

-- Buscar productos por nombre
SELECT * FROM productos
WHERE nombre ILIKE '%Notebook%';

-- Filtrar productos por categoría
SELECT p.nombre AS producto, c.nombre AS categoria
FROM productos p
JOIN categorias c ON p.categoria_id = c.categoria_id
WHERE c.nombre = 'Electrónica';

-- Mostrar los productos asociados a un pedido
SELECT p.nombre AS producto, dp.cantidad, dp.precio_unitario
FROM detalle_pedidos dp
JOIN productos p ON dp.producto_id = p.producto_id
WHERE dp.pedido_id = 1;

-- Calcular el total de un pedido
SELECT SUM(dp.cantidad * dp.precio_unitario) AS total_pedido
FROM detalle_pedidos dp
WHERE dp.pedido_id = 1;

-- Identificar productos con stock bajo (menos de 10 unidades)
SELECT p.nombre AS producto, sp.cantidad AS stock
FROM stock_productos sp
JOIN productos p ON sp.producto_id = p.producto_id
WHERE sp.cantidad < 10;

