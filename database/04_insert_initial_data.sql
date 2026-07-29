insert into usuarios (
nombre,
correo,
contraseña,
rol
)

values(
'Juan Perez',
'juan.perez@delyveryhub.com',
'123456', 
'cliente'
),

(
'Maria Lopez',
'maria.lopez@delyveryhub.com',
'123456', 
'cliente'
),

(
'Carlos Rojas',
'carlos.rojas@delyveryhub.com',
'123456', 
'cliente'
),

(
'Ana Torres',
'ana.torres@delyveryhub.com',
'123456', 
'cliente'
),

(
'Luis Mendoza',
'luis.mendoza@delyveryhub.com',
'123456', 
'cliente'
),

(
'Sofia Castro',
'sofia.castro@delyveryhub.com',
'123456', 
'cliente'
),

(
'Pedro Ramirez',
'pedro.ramirez@delyveryhub.com',
'123456', 
'admin'
),

(
'Valeria Diaz',
'valeria.diaz@delyveryhub.com',
'123456', 
'cliente'
),

 (
'Diego Flores',
'diego.flores@delyveryhub.com',
'123456', 
'repartidor'
),

 (
'Camila Herrera',
'camila.herrera@delyveryhub.com',
'123456', 
'cliente'
);

-- -------------------------------

insert into categorias(
nombre,
descripcion,
estado)

values (
'Comidas',
'Platos preparados y comidas rapida',
true 
),

(
'Bebidas',
'Bebidas frias y calientes',
true 
),

(
'Snacks',
'Aperitivos, golosinas y snacks',
true 
),

(
'Libreria',
'Utiles escolares y de oficina',
true 
),

(
'Bazar',
'Articulos para el hogar y uso diario',
true 
);
-- --------------------------------------
insert into productos (
categoria_id,
nombre,
descripcion,
precio,
stock,
imagen,
estado
)

values (
1,
'Pizza Familiar',
'Pizza familiar con queso mozzarella y pepperoni',
39.90,
25,
'pizza_familiar.jpg',
true
),

(
1,
'Hamburguesa Clasica',
'Hamburguesa de carne con lechuga, tomate y papas fritas',
24.90,
40,
'hamburguesa_clasica.jpg',
true
),

(
1,
'Pollo Broaster',
'Pollo Broaster crujiente acompañado de papas fritas',
29.90,
20,
'pollo_broster.jpg',
true
),

(
1,
'Salchipapa Especial',
'Salchipapa con hot dog, papas huevo y cremas',
18.50,
35,
'salchipapa_especial.jpg',
true
),

(
1,
'Lomo Saltado',
'Lomo saltado tradicional con arroz y papas fritas',
34.90,
15,
'lomo_saltado.jpg',
true
),

(
2,
'Coca-Cola 500 ml',
'Bebida gaseosa Coca-Cola de 500ml',
5.50,
100,
'cocacola_500.jpg',
true
),

(
2,
'Inca Kola 500 ml',
'Bebida gaseosa Inca-Kola de 500ml',
5.50,
90,
'incakola_500.jpg',
true
),

(
2,
'Agua San Luis',
'Agua mineral sin gas de 625 ml',
3.00,
150,
'agua_san_luis.jpg',
true
),

(
2,
'Jugo de Naranja',
'Jugo natural de naranja recien preparado',
7.50,
50,
'jugo_naranja.jpg',
true
),

(
2,
'Energizante Volt',
'Bebida energizante Volt de 300 ml.',
9.50,
40,
'volt.jpg',
true
),

(
3,
'Papa Lays',
'Papas fritas sabor original.',
4.50,
80,
'lays.jpg',
true
),

(
3,
'Doritos',
'Snacks de maiz sabor a queso.',
5.00,
70,
'doritos.jpg',
true
),

(
3,
'Chifles',
'Chifles de platano crocantes',
4.00,
60,
'chifles.jpg',
true
),

(
3, 
'Galletas Oreo',
'Galletas rellenas sabor a vainilla',
3.50,
120,
'oreo.jpg',
true
),

(
3,
'Chocolate Sublime',
'Chocolate Sublime clasico',
2.50,
100,
'sublime.jpg',
true
),

(
4,
'Cuaderno A4',
'Cuaderno cuadriculado de 100 hojas tamaño a4',
12.50,
60,
'cuaderno_a4.jpg',
true
),

(
4,
'Lapicero Pilot',
'Lapicero de tinta azul Pilot',
3.50,
200,
'pilot.jpg',
true
),

(
4,
'Resaltador Faber-Castell',
'Resaltador amarillo Faber-Castell',
5.90,
100,
'resaltador.jpg',
true
),

(
5,
'Pilas AA(Pack 4)',
'Paquete de cuatro pilas AA alcalinas',
14.90,
80,
'pilas_aa.jpg',
true
),

(
5,
'Linterna Led',
'Linterna LED recargable de alta potencia',
29.90,
30,
'linterna_led.jpg',
true
);

-- ------------------------------------

INSERT INTO carrito (
usuario_id
)
VALUES
(1),
(2),
(4),
(7),
(10);

-- ---------------------------------------------

insert into detalle_carrito (
carrito_id,
producto_id,
cantidad, 
precio_unitario
)

values (
1,
1,
1,
39.90
),

 (
1,
6,
2,
5.50
),

(
2,
3,
1,
29.90
),

(
2,
11,
3,
4.50
),

(
3,
16,
2,
12.50
),

(
3,
18,
1,
5.90
),

(
4,
20,
1,
29.90
),

(
4,
8,
4,
3.00
),

(
5,
2,
2,
24.90
),

(
5,
15,
5,
2.50
);

-- ---------------------------------

insert into pedidos(
usuario_id,
estado, 
total
)

values (
1,
'entregado',
50.90
),

(
2,
'Preparando',
43.40
),

(
4,
'en camino',
41.90
),

(
7,
'Cancelado',
0
),

(
10,
'pendiente',
0
);

-- ---------------------------------------

insert into detalle_pedido(
pedido_id,
producto_id,
cantidad,
precio_unitario,
subtotal
)

values(
1,
1,
1,
39.90,
39.90
),

(
1,
6,
2,
5.50,
11.00
),

(
2,
3,
1,
29.90,
29.90
),

(
2,
10,
1,
9.50,
9.50
),

(
3,
2,
2,
24.90,
49.80
),

(
3,
8,
2,
3,
6
),

(
4,
11,
1,
4.50,
4.50
),

(
4,
14,
3,
3.50,
10.50
),

(
5,
19,
2,
14.90,
29.80
),

(
5,
17,
4,
3.50,
14.00
);
