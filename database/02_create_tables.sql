use deliveryhub;

CREATE table usuarios(
    id int primary key auto_increment,
    nombre VARCHAR(100) not NULL,
    correo VARCHAR(100) not NULL,
    contraseña VARCHAR(255) not NULL,
    rol varchar (20) not null,
    fecha_registro timestamp default current_timestamp
);


create table categorias(
    id int primary key auto_increment,
    nombre VARCHAR(50) not null,
    descripcion VARCHAR(200),
    estado BOOLEAN not NULL
);

create table productos(
    id int primary key auto_increment,
    categoria_id int not NULL,
    nombre varchar(100) not null,
    descripcion VARCHAR(250),
    precio DECIMAL(10,2) not null,
    stock  int not NULL, 
    imagen VARCHAR(255),
    estado BOOLEAN not NULL
);

create table carrito(
    id int primary key auto_increment,
    usuario_id int not NULL,
    fecha_creacion TIMESTAMP default current_timestamp
);

create table detalle_carrito(
    id int primary key auto_increment,
    carrito_id int not NULL,
    producto_id int not NULL,
    cantidad int not NULL,
    precio_unitario DECIMAL(10,2) not null
);

create table pedidos(
    id int primary key auto_increment,
    usuario_id int not NULL,
    fecha timestamp default current_timestamp,
    estado varchar(30) not NULL,
    total decimal(10,2) not null
);

create table detalle_pedido(
    id int primary key auto_increment,
    pedido_id int not NULL,
    producto_id int not NULL,
    cantidad int not NULL,
    precio_unitario DECIMAL(10,2) not NULL,
    subtotal decimal(10,2) not NULL
);

