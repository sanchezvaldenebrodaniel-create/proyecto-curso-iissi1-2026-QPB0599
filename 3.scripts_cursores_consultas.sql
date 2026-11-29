#(RF-010):Lista todos los vehícusuarioslos de la tabla Vehiculos cuyo estado  actual sea 'en mantenimiento',
# mostrando su matrícula, marca y modelo .

SELECT matricula,marca,modelo 
FROM vehiculos
WHERE tipo_estado = 'en_mantenimiento';

#(RF-005): Obtén los vehículos disponibles ('disponible') de la tabla Vehiculos
# filtrados por una categoría concreta (ej. 'SUV') junto con su precio diario.

SELECT vehiculos.id AS vehiculo, vehiculos.tipo_vehiculo,vehiculos.precio_dia 
FROM vehiculos 
WHERE tipo_estado = 'disponible' AND tipo_vehiculo = 'SUV';

#(RF-012): Muestra las reservas activas de la tabla Reservas cuya 
#fecha de recogida o de devolución coincida con el día de hoy.

SELECT reservas.numero_reserva, reservas.fecha_recogida,reservas.fecha_devolucion,reservas.estado,reservas.vehiculoId,reservas.clienteRealizaId
FROM reservas
JOIN vehiculos ON reservas.vehiculoId = vehiculos.id
JOIN clientes ON reservas.clienteRealizaId = clientes.id
WHERE tipo_estado = 'activa' AND (fecha_recogida = CURDATE() OR fecha_devolucion = CURDATE());


# (RF-016): Calcula los ingresos totales mensuales (SUM) a partir 
# de los importes registrados en facturas, agrupando por año y mes.

SELECT 
	YEAR(reservas.fecha_devolucion) AS año,
	MONTH(reservas.fecha_devolucion) AS mes,
	COUNT(facturas.importe_total) AS numero_facturas,
	SUM(facturas.importe_total) AS ingresos_mensuales
FROM facturas 
JOIN reservas ON facturas.reservaId = reservas.id;


# (RF-018): Obtén el importe máximo (MAX), mínimo (MIN) y el total 
# facturado (SUM) en facturas agrupado por cada tipo de vehículo.


SELECT
	vehiculos.tipo_vehiculo ,
	COUNT(facturas.importe_total) AS numero_facturas,
	MAX(facturas.importe_total) AS importe_maximo,
	MIN(facturas.importe_total) AS importe_minimo,
	SUM(facturas.importe_total) AS total_facturado
FROM facturas
JOIN reservas ON facturas.reservaId = reservas.id
JOIN vehiculos ON reservas.vehiculoId = vehiculos.id
GROUP BY vehiculos.tipo_vehiculo


#(RF-013):Encuentra los vehículos (matrícula, marca y modelo) que 
#acumulan un mayor número de alquileres en Reservas, ordenados de mayor a menor.

SELECT 
	vehiculos.matricula,
	vehiculos.marca,
	vehiculos.modelo,
	vehiculos.tipo_vehiculo,
	COUNT(reservas.id) AS numero_reservas 
FROM vehiculos
JOIN reservas ON vehiculos.id = reservas.vehiculoId
WHERE reservas.estado <> 'cancelada'
ORDER BY numero_reservas DESC;

#(RF-017): Obtén el listado de los extras más demandados (Extra), 
# mostrando cada servicio adicional y el total de veces contratado.

SELECT 
    extra.tipo AS extra,
    extra.precio_extra,
    COUNT(reservas.id) AS veces_contratado
FROM Extra 
JOIN Reservas ON extra.id = reservas.extraId
WHERE reservas.estado <> 'cancelada'
GROUP BY extra.id, extra.tipo, extra.precio_extra
ORDER BY veces_contratado DESC;
			
			
#(RF-011): Muestra el historial completo de reservas de un cliente 
#específico (por su DNI), incluyendo su nombre, matrícula y fechas del alquiler			

SELECT 
    usuarios.nombre AS nombre_cliente,
    clientes.DNI,
    reservas.numero_reserva,
    vehiculos.matricula,
    vehiculos.marca,
    vehiculos.modelo,
    reservas.fecha_recogida,
    reservas.fecha_devolucion,
    reservas.estado,
    reservas.precio_total
FROM Usuarios
JOIN Clientes  ON usuarios.id = clientes.UsuarioId
JOIN Reservas ON clientes.id = reservas.clienteRealizaId
JOIN Vehiculos ON reservas.vehiculoId = vehiculos.id
WHERE clientes.DNI = '12345678A'
ORDER BY reservas.fecha_recogida DESC;

#(RF-014): Lista los clientes que tienen penalizaciones registradas 
#en facturas, mostrando su nombre, DNI y el importe total acumulado en recargos.
SELECT 
    usuarios.nombre AS nombre_cliente,
    clientes.DNI,
    SUM(facturas.penalizacion_combustible) AS total_penalizacion_combustible,
    SUM(facturas.penalizacion_cancelacion) AS total_penalizacion_cancelacion,
    SUM(facturas.penalizacion_combustible + facturas.penalizacion_cancelacion) AS total_recargos
FROM Usuarios
JOIN Clientes ON usuarios.id = clientes.UsuarioId
JOIN Reservas ON clientes.id = reservas.clienteRealizaId
JOIN facturas ON reservas.id = facturas.reservaId
WHERE facturas.penalizacion_combustible > 0 
   OR facturas.penalizacion_cancelacion > 0
GROUP BY clientes.id, usuarios.nombre, clientes.DNI
ORDER BY total_recargos DESC;


#(RF-015): Encuentra los clientes con mayor fidelidad cruzando 
#Usuarios, Clientes y Reservas, filtrando aquellos con 5 o más reservas finalizadas.
SELECT 
    usuarios.nombre AS nombre_cliente,
    usuarios.correo,
    clientes.DNI,
    COUNT(reservas.id) AS reservas_finalizadas
FROM Usuarios
JOIN Clientes ON usuarios.id = clientes.UsuarioId
JOIN Reservas ON clientes.id = reservas.clienteRealizaId
WHERE reservas.estado = 'finalizada'
GROUP BY clientes.id, usuarios.nombre, usuarios.correo, clientes.DNI
HAVING COUNT(reservas.id) >= 5
ORDER BY reservas_finalizadas DESC;
