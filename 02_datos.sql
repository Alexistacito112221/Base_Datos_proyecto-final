USE barberia_el_puerto;
SET NAMES utf8mb4;

INSERT INTO Clientes
    (id_cliente, nombre, telefono, fecha_nacimiento, fecha_registro)
VALUES
    (1, 'Luis Alberto Cota', '6221000001', DATE_SUB(CURDATE(), INTERVAL 25 YEAR), DATE_SUB(CURDATE(), INTERVAL 210 DAY)),
    (2, 'Marco Antonio Ruiz', '6221000002', STR_TO_DATE(CONCAT(YEAR(CURDATE()) - 31, '-', LPAD(MONTH(CURDATE()), 2, '0'), '-01'), '%Y-%m-%d'), DATE_SUB(CURDATE(), INTERVAL 190 DAY)),
    (3, 'Javier Soto Valenzuela', '6221000003', STR_TO_DATE(CONCAT(YEAR(CURDATE()) - 22, '-', LPAD(MONTH(CURDATE()), 2, '0'), '-20'), '%Y-%m-%d'), DATE_SUB(CURDATE(), INTERVAL 175 DAY)),
    (4, 'Daniel Moreno', '6221000004', DATE_SUB(CURDATE(), INTERVAL 33 YEAR), DATE_SUB(CURDATE(), INTERVAL 160 DAY)),
    (5, 'Ernesto Gaxiola', '6221000005', DATE_SUB(CURDATE(), INTERVAL 27 YEAR), DATE_SUB(CURDATE(), INTERVAL 145 DAY)),
    (6, 'Pedro Valdez', '6221000006', NULL, DATE_SUB(CURDATE(), INTERVAL 130 DAY)),
    (7, 'Sergio Cañez', '6221000007', DATE_SUB(CURDATE(), INTERVAL 40 YEAR), DATE_SUB(CURDATE(), INTERVAL 115 DAY)),
    (8, 'Héctor Armenta', '6221000008', NULL, DATE_SUB(CURDATE(), INTERVAL 100 DAY)),
    (9, 'Iván Contreras', '6221000009', DATE_SUB(CURDATE(), INTERVAL 30 YEAR), DATE_SUB(CURDATE(), INTERVAL 85 DAY)),
    (10, 'Raúl Valenzuela', '6221000010', DATE_SUB(CURDATE(), INTERVAL 24 YEAR), DATE_SUB(CURDATE(), INTERVAL 70 DAY));

INSERT INTO Barberos
    (id_barbero, nombre, fecha_ingreso, porcentaje_comision)
VALUES
    (1, 'Carlos Méndez', DATE_SUB(CURDATE(), INTERVAL 300 DAY), 40.00),
    (2, 'Andrés Valdez', DATE_SUB(CURDATE(), INTERVAL 280 DAY), 35.00),
    (3, 'Miguel Flores', DATE_SUB(CURDATE(), INTERVAL 260 DAY), 38.00),
    (4, 'José Cota', DATE_SUB(CURDATE(), INTERVAL 240 DAY), 32.00),
    (5, 'Ricardo López', DATE_SUB(CURDATE(), INTERVAL 220 DAY), 40.00),
    (6, 'Omar Sánchez', DATE_SUB(CURDATE(), INTERVAL 200 DAY), 36.00),
    (7, 'Jesús Robles', DATE_SUB(CURDATE(), INTERVAL 180 DAY), 30.00),
    (8, 'Daniel García', DATE_SUB(CURDATE(), INTERVAL 160 DAY), 42.00),
    (9, 'Fernando Ruiz', DATE_SUB(CURDATE(), INTERVAL 140 DAY), 35.00),
    (10, 'Alfonso Paredes', DATE_SUB(CURDATE(), INTERVAL 120 DAY), 33.00);

INSERT INTO Servicios
    (id_servicio, nombre, duracion_minutos, precio)
VALUES
    (1, 'Corte clásico', 30, 180.00),
    (2, 'Corte degradado', 40, 220.00),
    (3, 'Arreglo de barba', 25, 140.00),
    (4, 'Delineado', 15, 90.00),
    (5, 'Corte infantil', 30, 150.00),
    (6, 'Afeitado tradicional', 30, 160.00),
    (7, 'Lavado y peinado', 20, 100.00),
    (8, 'Corte y barba', 55, 300.00),
    (9, 'Mascarilla facial', 20, 120.00),
    (10, 'Tinte', 60, 350.00);

INSERT INTO Productos
    (id_producto, nombre, marca, precio, existencia)
VALUES
    (1, 'Pomada mate', 'Norte Barber', 230.00, 18),
    (2, 'Cera fijadora', 'Puerto Style', 180.00, 22),
    (3, 'Aceite para barba', 'Barba Sur', 210.00, 14),
    (4, 'Shampoo', 'Norte Barber', 160.00, 25),
    (5, 'Bálsamo para barba', 'Barba Sur', 195.00, 12),
    (6, 'Polvo texturizador', 'Puerto Style', 240.00, 10),
    (7, 'After shave', 'Clásico MX', 175.00, 16),
    (8, 'Peine de bolsillo', 'Clásico MX', 85.00, 30),
    (9, 'Crema para peinar', 'Norte Barber', 155.00, 20),
    (10, 'Tónico capilar', 'Puerto Style', 260.00, 9);

INSERT INTO Citas
    (id_cita, id_cliente, id_barbero, fecha_hora, estado)
VALUES
    (1, 1, 1, DATE_SUB(NOW(), INTERVAL 1 DAY), 'atendida'),
    (2, 1, 1, DATE_SUB(NOW(), INTERVAL 3 DAY), 'atendida'),
    (3, 1, 1, DATE_SUB(NOW(), INTERVAL 5 DAY), 'atendida'),
    (4, 1, 1, DATE_SUB(NOW(), INTERVAL 8 DAY), 'atendida'),
    (5, 1, 1, DATE_SUB(NOW(), INTERVAL 10 DAY), 'atendida'),
    (6, 1, 1, DATE_SUB(NOW(), INTERVAL 12 DAY), 'atendida'),
    (7, 2, 1, DATE_SUB(NOW(), INTERVAL 14 DAY), 'atendida'),
    (8, 2, 1, DATE_SUB(NOW(), INTERVAL 16 DAY), 'atendida'),
    (9, 2, 1, DATE_SUB(NOW(), INTERVAL 18 DAY), 'atendida'),
    (10, 3, 1, DATE_SUB(NOW(), INTERVAL 20 DAY), 'atendida'),
    (11, 3, 1, DATE_SUB(NOW(), INTERVAL 22 DAY), 'atendida'),
    (12, 3, 1, DATE_SUB(NOW(), INTERVAL 24 DAY), 'atendida'),
    (13, 3, 2, DATE_SUB(NOW(), INTERVAL 26 DAY), 'atendida'),
    (14, 4, 2, DATE_SUB(NOW(), INTERVAL 28 DAY), 'atendida'),
    (15, 4, 3, DATE_SUB(NOW(), INTERVAL 30 DAY), 'atendida'),
    (16, 5, 3, DATE_SUB(NOW(), INTERVAL 32 DAY), 'atendida'),
    (17, 5, 4, DATE_SUB(NOW(), INTERVAL 34 DAY), 'atendida'),
    (18, 5, 4, DATE_SUB(NOW(), INTERVAL 36 DAY), 'atendida'),
    (19, 5, 5, DATE_SUB(NOW(), INTERVAL 38 DAY), 'atendida'),
    (20, 5, 5, DATE_SUB(NOW(), INTERVAL 40 DAY), 'atendida'),
    (21, 6, 6, DATE_SUB(NOW(), INTERVAL 42 DAY), 'atendida'),
    (22, 6, 6, DATE_SUB(NOW(), INTERVAL 44 DAY), 'atendida'),
    (23, 7, 7, DATE_SUB(NOW(), INTERVAL 46 DAY), 'atendida'),
    (24, 7, 7, DATE_SUB(NOW(), INTERVAL 48 DAY), 'atendida'),
    (25, 7, 8, DATE_SUB(NOW(), INTERVAL 50 DAY), 'atendida'),
    (26, 8, 8, DATE_SUB(NOW(), INTERVAL 52 DAY), 'atendida'),
    (27, 8, 9, DATE_SUB(NOW(), INTERVAL 54 DAY), 'atendida'),
    (28, 8, 9, DATE_SUB(NOW(), INTERVAL 56 DAY), 'atendida'),
    (29, 9, 10, DATE_SUB(NOW(), INTERVAL 58 DAY), 'atendida'),
    (30, 9, 10, DATE_SUB(NOW(), INTERVAL 60 DAY), 'atendida'),
    (31, 2, 2, DATE_ADD(NOW(), INTERVAL 2 DAY), 'agendada'),
    (32, 4, 3, DATE_SUB(NOW(), INTERVAL 9 DAY), 'cancelada'),
    (33, 6, 4, DATE_SUB(NOW(), INTERVAL 11 DAY), 'no asistió'),
    (34, 7, 1, DATE_SUB(NOW(), INTERVAL 13 DAY), 'no asistió'),
    (35, 8, 5, DATE_SUB(NOW(), INTERVAL 15 DAY), 'cancelada'),
    (36, 3, 6, DATE_ADD(NOW(), INTERVAL 5 DAY), 'agendada');

INSERT INTO CitaServicio
    (id_cita_servicio, id_cita, id_servicio, precio_cobrado)
VALUES
    (1, 1, 1, 180.00),
    (2, 1, 2, 220.00),
    (3, 2, 2, 220.00),
    (4, 2, 3, 140.00),
    (5, 3, 3, 140.00),
    (6, 4, 4, 90.00),
    (7, 5, 5, 150.00),
    (8, 6, 6, 160.00),
    (9, 7, 7, 100.00),
    (10, 8, 8, 300.00),
    (11, 9, 9, 120.00),
    (12, 10, 1, 180.00),
    (13, 11, 2, 220.00),
    (14, 12, 3, 140.00),
    (15, 13, 4, 90.00),
    (16, 14, 5, 150.00),
    (17, 15, 6, 160.00),
    (18, 16, 7, 100.00),
    (19, 17, 8, 300.00),
    (20, 18, 9, 120.00),
    (21, 19, 1, 180.00),
    (22, 20, 2, 220.00),
    (23, 21, 3, 140.00),
    (24, 22, 4, 90.00),
    (25, 23, 5, 150.00),
    (26, 24, 6, 160.00),
    (27, 25, 7, 100.00),
    (28, 26, 8, 300.00),
    (29, 27, 9, 120.00),
    (30, 28, 1, 180.00),
    (31, 29, 2, 220.00),
    (32, 30, 3, 140.00);

INSERT INTO VentaProducto
    (id_venta_producto, id_producto, id_cita, fecha_venta, cantidad, precio_cobrado)
VALUES
    (1, 1, 1, DATE_SUB(NOW(), INTERVAL 1 DAY), 3, 230.00),
    (2, 2, 2, DATE_SUB(NOW(), INTERVAL 3 DAY), 1, 180.00),
    (3, 3, 3, DATE_SUB(NOW(), INTERVAL 5 DAY), 1, 210.00),
    (4, 4, 4, DATE_SUB(NOW(), INTERVAL 8 DAY), 1, 160.00),
    (5, 5, 5, DATE_SUB(NOW(), INTERVAL 10 DAY), 1, 195.00),
    (6, 6, 6, DATE_SUB(NOW(), INTERVAL 12 DAY), 1, 240.00),
    (7, 7, 7, DATE_SUB(NOW(), INTERVAL 14 DAY), 1, 175.00),
    (8, 8, 8, DATE_SUB(NOW(), INTERVAL 16 DAY), 2, 85.00),
    (9, 9, 9, DATE_SUB(NOW(), INTERVAL 18 DAY), 1, 155.00),
    (10, 10, 10, DATE_SUB(NOW(), INTERVAL 20 DAY), 1, 260.00),
    (11, 1, 11, DATE_SUB(NOW(), INTERVAL 22 DAY), 1, 230.00),
    (12, 2, 12, DATE_SUB(NOW(), INTERVAL 24 DAY), 1, 180.00),
    (13, 3, 13, DATE_SUB(NOW(), INTERVAL 26 DAY), 1, 210.00),
    (14, 4, 14, DATE_SUB(NOW(), INTERVAL 28 DAY), 1, 160.00),
    (15, 5, 15, DATE_SUB(NOW(), INTERVAL 30 DAY), 1, 195.00),
    (16, 6, 16, DATE_SUB(NOW(), INTERVAL 32 DAY), 1, 240.00),
    (17, 7, 17, DATE_SUB(NOW(), INTERVAL 34 DAY), 1, 175.00),
    (18, 8, 18, DATE_SUB(NOW(), INTERVAL 36 DAY), 1, 85.00),
    (19, 9, 19, DATE_SUB(NOW(), INTERVAL 38 DAY), 1, 155.00),
    (20, 10, 20, DATE_SUB(NOW(), INTERVAL 40 DAY), 1, 260.00),
    (21, 1, 21, DATE_SUB(NOW(), INTERVAL 42 DAY), 1, 230.00),
    (22, 2, 22, DATE_SUB(NOW(), INTERVAL 44 DAY), 1, 180.00),
    (23, 3, 23, DATE_SUB(NOW(), INTERVAL 46 DAY), 1, 210.00),
    (24, 4, 24, DATE_SUB(NOW(), INTERVAL 48 DAY), 1, 160.00),
    (25, 5, 25, DATE_SUB(NOW(), INTERVAL 50 DAY), 1, 195.00),
    (26, 6, 26, DATE_SUB(NOW(), INTERVAL 52 DAY), 1, 240.00),
    (27, 7, 27, DATE_SUB(NOW(), INTERVAL 54 DAY), 1, 175.00),
    (28, 8, 28, DATE_SUB(NOW(), INTERVAL 56 DAY), 1, 85.00),
    (29, 9, 29, DATE_SUB(NOW(), INTERVAL 58 DAY), 1, 155.00),
    (30, 10, 30, DATE_SUB(NOW(), INTERVAL 60 DAY), 1, 260.00),
    (31, 10, NULL, DATE_SUB(NOW(), INTERVAL 2 DAY), 1, 260.00);
