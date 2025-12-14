CREATE TABLE producto (
id_producto INT PRIMARY KEY AUTO_INCREMENT,
nombre VARCHAR (50),
descripcion VARCHAR (50),
precio INT NOT NULL,
cantidad INT );

CREATE TABLE proveedor (
id_proveedor INT PRIMARY KEY AUTO_INCREMENT,
nombre VARCHAR (50),
direccion VARCHAR (50),
telefono INT NOT NULL,
correo VARCHAR (50) );

CREATE TABLE tipo (
id_tipo INT PRIMARY KEY AUTO_INCREMENT,
nombre VARCHAR (50) );
-- se creo tabla de tipo transaccion para cumplir con la normalizacion

CREATE TABLE transaccion (
id_trans INT PRIMARY KEY AUTO_INCREMENT,
fk_id_producto INT,
fk_id_proveedor INT,
fk_id_tipo INT,
cantidad INT,
fecha DATE,
FOREIGN KEY (fk_id_producto) REFERENCES producto(id_producto),
FOREIGN KEY (fk_id_proveedor) REFERENCES proveedor(id_proveedor),
FOREIGN KEY (fk_id_tipo) REFERENCES tipo(id_tipo)
);

INSERT INTO producto (id_producto, nombre, descripcion, precio, cantidad) VALUES
(1,'Cuadernos', 'cuadernos una linea marca acme', '2100', '300'),
(2, 'Lapices', 'caja de 5 lapices', '100', '150'),
(3, 'Carpetas', '10 carpetas', '150', '50'),
(4, 'Resma papel', '500 hojas', '400', '80'),
(5, 'Corchetes', 'caja de 100', '50', '200');

 INSERT INTO proveedor (id_proveedor, nombre, direccion, telefono, correo) VALUES
 (1, 'Lápiz Lopez', 'Calle A', '555231', 'lapizlopez@gmail.com'),
 (2, 'Libreria San Pablo', 'Calle B', '321555', 'sanpablolr@gmail.com'),
 (3, 'Libreria Nacional', 'Calle C' , '123456', 'liberianacional@gmail..com');
 
 INSERT INTO tipo (id_tipo, nombre) VALUES
 (1, 'Compra'),
 (2, 'Venta') ;
 
 INSERT INTO transaccion (id_trans, fk_id_producto, fk_id_proveedor, fk_id_tipo, cantidad, fecha) VALUES
 (1, 3, 2, 1, '30', '2025-07-12'),
 (2, 2, 2, 2, '27', '2025-07-15'),
 (3, 4, 3, 2, '10', '2025-07-17'),
 (4, 1, 1, 1, '23', '2025-07-17'),
 (5, 4, 3, 2, '2', '2025-07-17'),
(6, 2, 1, 1, '100', '2025-07-17'),
(7, 3, 3, 1, '25', '2025-07-23'),
(8, 5, 2, 2, '5', '2025-07-26'),
(9, 5, 2, 2, '15', '2025-07-30');
 
 -- Consultas basicas. 
 -- Recuperar productos en el inventarios
 SELECT 
 nombre,
 cantidad AS Disponible_inventario FROM producto;
 
 --  Reucperar proveedores que sumunistran productos especificos.
 SELECT 
 p.nombre,
 producto.nombre,
 t.fk_id_tipo, 
 t.fk_id_proveedor             
 FROM transaccion t 
 JOIN proveedor p ON p.id_proveedor = t.fk_id_proveedor
 JOIN producto ON producto.id_producto = t.fk_id_producto
 WHERE t.fk_id_tipo = 1;


-- Consulta las transacciones realizadas en una fecha específica

SELECT 
t.nombre,
fk_id_tipo,
fecha
FROM transaccion
JOIN tipo t ON t.id_tipo = transaccion.fk_id_tipo
WHERE DATE(transaccion.fecha) = '2025-07-17';


SELECT 
SUM(t.cantidad)  AS Productos_vendidos ,
COUNT(t.fk_id_tipo) AS cantidad_ventas
FROM transaccion t WHERE t.fk_id_tipo = 2 ;

-- valor total de las compras
SELECT 
SUM(t.cantidad * p.precio) AS total_compras

FROM transaccion t 
JOIN producto p ON p.id_producto = t.fk_id_producto 
WHERE t.fk_id_tipo = 1;

-- Manipulación de Datos (DML)
-- Inserta datos en las tablas productos, proveedores y transacciones.
-- se agregaron dos nuevosa productos y proveedores
INSERT INTO producto (id_producto, nombre, descripcion, precio, cantidad) VALUES
('6', 'Resaltadores', 'Caja de 5', '80', '25'),
('7', 'PostIt', 'Paquete de 5x50', '50', '12');

 INSERT INTO proveedor (id_proveedor, nombre, direccion, telefono, correo) VALUES
 ('4', 'Papeleria San José', 'Calle d', '333222', 'sanjose@gmail.com'),
 ('5', 'Papeleria Rebecca', 'Calle e', '323888', 'pprebeca@gmail.com');
 
 INSERT INTO transaccion (id_trans, fk_id_producto, fk_id_proveedor, fk_id_tipo, cantidad, fecha) VALUES
('10', '6', '4', '1', '30', '2025-07-31'),
('11', '7', '5', '2', 25, '2025-07-31');
-- revisar --
SELECT
p.nombre AS compras,
p.cantidad + SUM(t.cantidad) AS inv_post_compras;

-- se actualizan las cantidades en ele inventario
UPDATE producto
SET cantidad = cantidad + 25
WHERE id_producto = 1;
-- hubo un error la cantidad correcta es 23
START transaction;
UPDATE producto
SET cantidad = cantidad + 23 -25
WHERE id_producto = 1;

UPDATE producto
SET cantidad = cantidad - 25 + 100
WHERE id_producto = 2;

UPDATE producto
SET cantidad = cantidad + 30 + 25
WHERE id_producto = 3;

UPDATE producto
SET cantidad = cantidad -10 -2 
WHERE id_producto = 4;

UPDATE producto
SET cantidad = cantidad - 5 - 5
WHERE id_producto = 5;

UPDATE producto
SET cantidad = cantidad + 30
WHERE id_producto = 6;

UPDATE producto
SET cantidad = cantidad - 11
WHERE id_producto = 7;

UPDATE producto
SET cantidad = cantidad - 1
WHERE id_producto = 7;
-- Elimina un producto de la base de datos si ya no está disponible.

START TRANSACTION;
DELETE FROM transaccion WHERE fk_id_producto = 5;

DELETE FROM producto WHERE id_producto = 5;
COMMIT;

-- Realiza una consulta que recupere el total de ventas de un producto durante el mes anterior.
-- Como hice las tranbsacciones en un solo mes voy a cambiar una fecha para poder hacer la consulta
UPDATE transaccion
set fecha = '2025-08-30'
WHERE id_trans = 1;



                
-- revisar---
 
  
-- SELECT 
-- t.fk_id_tipo,
-- p.nombre,
-- producto.id_producto
-- FROM transaccion t
-- JOIN producto ON producto.id_producto = t.fk_id_producto
 -- JOIN proveedor p WHERE t.fk_id_tipo = 1
 -- GROUP BY t.fk_id_tipo, p.nombre, t.fk_id_producto;   --                                                     
 
 

DELETE FROM producto;




SELECT -- p.nombre, SUM(p.cantidad - t.cantidad) AS Compras  FROM transaccion t JOIN producto p ON p.id_producto = t.fk_id_producto WHERE t.fk_id_tipo = 1 LIMIT 0, 2000
