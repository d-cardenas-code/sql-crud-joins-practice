-- CREATE DATABASE nova_tecnologia;

USE nova_tecnologia;

-- ================= FASE 1: CREACIÓN =================

/*
CREATE TABLE clientes(
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100),
    telefono VARCHAR(20),
    ciudad VARCHAR(50)
);
*/

/*
CREATE TABLE pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    producto VARCHAR(100) NOT NULL,
    fecha DATE NOT NULL,
    total DECIMAL(12, 2) NOT NULL,
    id_cliente INT NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);
*/

-- ================= FASE 2: INSERTAR INFORMACIÓN =================

/*
INSERT INTO clientes (nombre, correo, telefono, ciudad)
VALUES 
('Laura Gomez', 'lauragomez@ejemplo.com', '3154269870', 'Medellin'),
('Andres Ruiz', 'andresruiz@ejemplo.com', '3145264789', 'Bogota'),
('Sofia Torres', 'sofiatorres@ejemplo.com', '3164289478', 'Cali'),
('Daniel Lopez', 'daniellopez@ejemplo.com', '3125489756', 'Medellin'),
('Valentina Perez', 'valentinaperez@ejemplo.com', '3225489761', 'Itagüi'),
('Miguel Castro', 'miguelcastro@ejemplo.com', '3108745632', 'Envigado');
*/

/*
INSERT INTO pedidos (producto, fecha, total, id_cliente) VALUES
('Computador', '2026-10-01', 2500000.00, 1),
('Mouse', '2026-10-02', 45000.00, 2),
('Teclado', '2026-10-03', 85000.00, 2),
('Monitor', '2026-10-04', 650000.00, 3),
('Impresora', '2026-10-05', 850000.00, 2),
('Audifonos', '2026-10-06', 120000.00, 4),
('Portatil', '2026-10-07', 3200000.00, 3),
('Memoria USB', '2026-10-08', 35000.00, 5),
('Disco SSD', '2026-10-09', 280000.00, 4),
('Camara web', '2026-10-10', 150000.00, 5);
*/

-- ================= FASE 3: CONSULTAS =================

/*

-- Consultar todos los clientes
SELECT * FROM clientes;


-- Consultar todos los pedidos
SELECT * FROM pedidos;
*/

/*
-- Mostrar nombres y correos de los cliente
SELECT 
c.nombre,
c.correo
FROM clientes c;
*/

/*
-- Clientes que viven en Medellin
SELECT * FROM clientes 
WHERE ciudad = 'Medellin';
*/

/*
-- Vista de un repartidor
SELECT 
c.nombre AS Cliente,
c.ciudad,
c.telefono,
p.producto,
p.fecha
FROM clientes c
INNER JOIN pedidos p
ON c.id_cliente = p.id_cliente;
*/

/*
-- Pedidos superiores a $500.000
SELECT * FROM pedidos WHERE total > 500000;
*/

/*
-- Pedidos del cliente con ID 3
SELECT * FROM pedidos WHERE id_cliente = 3;
*/

/*
-- Pedido del producto Mouse
SELECT * FROM pedidos WHERE producto='Mouse';
*/

-- ================= FASE 4: ACTUALIZAR DATOS =================

/*
-- Cambiar nombre a Cliente 1
UPDATE clientes
SET nombre = 'Laura Maria Gomez'
WHERE id_cliente=1;
*/

/*
-- Actualizar telefono a Cliente 2
UPDATE clientes 
SET telefono = '3109876543' 
WHERE id_cliente = 2;
*/

/*
-- Cambiar ciudad a Medellin de Cliente  3
UPDATE clientes
SET ciudad = 'Medellin'
WHERE id_cliente = 3;
*/

/*
-- Actualizar total a $2800000 Pedido 1
UPDATE pedidos
SET total = 2800000
WHERE id_pedido = 1;
*/

/*
-- Cambiar a Mouse inalambrico y total $75.000 Pedido 2
UPDATE pedidos
SET
producto = 'Mouse inalambrico',
total=75000
WHERE id_pedido = 2;
*/

/*
-- Cambiar al cliente asociado al ID 4 en P5
UPDATE pedidos
SET id_cliente = 4
WHERE id_pedido = 5;
*/

-- ================= FASE 5: CONSULTAS RELACIONADAS =================

/*
-- Nombre del cliente y producto comprado
SELECT 
c.nombre,
p.producto
FROM clientes c
INNER JOIN pedidos p ON c.id_cliente=p.id_cliente;
*/

/*
-- Nombre, ciudad, producto, fecha y total
SELECT 
c.nombre,
c.ciudad,
p.producto,
p.fecha,
p.total
FROM clientes c
INNER JOIN pedidos p ON c.id_cliente=p.id_cliente;
*/

/*
-- Todos los clientes, incluso sin pedidos
SELECT *
FROM clientes c
LEFT JOIN pedidos p ON c.id_cliente=p.id_cliente;
*/

/*
-- Todos los pedidos y sus clientes
SELECT *
FROM clientes c
RIGHT JOIN pedidos p ON c.id_cliente=p.id_cliente;
*/

/*
-- Pedidos superiores a $500.000 con cliente
SELECT 
p.total,
c.nombre
FROM pedidos p
INNER JOIN clientes c ON p.id_cliente=c.id_cliente
WHERE p.total>500000;
*/

/*
-- Usar c (clienres) y p (pedidos)
SELECT 
c.*,
p.*
FROM clientes AS c
INNER JOIN pedidos AS p ON p.id_cliente=c.id_cliente;
*/

/*
-- Mostrar: Cliente, Articulo, Fecha_compra, Valor_compra
SELECT 
c.nombre AS Cliente,
p.producto AS Articulo,
p.fecha AS Fecha_compra,
p.total AS Valor_compra
FROM clientes c
INNER JOIN pedidos p ON c.id_cliente=p.id_cliente;
*/

-- ================= FASE 6: ELIMINAR DATOS =================

/*
-- Eliminar el pedido con ID 8
DELETE FROM pedidos WHERE id_pedido=8;
*/

/*
-- Eliminar el pedido de la Camara web
DELETE FROM pedidos WHERE producto='Camara web';
*/

/*
-- Intentar eliminar el cliente con ID 1
DELETE FROM clientes WHERE id_cliente=1;
*/

/*
-- Eliminar el cliente Miguel Castro (no tiene pedidos)
DELETE FROM clientes WHERE nombre='Miguel Castro';
*/


-- Consultar nuevamente ambas tablas
SELECT * FROM clientes;
SELECT * FROM pedidos;

