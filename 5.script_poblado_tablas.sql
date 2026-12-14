/*POBLADO DE TABLAS*/

/*LIMPIEZA DE POBLADO Y REINICIO DE AUTO_INCREMENT*/
SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE TABLE ofertas;
TRUNCATE TABLE facturas;
TRUNCATE TABLE Reservas;
TRUNCATE TABLE Revision;
TRUNCATE TABLE Vehiculos;
TRUNCATE TABLE Extra;
TRUNCATE TABLE Seguros;
TRUNCATE TABLE Oficinas;
TRUNCATE TABLE Mecanicos;
TRUNCATE TABLE Administradores;
TRUNCATE TABLE Clientes;
TRUNCATE TABLE Usuarios;

SET FOREIGN_KEY_CHECKS = 1;

/* 1. USUARIOS */
INSERT INTO Usuarios (nombre, correo, contraseña) VALUES
('Juan Pérez', 'juanperez@gmail.com', '12345678'),
('Lucía Morales', 'luciamorales@gmail.com', '87654321'),
('Carlos Herrera', 'carlosherrera@gmail.com', '11223344'),
('Elena Domínguez', 'elenadominguez@gmail.com', '44556677'),
('Álvaro Romero', 'alvaroromero@gmail.com', '55667788'),
('Marta Castro', 'martacastro@gmail.com', '22334455'),
('Sofía Navarro', 'sofianavarro@gmail.com', '66778899'),
('Pablo Ruiz', 'pabloruiz@gmail.com', '77889900'),
('Diego Vargas', 'diegovargas@gmail.com', '33445566'),
('Raúl Jiménez', 'rauljimenez@gmail.com', '88990011'),
('Carmen Delgado', 'carmendelgado@gmail.com', '99001122'),
('Andrés Molina', 'andresmolina@gmail.com', '10111213'),
('Irene Serrano', 'ireneserrano@gmail.com', '13141516'),
('Javier Ortega', 'javierortega@gmail.com', '17181920'),
('Nuria Gil', 'nuriagil@gmail.com', '21222324'),
('Tomás Mendoza', 'tomasmendoza@gmail.com', '25262728'),
('Clara Ponce', 'claraponce@gmail.com', '30313233');

/* 2. SUBTIPOS DE USUARIO*/
INSERT INTO Clientes (DNI, telefono, fecha_carnet, UsuarioId) VALUES
('0957896H', 668889578, '1999-02-20', 1),
('12345678A', 611223344, '2018-05-14', 2),
('87654321B', 622334455, '2020-09-22', 3),
('45678912C', 633445566, '2016-04-08', 4),
('78912345D', 644556677, '2021-11-12', 5),
('33445566E', 655667788, '2015-03-10', 13),
('55667788F', 666778899, '2019-07-25', 14),
('66778899G', 677889900, '2014-12-01', 15),
('99887766J', 688990011, '2023-06-15', 16),
('11223344K', 699001122, '2017-01-15', 17);

INSERT INTO Administradores (id_trabajador, UsuarioId) VALUES
(10000123, 6),
(10000125, 7),
(10000126, 8);

INSERT INTO Mecanicos (id_trabajador, UsuarioId) VALUES
(10000124, 9),
(10000127, 10),
(10000128, 11),
(10000129, 12);

/* 3. OFICINAS*/
INSERT INTO Oficinas (ubicacion_recogida, ubicacion_devolucion, horario, telefono) VALUES
('Sevilla', 'Sevilla', '2026-11-01 08:00:00', '657 897 897'),
('Sevilla - Santa Justa', 'Sevilla - Santa Justa', '2026-11-01 08:00:00', '+34 954 100 101'),
('Sevilla - Aeropuerto SVQ', 'Sevilla - Aeropuerto SVQ', '2026-11-01 07:30:00', '+34 954 100 102'),
('Málaga - Centro Vialia', 'Málaga - Centro Vialia', '2026-11-01 09:00:00', '+34 952 200 201'),
('Córdoba - Estación AVE', 'Córdoba - Estación AVE', '2026-11-01 08:30:00', '+34 957 300 301'),
('Cádiz - Puerto', 'Cádiz - Puerto', '2026-11-01 09:00:00', '+34 956 400 401'),
('Granada - Estación AVE', 'Granada - Estación AVE', '2026-11-01 08:00:00', '+34 958 500 501'),
('Huelva - Centro', 'Huelva - Centro', '2026-11-01 09:30:00', '+34 959 600 601');

/* 4. SEGUROS*/
INSERT INTO Seguros (seguro_basico, seguro_premium, precio) VALUES
(TRUE, FALSE, 50.00),
(FALSE, TRUE, 150.00),
(TRUE, TRUE, 150.00);

/* 5. EXTRAS*/
INSERT INTO Extra (tipo, precio_extra) VALUES
('GPS', 20.00),
('sillita_bebe', 20.00),
('conductor_extra', 25.00);

/* 6. VEHÍCULOS*/
INSERT INTO Vehiculos (matricula, tipo_vehiculo, precio_dia, marca, modelo, tipo_estado) VALUES
('1234 LMN', 'SUV', 95.00, 'toyota', 'RAV4', 'disponible'),
('5678 NPR', 'economico', 40.00, 'seat', 'Ibiza', 'disponible'),
('9012 STV', 'automatico', 60.00, 'volkswagen', 'Golf', 'disponible'),
('3456 WXY', 'furgoneta', 75.00, 'ford', 'Transit', 'disponible'),
('7890 BCD', 'economico', 40.00, 'toyota', 'Yaris', 'disponible'),
('2468 FGH', 'SUV', 95.00, 'hyundai', 'Tucson', 'disponible'),
('4321 JKL', 'SUV', 95.00, 'kia', 'Sportage', 'disponible'),
('8765 MNO', 'economico', 40.00, 'renault', 'Clio', 'en_mantenimiento'),
('1357 PQR', 'furgoneta', 75.00, 'mercedes', 'Vito', 'disponible'),
('2469 TUV', 'automatico', 60.00, 'peugeot', '308', 'disponible'),
('3690 XYZ', 'furgoneta', 75.00, 'citroen', 'Berlingo', 'disponible');

/* 7. RESERVAS*/
INSERT INTO Reservas (
	fecha_recogida, fecha_devolucion, fecha_devolucion_real, estado,
	combustible_inicial, combustible_final, fecha_limite, numero_reserva,
	clienteRealizaId, clienteCancelaId, vehiculoId, seguroId, oficinaRecogidaId, oficinaDevolucionId, extraId
) VALUES
('2026-11-10', '2026-11-15', '2026-11-15', 'finalizada',
 40, 20, '2026-11-08', 6,
 1, NULL, 1, 1, 1, 1, 1),

('2026-11-25', '2026-11-28', NULL, 'activa',
 100, NULL, '2026-11-24', 7,
 2, NULL, 2, 1, 2, 2, NULL),

('2026-11-18', '2026-11-20', NULL, 'cancelada',
 100, NULL, '2026-11-17', 8,
 3, 3, 3, 2, 3, 3, 2),

('2026-11-12', '2026-11-16', '2026-11-16', 'finalizada',
 100, 100, '2026-11-11', 9,
 4, NULL, 4, 2, 4, 5, 3),

('2026-11-26', '2026-12-15', NULL, 'activa',
 100, NULL, '2026-11-25', 10,
 5, NULL, 5, 1, 5, 6, 1),

-- Reservas activas
(CURDATE(), DATE_ADD(CURDATE(), INTERVAL 3 DAY), NULL, 'activa',
 100, NULL, DATE_SUB(CURDATE(), INTERVAL 1 DAY), 11,
 1, NULL, 1, 1, 1, 2, 1),

(DATE_SUB(CURDATE(), INTERVAL 2 DAY), CURDATE(), NULL, 'activa',
 100, NULL, DATE_SUB(CURDATE(), INTERVAL 2 DAY), 12,
 4, NULL, 3, 2, 2, 2, 2),

('2026-08-01', '2026-08-04', '2026-08-04', 'finalizada',
 100, 100, '2026-07-30', 13,
 2, NULL, 2, 1, 1, 1, 1),

('2026-09-10', '2026-09-13', '2026-09-13', 'finalizada',
 100, 100, '2026-09-08', 14,
 2, NULL, 4, 1, 2, 2, 3),

('2026-10-05', '2026-10-09', '2026-10-09', 'finalizada',
 100, 100, '2026-10-03', 15,
 2, NULL, 1, 2, 3, 3, 2),

('2026-10-15', '2026-10-18', '2026-10-18', 'finalizada',
 100, 100, '2026-10-13', 16,
 2, NULL, 2, 1, 4, 4, 1),

('2026-10-22', '2026-10-24', '2026-10-24', 'finalizada',
 90, 85, '2026-10-20', 17,
 2, NULL, 5, 3, 2, 3, NULL),
 
('2026-07-14', '2026-07-20', '2026-07-20', 'finalizada',
 100, 90, '2026-07-12', 18,
 6, NULL, 7, 3, 7, 4, 1),

('2026-09-02', '2026-09-05', '2026-09-07', 'finalizada',
 80, 80, '2026-09-01', 19,
 7, NULL, 9, 2, 3, 7, 3),

('2026-10-11', '2026-10-14', NULL, 'cancelada',
 100, NULL, '2026-10-09', 20,
 8, 8, 10, 1, 8, 1, 2),

('2026-11-03', '2026-11-08', '2026-11-08', 'finalizada',
 70, 55, '2026-11-01', 21,
 8, NULL, 6, 3, 4, 6, 2),

('2026-12-01', '2026-12-04', '2026-12-04', 'finalizada',
 100, 100, '2026-11-29', 22,
 9, NULL, 10, 1, 1, 8, NULL),

('2026-12-12', '2026-12-16', NULL, 'activa',
 95, NULL, '2026-12-10', 23,
 6, NULL, 9, 3, 7, 7, 3),

('2026-06-01', '2026-06-04', '2026-06-04', 'finalizada',
 100, 100, '2026-05-30', 24,
 10, NULL, 2, 1, 1, 1, 1),

('2026-07-02', '2026-07-05', '2026-07-05', 'finalizada',
 100, 100, '2026-06-30', 25,
 10, NULL, 4, 2, 2, 2, 3);

/* 8. REVISIONES*/
INSERT INTO Revision (fecha, observaciones, nivel_combustible, vehiculoId, mecanicoId) VALUES
('2026-11-16 10:00:00', 'el coche llego en peor estado al inicial', 20, 1, 1),
('2026-11-17 11:30:00', 'Revisión obligatoria tras devolución de reserva 9. Todo correcto.', 100, 4, 2),
('2026-11-22 09:00:00', 'Chequeo preventivo general en vehículo 6.', 90, 6, 3),
('2026-08-05 09:00:00', 'Revisión tras devolución de reserva 13. Estado general correcto.', 100, 2, 4),
('2026-09-14 10:30:00', 'Revisión tras devolución de reserva 14. Sin incidencias.', 100, 4, 1),
('2026-10-10 08:45:00', 'Revisión tras devolución de reserva 15. Chequeo de filtros y frenos.', 100, 1, 2),
('2026-10-19 11:15:00', 'Revisión tras devolución de reserva 16. Todo correcto.', 100, 2, 3),
('2026-10-25 15:00:00', 'Revisión tras devolución de reserva 17. Ligera diferencia de combustible anotada.', 85, 5, 4),
('2026-07-21 09:30:00', 'Revisión tras devolución de reserva 18. Presión de neumáticos ajustada.', 90, 7, 1),
('2026-09-08 12:15:00', 'Revisión tras devolución de reserva 19. Limpieza interior y frenos.', 80, 9, 2),
('2026-11-09 16:00:00', 'Revisión tras devolución de reserva 21. Reposición de combustible y niveles.', 55, 6, 3),
('2026-12-05 09:20:00', 'Revisión tras devolución de reserva 22. Todo correcto.', 100, 10, 4),
('2026-07-06 10:00:00', 'Revisión tras devolución de reserva 25. Verificación general completada.', 100, 4, 1);

/* 9. FACTURAS*/
INSERT INTO facturas (reservaId, importe_total, penalizacion_cancelacion, penalizacion_combustible) VALUES
(1, 50.00, 0.00, 20.00),
(2, 50.00, 0.00, 0.00),
(3, 150.00, 50.00, 0.00),
(4, 150.00, 0.00, 0.00),
(5, 50.00, 0.00, 0.00),
(6, 50.00, 0.00, 0.00),
(7, 150.00, 0.00, 0.00),
(8, 50.00, 0.00, 0.00),
(9, 50.00, 0.00, 0.00),
(10, 150.00, 0.00, 0.00),
(11, 50.00, 0.00, 0.00),
(12, 150.00, 0.00, 20.00),
(13, 150.00, 0.00, 20.00),
(14, 150.00, 0.00, 0.00),
(15, 50.00, 50.00, 0.00),
(16, 150.00, 0.00, 20.00),
(17, 50.00, 0.00, 0.00),
(18, 150.00, 0.00, 0.00),
(19, 50.00, 0.00, 0.00),
(20, 150.00, 0.00, 0.00);

/* 10. OFERTAS*/
INSERT INTO ofertas (reservaId, descuento_total, oferta_mes, oferta_fidelidad) VALUES
(1, 15.00, 0.00, 1.00),
(4, 20.00, 1.00, 0.00),
(13, 15.00, 1.00, 0.00),
(16, 20.00, 1.00, 0.00),
(19, 15.00, 0.00, 1.00),
(20, 20.00, 1.00, 0.00);

/* 11. ESTADOS DE VEHÍCULOS ALQUILADOS (los en_mantenimiento y disponibles ya están definidos) */
UPDATE Vehiculos SET tipo_estado = 'alquilado' WHERE id IN (5, 9);



/* Rellenar precio_total en Reservas usando los importes de las facturas ya existentes*/
UPDATE Reservas r
JOIN facturas f ON r.id = f.reservaId
SET r.precio_total = f.importe_total;
