-- borrar contenido de cada tabla en ese orden porque depende uno del otro

DELETE FROM detalle_pedido;

DELETE FROM pedidos;

DELETE FROM detalle_carrito;

DELETE FROM carrito;

DELETE FROM productos;

DELETE FROM categorias;

DELETE FROM usuarios;

-- reiniciar el autoincremente de cada tabla

ALTER TABLE usuarios AUTO_INCREMENT = 1;

ALTER TABLE categorias AUTO_INCREMENT = 1;

ALTER TABLE productos AUTO_INCREMENT = 1;

ALTER TABLE carrito AUTO_INCREMENT = 1;

ALTER TABLE detalle_carrito AUTO_INCREMENT = 1;

ALTER TABLE pedidos AUTO_INCREMENT = 1;

ALTER TABLE detalle_pedido AUTO_INCREMENT = 1;