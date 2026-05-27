CREATE DATABASE tienda_tecnologica;
USE tienda_tecnologica;

CREATE TABLE categoria (
    id_categoria INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL
);



CREATE TABLE subcategoria (
    id_subcategoria INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    id_categoria INT,
    FOREIGN KEY (id_categoria)
        REFERENCES categoria(id_categoria)
);

CREATE TABLE proveedor (
    id_proveedor INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    nit VARCHAR(50),
    telefono VARCHAR(20)
);

CREATE TABLE producto (
    id_producto INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    precio DECIMAL(10,2),
    stock INT,
    fecha_registro DATE,
    id_subcategoria INT,
    id_proveedor INT,

    FOREIGN KEY (id_subcategoria)
        REFERENCES subcategoria(id_subcategoria),

    FOREIGN KEY (id_proveedor)
        REFERENCES proveedor(id_proveedor)
);

CREATE TABLE cliente (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100),
    correo VARCHAR(100),
    telefono VARCHAR(20)
);

CREATE TABLE administrador (
    id_admin INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100),
    correo VARCHAR(100)
);

CREATE TABLE venta (
    id_venta INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT,
    id_admin INT,
    fecha DATE,
    total DECIMAL(10,2),

    FOREIGN KEY (id_cliente)
        REFERENCES cliente(id_cliente),

    FOREIGN KEY (id_admin)
        REFERENCES administrador(id_admin)
);

CREATE TABLE detalle_venta (
    id_detalle INT PRIMARY KEY AUTO_INCREMENT,
    id_venta INT,
    id_producto INT,
    cantidad INT,
    precio_unitario DECIMAL(10,2),
    subtotal DECIMAL(10,2),

    FOREIGN KEY (id_venta)
        REFERENCES venta(id_venta),

    FOREIGN KEY (id_producto)
        REFERENCES producto(id_producto)
);

INSERT INTO categoria(nombre)
VALUES
('Tecnología'),
('Hogar');

INSERT INTO subcategoria(nombre, id_categoria)
VALUES
('Audio', 1),
('Computo', 1),
('Cocina', 2);

INSERT INTO proveedor(nombre, nit, telefono)
VALUES
('Sony Colombia', '900111222', '3001112233'),
('Oster', '900333444', '3115556677');

INSERT INTO producto(nombre, precio, stock, fecha_registro, id_subcategoria, id_proveedor)
VALUES
('Audífonos Sony', 250000, 20, '2026-05-20', 1, 1),
('Licuadora Oster', 320000, 15, '2026-05-25', 3, 2);

INSERT INTO cliente(nombre, correo, telefono)
VALUES
('Camilin puñetas', 'camiñetas@gmail.com', '3200000000');

INSERT INTO administrador(nombre, correo)
VALUES
('Susan ahoria Admin', 'admin@gmail.com');

INSERT INTO venta(id_cliente, id_admin, fecha, total)
VALUES
(1, 1, '2026-05-25', 570000);

INSERT INTO detalle_venta(id_venta, id_producto, cantidad, precio_unitario, subtotal)
VALUES
(1, 1, 1, 250000, 250000),
(1, 2, 1, 320000, 320000);

SELECT
	p.nombre AS producto,
    c.nombre AS categoria,
    s.nombre AS subcategoria

FROM producto p

INNER JOIN subcategoria s
ON p.id_subcategoria = s.id_subcategoria

INNER JOIN categoria c
ON s.id_categoria = c.id_categoria

ORDER BY p.fecha_registro DESC;

SELECT
    c.nombre AS cliente,
    a.nombre AS administrador,
    v.total,
    v.fecha

FROM venta v

INNER JOIN cliente c
ON v.id_cliente = c.id_cliente

INNER JOIN administrador a
ON v.id_admin = a.id_admin

ORDER BY v.fecha DESC;

SELECT
    p.nombre AS producto,
    dv.cantidad,
    dv.precio_unitario,
    dv.subtotal

FROM detalle_venta dv

INNER JOIN producto p
ON dv.id_producto = p.id_producto

WHERE dv.id_venta = 1;

SELECT
    p.nombre AS producto,
    pr.nombre AS proveedor,
    pr.nit
    
    FROM producto p

INNER JOIN proveedor pr
ON p.id_proveedor = pr.id_proveedor;

SELECT
    c.nombre AS categoria,
    SUM(dv.subtotal) AS total_vendido

FROM detalle_venta dv

INNER JOIN producto p
ON dv.id_producto = p.id_producto

INNER JOIN subcategoria s
ON p.id_subcategoria = s.id_subcategoria

INNER JOIN categoria c
ON s.id_categoria = c.id_categoria

GROUP BY c.nombre;