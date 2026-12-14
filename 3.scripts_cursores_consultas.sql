

# Consulta 1 (RF-010): Lista todos los vehículos de la tabla Vehiculos cuyo 
# estado actual sea 'en_mantenimiento', mostrando matrícula, marca y modelo.
SELECT 
    matricula, 
    marca, 
    modelo
FROM Vehiculos
WHERE tipo_estado = 'en_mantenimiento'
ORDER BY matricula ASC;


# Consulta 2 (RF-005): Obtén los vehículos disponibles ('disponible') de la 
# tabla Vehiculos filtrados por una categoría concreta (ej. 'SUV') junto con su precio diario.
SELECT 
    matricula, 
    marca, 
    modelo, 
    tipo_vehiculo, 
    precio_dia
FROM Vehiculos
WHERE tipo_estado = 'disponible'
  AND tipo_vehiculo = 'SUV'
ORDER BY precio_dia ASC;


# Consulta 3 (RF-012): Muestra las reservas activas de la tabla Reservas cuya 
# fecha de recogida o de devolución coincida con el día de hoy.
SELECT 
    numero_reserva, 
    fecha_recogida, 
    fecha_devolucion, 
    estado, 
    vehiculoId, 
    clienteRealizaId
FROM Reservas
WHERE estado = 'activa'
  AND (fecha_recogida = CURDATE() OR fecha_devolucion = CURDATE())
ORDER BY fecha_recogida ASC;




# Consulta 4 (RF-016): Calcula los ingresos totales mensuales (SUM) a partir 
# de los importes registrados en facturas, agrupando por año y mes.
SELECT 
    YEAR(reservas.fecha_devolucion) AS anio,
    MONTH(reservas.fecha_devolucion) AS mes,
    COUNT(facturas.id) AS total_facturas,
    SUM(facturas.importe_total) AS ingresos_mensuales
FROM facturas 
JOIN Reservas ON facturas.reservaId = reservas.id
GROUP BY YEAR(reservas.fecha_devolucion), MONTH(reservas.fecha_devolucion)
ORDER BY anio DESC, mes DESC;


# Consulta 5 (RF-018): Obtén el importe máximo (MAX), mínimo (MIN) y el total 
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
ORDER BY total_facturado DESC;


# Consulta 6 (RF-013): Encuentra los vehículos (matrícula, marca y modelo) que 
# acumulan un mayor número de alquileres en Reservas, ordenados de mayor a menor.
SELECT 
	vehiculos.matricula,
	vehiculos.marca,
	vehiculos.modelo,
	vehiculos.tipo_vehiculo,
	COUNT(reservas.id) AS numero_reservas 
FROM vehiculos
JOIN reservas ON vehiculos.id = reservas.vehiculoId
WHERE reservas.estado <> 'cancelada'
GROUP BY vehiculos.matricula,vehiculos.marca,vehiculos.modelo,vehiculos.tipo_vehiculo,vehiculos.id
ORDER BY numero_reservas DESC;


# Consulta 7 (RF-017): Obtén el listado de los extras más demandados (Extra), 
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



# Consulta 8 (RF-011): Muestra el historial completo de reservas de un cliente 
# específico (por su DNI), incluyendo su nombre, matrícula y fechas del alquiler.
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


# Consulta 9 (RF-014): Lista los clientes que tienen penalizaciones registradas 
# en facturas, mostrando su nombre, DNI y el importe total acumulado en recargos.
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


# Consulta 10 (RF-015): Encuentra los clientes con mayor fidelidad cruzando 
# Usuarios, Clientes y Reservas, filtrando aquellos con 5 o más reservas finalizadas.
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

///////////////////////////////////////////////////////////////////////////////

# EXTRAS DE LAS 10 OBLIGATORIAS, YA NO SON RF 

# Consulta 11 : Obtén los vehículos de la flota (matrícula, 
# marca, modelo y categoría) que nunca han sido reservados por ningún cliente.
SELECT 
    matricula, 
    marca, 
    modelo, 
    tipo_vehiculo, 
    precio_dia
FROM Vehiculos
WHERE id NOT IN (
    SELECT DISTINCT vehiculoId 
    FROM Reservas
)
ORDER BY tipo_vehiculo ASC, precio_dia ASC;


# Consulta 12 : Lista todos los 
# mecánicos junto con su nombre y el número total de revisiones realizadas, 
# incluyendo aquellos que aún no han efectuado ninguna revisión.
SELECT 
    Mecanicos.id_trabajador,
    Usuarios.nombre AS nombre_mecanico,
    COUNT(Revision.id) AS total_revisiones,
    MAX(Revision.fecha) AS ultima_revision
FROM Mecanicos
JOIN Usuarios ON Mecanicos.UsuarioId = Usuarios.id
LEFT JOIN Revision ON Mecanicos.id = Revision.mecanicoId
GROUP BY Mecanicos.id, Mecanicos.id_trabajador, Usuarios.nombre
ORDER BY total_revisiones DESC;

# Consulta 13: Calcula la duración media en días 
# y el importe medio por reserva para cada categoría de vehículo en alquileres finalizados.
SELECT 
    Vehiculos.tipo_vehiculo,
    COUNT(Reservas.id) AS alquileres_completados,
    ROUND(AVG(Reservas.dias_totales), 2) AS media_dias_alquiler,
    ROUND(AVG(Reservas.precio_total), 2) AS importe_medio_reserva
FROM Vehiculos
JOIN Reservas ON Vehiculos.id = Reservas.vehiculoId
WHERE Reservas.estado = 'finalizada'
GROUP BY Vehiculos.tipo_vehiculo
ORDER BY importe_medio_reserva DESC;


# Consulta 14: Muestra las reservas entregadas fuera
# de plazo (fecha_devolucion_real posterior a fecha_devolucion), 
# indicando los días de retraso, el cliente responsable y la matrícula del coche.
SELECT 
    Reservas.numero_reserva,
    Usuarios.nombre AS nombre_cliente,
    Clientes.DNI,
    Vehiculos.matricula,
    Reservas.fecha_devolucion AS fecha_pactada,
    Reservas.fecha_devolucion_real AS fecha_entrega_real,
    DATEDIFF(Reservas.fecha_devolucion_real, Reservas.fecha_devolucion) AS dias_retraso
FROM Reservas
JOIN Clientes ON Reservas.clienteRealizaId = Clientes.id
JOIN Usuarios ON Clientes.UsuarioId = Usuarios.id
JOIN Vehiculos ON Reservas.vehiculoId = Vehiculos.id
WHERE Reservas.fecha_devolucion_real IS NOT NULL
  AND Reservas.fecha_devolucion_real > Reservas.fecha_devolucion
ORDER BY dias_retraso DESC;


# Consulta 15: Lista los clientes que han acumulado
# más de 20.00 € en descuentos aplicados en sus reservas, desglosando 
# el ahorro por oferta mensual y por fidelidad.
SELECT 
    Usuarios.nombre AS nombre_cliente,
    Clientes.DNI,
    COUNT(ofertas.id) AS reservas_con_descuento,
    SUM(ofertas.oferta_mes) AS total_oferta_mes,
    SUM(ofertas.oferta_fidelidad) AS total_oferta_fidelidad,
    SUM(ofertas.descuento_total) AS ahorro_total_acumulado
FROM Usuarios
JOIN Clientes ON Usuarios.id = Clientes.UsuarioId
JOIN Reservas ON Clientes.id = Reservas.clienteRealizaId
JOIN ofertas ON Reservas.id = ofertas.reservaId
GROUP BY Clientes.id, Usuarios.nombre, Clientes.DNI
HAVING SUM(ofertas.descuento_total) > 20.00
ORDER BY ahorro_total_acumulado DESC;


# Consulta 16: Obtén el volumen total  de reservas no canceladas
# y la facturación generada por cada oficina de recogida.
SELECT 
    oficinas.id AS id_oficina,
    oficinas.ubicacion_recogida,
    oficinas.telefono,
    COUNT(reservas.id) AS reservas_gestionadas,
    SUM(reservas.precio_total) AS volumen_facturado
FROM Oficinas 
JOIN Reservas ON oficinas.id = reservas.oficinaRecogidaId
WHERE reservas.estado <> 'cancelada'
GROUP BY oficinas.id, oficinas.ubicacion_recogida, oficinas.telefono
ORDER BY reservas_gestionadas DESC;



