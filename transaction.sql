/*
5.-
Se debe implementar una operación que represente el registro de una compra, considerando:
• La creación de un pedido.
• El registro de los productos comprados y sus cantidades.
• La actualización del stock correspondiente.
La operación debe ejecutarse de manera transaccional para asegurar la consistencia de los datos.
*/

BEGIN;

-- Crear un nuevo pedido para el usuario con ID 1
INSERT INTO pedidos (usuario_id, total) VALUES (1, 0) RETURNING pedido_id; -- Returning sirve para obtener el ID del nuevo pedido

-- Supongamos que el ID del nuevo pedido es 1
-- Registrar los productos comprados en el detalle del pedido

INSERT INTO detalle_pedidos (pedido_id, producto_id, cantidad, precio_unitario) VALUES
(1, 1, 2, 699990),  -- 2 unidades del producto con ID 1
(1, 3, 1, 19990);   -- 1 unidad del producto con ID 3

-- Actualizar el stock de los productos comprados
UPDATE stock_productos
SET cantidad = cantidad - 2
WHERE producto_id = 1;

UPDATE stock_productos
SET cantidad = cantidad - 1
WHERE producto_id = 3;  

-- Calcular el total del pedido
UPDATE pedidos
SET total = (
    SELECT SUM(cantidad * precio_unitario)
    FROM detalle_pedidos
    WHERE pedido_id = 1
)
WHERE pedido_id = 1;

COMMIT;
