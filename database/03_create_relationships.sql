
ALTER TABLE productos
ADD CONSTRAINT fk_productos_categorias
FOREIGN KEY (categoria_id)
REFERENCES categorias(id)
ON DELETE RESTRICT
ON UPDATE CASCADE;

alter table carrito 
add constraint fk_carrito_usuarios 
foreign key (usuario_id) 
references usuarios(id) 
on delete restrict 
on update cascade;

ALTER TABLE detalle_carrito
ADD CONSTRAINT fk_detalle_carrito_carrito
FOREIGN KEY (carrito_id)
REFERENCES carrito(id)
ON DELETE RESTRICT
ON UPDATE CASCADE;

ALTER TABLE detalle_carrito
ADD CONSTRAINT fk_detalle_carrito_productos
FOREIGN KEY (producto_id)
REFERENCES productos(id)
ON DELETE RESTRICT
ON UPDATE CASCADE;

ALTER TABLE pedidos
ADD CONSTRAINT fk_pedidos_usuarios
FOREIGN KEY (usuario_id)
REFERENCES usuarios(id)
ON DELETE RESTRICT
ON UPDATE CASCADE;

ALTER TABLE detalle_pedido
ADD CONSTRAINT fk_detalle_pedido_pedidos
FOREIGN KEY (pedido_id)
REFERENCES pedidos(id)
ON DELETE RESTRICT
ON UPDATE CASCADE;

ALTER TABLE detalle_pedido
ADD CONSTRAINT fk_detalle_pedido_productos
FOREIGN KEY (producto_id)
REFERENCES productos(id)
ON DELETE RESTRICT
ON UPDATE CASCADE;