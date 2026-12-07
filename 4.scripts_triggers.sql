-- LIMPIEZA DE TRIGGERS EXISTENTES

DROP TRIGGER IF EXISTS disponibilidad_vehiculo;
DROP TRIGGER IF EXISTS restriccion_fecha_devolucion;
DROP TRIGGER IF EXISTS penalizacion_combustible;
DROP TRIGGER IF EXISTS penalizacion_cancelacion;
DROP TRIGGER IF EXISTS seguro_obligatorio;
DROP TRIGGER IF EXISTS antiguedad_carnet;
DROP TRIGGER IF EXISTS oferta_fidelidad;
DROP TRIGGER IF EXISTS vehiculo_a_mantenimiento;

-- BLOQUE 1: REGLAS DE NEGOCIO Y PRUEBAS DE ACEPTACIÓN (RN-001 a RN-008)

-- RN-001: Un vehículo no puede ser reservado si está en mantenimiento o alquilado

DELIMITER //
CREATE TRIGGER disponibilidad_vehiculo
BEFORE INSERT ON Reservas
FOR EACH ROW
BEGIN
    DECLARE v_estado VARCHAR(50);

    SELECT tipo_estado INTO v_estado
    FROM Vehiculos
    WHERE id = NEW.vehiculoId;

    IF v_estado IN ('en_mantenimiento', 'alquilado') THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'RN-001: El vehículo no está disponible (en mantenimiento o ya alquilado).';
    END IF;
END //
DELIMITER ;

-- PRUEBAS DE ACEPTACIÓN RN-001:

-- Caso positivo (Vehículo disponible -> Se crea la reserva):
UPDATE Vehiculos SET tipo_estado = 'disponible' WHERE id = 1;
INSERT INTO Reservas (id, fecha_recogida, fecha_devolucion, estado, combustible_inicial, fecha_limite, numero_reserva, clienteRealizaId, vehiculoId, seguroId, oficinaRecogidaId, oficinaDevolucionId)
VALUES (901, '2026-12-10', '2026-12-15', 'activa', 50, '2026-12-08', 90001, 1, 1, 1, 1, 1);

-- Caso negativo (Vehículo en mantenimiento -> DEBE FALLAR):
UPDATE Vehiculos SET tipo_estado = 'en_mantenimiento' WHERE id = 1;
INSERT INTO Reservas (fecha_recogida, fecha_devolucion, estado, combustible_inicial, fecha_limite, numero_reserva, clienteRealizaId, vehiculoId, seguroId, oficinaRecogidaId, oficinaDevolucionId)
VALUES ('2026-12-20', '2026-12-25', 'activa', 50, '2026-12-18', 90002, 1, 1, 1, 1, 1);

-- Eliminar prueba de aceptacion
DELETE FROM Reservas WHERE id = 901;
UPDATE Vehiculos SET tipo_estado = 'disponible' WHERE id = 1;

-- RN-002: Un vehículo no puede ser devuelto más tarde de la fecha pactada

DELIMITER //
CREATE TRIGGER restriccion_fecha_devolucion
BEFORE UPDATE ON Reservas
FOR EACH ROW
BEGIN
    IF NEW.estado = 'finalizada' AND OLD.estado != 'finalizada' THEN
        IF NEW.fecha_devolucion_real > NEW.fecha_devolucion THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'RN-002: Un vehículo no puede ser devuelto más tarde de la fecha pactada.';
        END IF;
    END IF;
END //
DELIMITER ;

-- PRUEBAS DE ACEPTACIÓN RN-002:

-- Caso negativo (Devolución posterior a fecha pactada -> DEBE FALLAR):
UPDATE Reservas SET estado = 'finalizada', fecha_devolucion_real = '2026-12-18' WHERE id = 901;

-- Caso positivo (Devolución en fecha pactada o anterior -> Se cierra con éxito):
UPDATE Reservas SET estado = 'finalizada', fecha_devolucion_real = '2026-12-15' WHERE id = 901;

-- Eliminar prueba de aceptacion
DELETE FROM Reservas WHERE id = 902;
UPDATE Vehiculos SET tipo_estado = 'disponible' WHERE id = 1;

-- RN-003: Si combustible_final < combustible_inicial, penalización (2.00€/litro)
DELIMITER //
CREATE TRIGGER penalizacion_combustible
AFTER UPDATE ON Reservas
FOR EACH ROW
BEGIN
    DECLARE v_multa_combustible DECIMAL(10,2) DEFAULT 0.00;

    IF NEW.estado = 'finalizada' AND OLD.estado != 'finalizada' THEN
        IF NEW.combustible_final IS NOT NULL AND NEW.combustible_final < NEW.combustible_inicial THEN
            SET v_multa_combustible = (NEW.combustible_inicial - NEW.combustible_final) * 2.00;
            
            UPDATE facturas
            SET penalizacion_combustible = COALESCE(penalizacion_combustible, 0.00) + v_multa_combustible,
                importe_total = importe_total + v_multa_combustible
            WHERE reservaId = NEW.id;
        END IF;
    END IF;
END //
DELIMITER ;

-- PRUEBAS DE ACEPTACIÓN RN-003:

-- Caso sin penalizacion
UPDATE Vehiculos SET tipo_estado = 'disponible' WHERE id = 1;
INSERT INTO Reservas (id, fecha_recogida, fecha_devolucion, estado, combustible_inicial, fecha_limite, numero_reserva, clienteRealizaId, vehiculoId, seguroId, oficinaRecogidaId, oficinaDevolucionId)
VALUES (903, '2026-12-01', '2026-12-05', 'activa', 50, '2026-11-29', 90030, 1, 1, 1, 1, 1);
INSERT INTO facturas (reservaId, importe_total, penalizacion_combustible) VALUES (903, 150.00, 0.00);

-- Caso con penalización (Devuelve 40L de 50L -> Suma 20.00€):
UPDATE Reservas SET estado = 'finalizada', fecha_devolucion_real = '2026-12-05', combustible_final = 40 WHERE id = 903;
SELECT reservaId, penalizacion_combustible, importe_total FROM facturas WHERE reservaId = 903;

-- Eliminar prueba de aceptacion
DELETE FROM facturas WHERE reservaId = 903;
DELETE FROM Reservas WHERE id = 903;
UPDATE Vehiculos SET tipo_estado = 'disponible' WHERE id = 1;

-- RN-004: Si se cancela después de la fecha_limite, penalización de 50.00€

DELIMITER //
CREATE TRIGGER penalizacion_cancelacion
AFTER UPDATE ON Reservas
FOR EACH ROW
BEGIN
    DECLARE v_multa_cancelacion DECIMAL(10,2) DEFAULT 50.00;

    IF NEW.estado = 'cancelada' AND OLD.estado != 'cancelada' THEN
        IF CURDATE() > NEW.fecha_limite THEN
            UPDATE facturas
            SET penalizacion_cancelacion = COALESCE(penalizacion_cancelacion, 0.00) + v_multa_cancelacion,
                importe_total = importe_total + v_multa_cancelacion
            WHERE reservaId = NEW.id;
        END IF;
    END IF;
END //
DELIMITER ;

-- PRUEBAS DE ACEPTACIÓN RN-004:
UPDATE Vehiculos SET tipo_estado = 'disponible' WHERE id = 1;

-- Caso 1 (Cancelación en plazo -> Sin penalización):
INSERT INTO Reservas (id, fecha_recogida, fecha_devolucion, estado, combustible_inicial, fecha_limite, numero_reserva, clienteRealizaId, vehiculoId, seguroId, oficinaRecogidaId, oficinaDevolucionId)
VALUES (9041, '2026-12-20', '2026-12-25', 'activa', 50, DATE_ADD(CURDATE(), INTERVAL 2 DAY), 90041, 1, 1, 1, 1, 1);
INSERT INTO facturas (reservaId, importe_total, penalizacion_cancelacion) VALUES (9041, 100.00, 0.00);

UPDATE Reservas SET estado = 'cancelada' WHERE id = 9041;
SELECT reservaId, penalizacion_cancelacion, importe_total FROM facturas WHERE reservaId = 9041;

-- Caso 2 (Cancelación fuera de plazo -> Suma 50.00€):
INSERT INTO Reservas (id, fecha_recogida, fecha_devolucion, estado, combustible_inicial, fecha_limite, numero_reserva, clienteRealizaId, vehiculoId, seguroId, oficinaRecogidaId, oficinaDevolucionId)
VALUES (9042, '2026-12-20', '2026-12-25', 'activa', 50, DATE_SUB(CURDATE(), INTERVAL 1 DAY), 90042, 1, 1, 1, 1, 1);
INSERT INTO facturas (reservaId, importe_total, penalizacion_cancelacion) VALUES (9042, 100.00, 0.00);

UPDATE Reservas SET estado = 'cancelada' WHERE id = 9042;
SELECT reservaId, penalizacion_cancelacion, importe_total FROM facturas WHERE reservaId = 9042;

-- Eliminar prueba de aceptacion
DELETE FROM facturas WHERE reservaId IN (9041, 9042);
DELETE FROM Reservas WHERE id IN (9041, 9042);

-- RN-005: Es obligatorio tener al menos un tipo de seguro (básico o premium)

DELIMITER //
CREATE TRIGGER seguro_obligatorio
BEFORE INSERT ON Reservas
FOR EACH ROW
BEGIN
    DECLARE v_basico BOOLEAN;
    DECLARE v_premium BOOLEAN;

    SELECT seguro_basico, seguro_premium 
    INTO v_basico, v_premium
    FROM Seguros
    WHERE id = NEW.seguroId;

    IF (v_basico IS NOT TRUE AND v_premium IS NOT TRUE) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'RN-005: Es obligatorio contratar seguro básico o premium.';
    END IF;
END //
DELIMITER ;

-- PRUEBAS DE ACEPTACIÓN RN-005:

-- Caso Positivo
INSERT INTO Seguros (id, seguro_basico, seguro_premium, precio) VALUES (951, FALSE, FALSE, 0.00);

-- Caso negativo (Sin ningún seguro -> DEBE FALLAR):
INSERT INTO Reservas (fecha_recogida, fecha_devolucion, estado, combustible_inicial, fecha_limite, numero_reserva, clienteRealizaId, vehiculoId, seguroId, oficinaRecogidaId, oficinaDevolucionId)
VALUES ('2026-12-14', '2026-12-16', 'activa', 50, '2026-12-12', 90051, 1, 1, 951, 1, 1);

-- Eliminar prueba de aceptacion
DELETE FROM Seguros WHERE id = 951;

-- RN-006: Los clientes deben tener una antigüedad mínima de un año de carnet

DELIMITER //
CREATE TRIGGER antiguedad_carnet
BEFORE INSERT ON Reservas
FOR EACH ROW
BEGIN
    DECLARE v_fecha_carnet DATE;

    SELECT fecha_carnet INTO v_fecha_carnet
    FROM Clientes
    WHERE id = NEW.clienteRealizaId;

    IF TIMESTAMPDIFF(YEAR, v_fecha_carnet, NEW.fecha_recogida) < 1 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'RN-006: El cliente debe tener una antigüedad mínima de carnet de un año.';
    END IF;
END //
DELIMITER ;

-- PRUEBAS DE ACEPTACIÓN RN-006:

-- Caso Positivo
INSERT INTO Usuarios (id, nombre, correo, contraseña) VALUES (961, 'Cliente Novel', 'novel@test.com', '1234');
INSERT INTO Clientes (id, DNI, telefono, fecha_carnet, UsuarioId) VALUES (961, '96100001A', 696100001, DATE_SUB(CURDATE(), INTERVAL 6 MONTH), 961);

-- Caso negativo (Carnet con menos de 1 año -> DEBE FALLAR):
INSERT INTO Reservas (fecha_recogida, fecha_devolucion, estado, combustible_inicial, fecha_limite, numero_reserva, clienteRealizaId, vehiculoId, seguroId, oficinaRecogidaId, oficinaDevolucionId)
VALUES (CURDATE(), DATE_ADD(CURDATE(), INTERVAL 2 DAY), 'activa', 50, CURDATE(), 90061, 961, 1, 1, 1, 1);

-- Eliminar prueba de aceptacion
DELETE FROM Clientes WHERE id = 961;
DELETE FROM Usuarios WHERE id = 961;

-- RN-007: La oferta de fidelidad se aplica cada 5 reservas de un mismo cliente

DELIMITER //
CREATE TRIGGER oferta_fidelidad
AFTER INSERT ON Reservas
FOR EACH ROW
BEGIN
    DECLARE v_num_reservas INT;

    SELECT COUNT(*) INTO v_num_reservas
    FROM Reservas
    WHERE clienteRealizaId = NEW.clienteRealizaId;

    IF (v_num_reservas % 5) = 0 THEN
        INSERT INTO ofertas (reservaId, descuento_total, oferta_mes, oferta_fidelidad)
        VALUES (NEW.id, 15.00, 0.00, 15.00);
    END IF;
END //
DELIMITER ;

-- PRUEBAS DE ACEPTACIÓN RN-007:

INSERT INTO Usuarios (id, nombre, correo, contraseña) VALUES (970, 'Cliente Fiel', 'fiel@test.com', '1234');
INSERT INTO Clientes (id, DNI, telefono, fecha_carnet, UsuarioId) VALUES (970, '97000001C', 697000001, '2020-01-01', 970);

-- Insertamos 5 reservas para el cliente (la 5ª dispara la oferta de 15.00€):
INSERT INTO Reservas (id, fecha_recogida, fecha_devolucion, estado, combustible_inicial, fecha_limite, numero_reserva, clienteRealizaId, vehiculoId, seguroId, oficinaRecogidaId, oficinaDevolucionId) VALUES
(971, '2026-01-10', '2026-01-12', 'finalizada', 50, '2026-01-08', 90071, 970, 1, 1, 1, 1),
(972, '2026-02-10', '2026-02-12', 'finalizada', 50, '2026-02-08', 90072, 970, 1, 1, 1, 1),
(973, '2026-03-10', '2026-03-12', 'finalizada', 50, '2026-03-08', 90073, 970, 1, 1, 1, 1),
(974, '2026-04-10', '2026-04-12', 'finalizada', 50, '2026-04-08', 90074, 970, 1, 1, 1, 1),
(975, '2026-05-10', '2026-05-12', 'activa',     50, '2026-05-08', 90075, 970, 1, 1, 1, 1);

SELECT * FROM ofertas WHERE reservaId = 975;

-- Eliminar prueba de aceptacion
DELETE FROM ofertas WHERE reservaId = 975;
DELETE FROM Reservas WHERE clienteRealizaId = 970;
DELETE FROM Clientes WHERE id = 970;
DELETE FROM Usuarios WHERE id = 970;

-- RN-008: Es obligatorio que cada vehículo pase una revisión después de cada cliente

DELIMITER //
CREATE TRIGGER vehiculo_a_mantenimiento
AFTER UPDATE ON Reservas
FOR EACH ROW
BEGIN
    IF NEW.estado = 'finalizada' AND OLD.estado != 'finalizada' THEN
        UPDATE Vehiculos
        SET tipo_estado = 'en_mantenimiento'
        WHERE id = NEW.vehiculoId;
    END IF;
END //
DELIMITER ;

-- PRUEBAS DE ACEPTACIÓN RN-008:
UPDATE Vehiculos SET tipo_estado = 'disponible' WHERE id = 1;
INSERT INTO Reservas (id, fecha_recogida, fecha_devolucion, estado, combustible_inicial, fecha_limite, numero_reserva, clienteRealizaId, vehiculoId, seguroId, oficinaRecogidaId, oficinaDevolucionId)
VALUES (908, '2026-12-01', '2026-12-05', 'activa', 50, '2026-11-29', 90081, 1, 1, 1, 1, 1);

-- Al finalizar la reserva, el vehículo pasa automáticamente a 'en_mantenimiento':
UPDATE Reservas SET estado = 'finalizada', fecha_devolucion_real = '2026-12-05' WHERE id = 908;
SELECT id, tipo_estado FROM Vehiculos WHERE id = 1;

-- Eliminar prueba de aceptacion
DELETE FROM Reservas WHERE id = 908;
UPDATE Vehiculos SET tipo_estado = 'disponible' WHERE id = 1;
