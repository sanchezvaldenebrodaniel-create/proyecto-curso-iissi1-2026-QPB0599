# Alquiler de coches.

## Miembros del grupo L8-AM-5 (sustituir).

1. Parro Muruve, Pablo.
1. Fuentes Cuesta, José Joaquín.
1. Sánchez Valdenebro, Daniel.
1. Ridruejo Dorado, Nicolas.

## 1. Introducción al problema.

Modelo Tradicional del Alquiler → El alquiler tradicional de coches siempre ha sido visto como un proceso tedioso y poco eficaz. Los clientes se han visto obligados a desplazarse hacia las oficinas para todo, adaptándose a los horarios de las mismas y enfrentándose a unos trámites en mostrador que a nadie le gustan.

Complejidad de la gestión interna → Nuestra empresa se dedica al alquiler de coches de diversas gamas y para diferentes contextos. Sin embargo, ¿verdaderamente sabemos todo lo que conlleva gestionar este tipo de negocios? Más allá de la entrega de llaves, existe una compleja red de procesos: el control de disponibilidad, la asignación de vehículos según categorías, la gestión de seguros y extras, y la supervisión del estado de la flota (mantenimientos y niveles de combustible).

Nuestra visión → Antes de adentrarnos en los detalles de la plataforma, es fundamental establecer nuestra seña de identidad: que el cliente pueda recoger su coche de manera rápida y eficaz, reduciendo los trámites al mínimo indispensable. Buscamos una digitalización real del sector.

Problemas detectados en el sistema → Para lograr este objetivo, hemos detectado los siguientes problemas que nuestro sistema va a solucionar:

Falta de autonomía online: El cliente no dispone de una página web centralizada donde pueda ver la disponibilidad, comparar precios, contratar extras o gestionar su alquiler desde casa.

Horarios muy rígidos: Si un cliente necesita el coche un domingo o su vuelo llega de madrugada, no puede alquilarlo porque la oficina física está cerrada.

Gestión de incidencias: Apuntar a mano en un papel los daños que tiene el coche siempre trae problemas. A veces se le echa la culpa a un cliente que no fue, o la empresa pierde dinero por no haberlo anotado bien.

Cobros y penalizaciones a mano: Si alguien devuelve el coche sin gasolina o cancela tarde, un empleado tiene que calcular la multa, buscar la reserva y cobrarla manualmente. El sistema actual no cruza los datos para aplicar esos recargos de forma automática.

## 2. Glosario de términos

Matrícula → Identificador único y público de cada vehículo dentro de la flota.

Estado → Como se encuentra el coche de cara al alquiler. 

Fecha límite → Día hasta el cual un cliente puede cancelar la reserva de un vehículo de la flota.

Tipo vehículo → Clasificación del coche según tamaño y prestaciones.

Tipo Seguro → Clasificación del seguro según los daños que cubra.

Conductor adicional → Extra que se puede contratar para que otra persona pueda conducir cuando otro realiza la reserva.

Puesto → Labor que ocupa cada trabajador, como por ejemplo, mecánico, administrador.

Fecha Carnet → Fecha en la que el cliente obtuvo el carnet de conducir, para conocer si es conductor novel.

Combustible inicial → Cantidad de combustible que el coche posee cuando lo recoge el cliente en la oficina.

Combustible final → Cantidad de combustible que el coche tiene cuando el cliente lo deja en la oficina.

## 3. Visión general del sistema.

### 3.1. Requisitos generales.

Requisitos generales → 

- Digitalización del servicio para el cliente (registro del cliente, reservas, coches disponibles, fechas, seguros, extras, etc).

- Facilitar la gestión de la empresa para el personal de la empresa (control y seguimiento del inventario, estado, ubicación, etc).

- Procesar las devoluciones.

- Automatizar cobros ( incluyendo posibles cargos adicionales, precio de extras, penalizaciones, etc).


### 3.2. Usuarios del sistema

Cliente: Es el usuario final que utiliza la plataforma para contratar el servicio. Además de sus credenciales, debe aportar su DNI, teléfono y la fecha de expedición de su carnet de conducir, que se tendrá en consideración a la hora de establecer las condiciones del contrato. Sus interacciones principales son la búsqueda de vehículos, la creación de reservas (asociando seguros y extras como GPS o conductor adicional) y la cancelación de las mismas.

Trabajador - Administrador: Es un empleado con rol de gestión y supervisor, identificado por su ID de trabajador, que será único debido a los privilegios que se le otorgan. Se encarga de la administración global de la plataforma, la gestión del catálogo de vehículos (altas, bajas, modificaciones de precios), el control de las reservas de los clientes y la configuración de las oficinas, así como cualquier problema en alguno de los aspectos del sistema.

Trabajador - Mecánico: Es un empleado con un rol técnico centrado en la logística de la flota. Su función en el sistema está restringida y tan solo se limita a los temas técnicos de los vehículos. Principalmente, consulta qué coches requieren asistencia y actualiza su estado en la plataforma (por ejemplo, pasándolos del estado "en mantenimiento." a "disponible" para que el sistema permita que vuelvan a ser reservados por los clientes).

## 4. Catálogo de requisitos.

### 4.1. Requisitos funcionales.

## RF - 001 · Realizar una reserva

**Como:** Cliente.

**Quiero:** seleccionar un vehículo disponible en unas fechas y oficinas determinadas para confirmar su reserva.

**Para:** asegurar un medio de transporte adaptado a mi viaje.

## RF - 002 · Cancelar una reserva

**Como:** Cliente.

**Quiero:** cancelar una reserva a través de la aplicación.

**Para:** anular el servicio si mis planes cambian sin tener que contactar por teléfono con la empresa.

## RF - 003 · Cambiar el estado de un vehículo

**Como:** Trabajador (Mecánico o Administrador).

**Quiero:** actualizar el estado de un vehículo (por ejemplo, pasarlo de mantenimiento a "disponible").

**Para:** que el sistema refleje la disponibilidad real del stock y los clientes puedan volver a reservarlo.

## RF - 004 · Inicio de sesion

**Como:** Usuario.

**Quiero:** tener acceso a la aplicación y tener mis datos guardados.

**Para:** poder acceder al sistema con el rol de Cliente y gestionar mis propias y/o futuras reservas.

## RF - 005 · Búsqueda filtrada

**Como:** Cliente.

**Quiero:** buscar vehículos filtrando por la categoría tipo Vehículo (económico, SUV, furgoneta, automático).

**Para:** encontrar rápidamente el coche que mejor se ajuste a mis necesidades y preferencias de conducción.

## RF - 006 · Añadir extras

**Como:** Cliente.

**Quiero:** añadir servicios adicionales (GPS, sillas de bebé o conductor adicional) durante el proceso de reserva.

**Para:** adaptar el equipamiento del vehículo a las características específicas de mi viaje.

## RF - 007 · Contratar seguro de la reserva

**Como:** Cliente.

**Quiero:** seleccionar un tipoSeguro (Básico o Premium) al formalizar mi alquiler.

**Para:** elegir el tipo de seguro que mejor se adapte a mis condiciones.

## RF - 008 · Registrar devolución y nivel de combustible

**Como:** Trabajador (Administrador).

**Quiero:** registrar el nivel de combustible final (combustible final) en el sistema cuando el cliente devuelve el vehículo en la oficina.

**Para:** que el sistema compare este dato con el combustible inicial y calcule si debe aplicar automáticamente el cargo por repostaje.

## RF - 009 · Aplicar penalización por cancelación tardía

**Como:** Administrador.

**Quiero:** que el sistema detecte si una cancelación se realiza después de la fecha límite y aplique automáticamente una penalización del 20% sobre el precio de la reserva.

**Para:** proteger los ingresos de la empresa frente a cancelaciones de última hora que dejan vehículos sin uso.

## RF - 010 · Consultar vehículos pendientes de revisión

**Como:** Trabajador (Mecánico).

**Quiero:** visualizar un listado de todos los vehículos cuyo estado actual sea en mantenimiento.

**Para:** poder organizar mi jornada de trabajo, localizar los coches que necesitan reparaciones y prepararlos para que vuelvan a estar disponibles.

## RF - 011 · Consultar historial de reservas de un cliente

**Como:** Cliente.

**Quiero:** visualizar un listado con todas mis reservas pasadas, activas y canceladas.

**Para:** llevar un control personal de los alquileres que he realizado y consultar sus fechas.

## RF - 012 · Consultar reservas activas del día

**Como:** Trabajador (Administrador).

**Quiero:** ver una lista de todas las reservas cuya fecha de recogida o devolución coincida con el día de hoy.

**Para:** saber cuántos coches tengo que entregar y recibir en mi oficina durante la jornada.

## RF - 013 · Consultar los vehículos más alquilados

**Como:** Trabajador (Administrador).

**Quiero:** saber cuales son los vehículos o qué categorías de coches que acumulan un mayor número de reservas.

**Para:** analizar cuáles son los modelos más populares entre los clientes

## RF - 014 · Consultar listado de penalizaciones de un cliente

**Como:** Trabajador (Administrador).

**Quiero:** consultar si un cliente específico tiene penalizaciones registradas (por cancelación tardía o falta de combustible) en el sistema.

**Para:** saber si el cliente tiene pagos pendientes o un historial conflictivo antes de alquilarle otro coche

## RF - 015 · Consultar los clientes con mayor fidelidad

**Como:** Trabajador (Administrador).

**Quiero:** Obtener una lista con los clientes que más reservas finalizadas han realizado.

**Para:** identificar los clientes más fieles y brindarle descuentos.

## RF - 016 · Ingresos totales mensuales

**Como:** trabajador.

**Quiero:** consultar el ingreso total del mes.

**Para:** analizar la evolución económica de la empresa.

## RF - 017 · Extras más demandados

**Como:** trabajador.

**Quiero:** saber cuales son los extras que más contratan los clientes

**Para:** Gestionar el stock de esos artículos.


#### 4.1.1. Requisitos de información.

- RI - 001 Información sobre los clientes.

Como: propietario de la empresa de alquiler de coches.

Quiero: conocer la información correspondiente a los clientes (dni,teléfono,nombre,correo,contraseña,fecha carnet).

Para: tener un control de los clientes que utilizan la aplicación.

- RI - 002 Información sobre los trabajadores.

Como: propietario de la empresa de alquiler de coches.

Quiero: disponer la información correspondiente a los trabajadores (nombre,correo,contraseña,id_trabajador).

Para: controlar la organización y responsabilidades de la empresa.

- RI - 003 Información de la flota de vehículos.

Como: propietario de la empresa de alquiler de coches.

Quiero: tener un control sobre todo el stock de coches, junto a su información (matrícula, tipo de vehículo, precio, estado, modelo)

Para: conocer el inventario exacto y la disponibilidad en tiempo real.

- RI 004 Información sobre las reservas.

Como: propietario de la empresa de alquiler de coches.

Quiero: saber los detalles de las reservas realizadas por los clientes (fecha de recogida, fecha de devolución, combustible inicial, combustible final).

Para: tener un registro de cada alquiler y gestionar las entregas.

- RI - 005 Información sobre los cobros.

Como: propietario de la empresa de alquiler de coches.

Quiero: controlar que los pagos se hayan realizado antes de la recogida del vehículo.

Para: realizar un seguimiento sobre los cobros.

- RI - 006 Información sobre las penalizaciones.

Como: propietario de la empresa de alquiler de coches.

Quiero: disponer de la información sobre las penalizaciones (motivo, coste).

Para: asegurar el cobro de esas penalizaciones.

- RI - 007 Información sobre ofertas y promociones.

Como:  propietario de la empresa de alquiler de coches.

Quiero: disponer de la información correspondiente a las promociones: código promocional, descripción, porcentaje de descuento, fecha de inicio y fecha de caducidad.

Para: disponer del catálogo de ofertas y fidelizar clientes.

#### 4.1.2. Reglas de negocio

- RN - 001 Restricción de disponibilidad.

Un vehículo no puede ser reservado, si su estado actual es en mantenimiento o si ya está alquilado por otro cliente.

- RN - 002 Restricción de fecha.

Un vehículo no puede ser devuelto más tarde de la fecha de devolución pactada en la reserva.

- RN - 003 Penalización de combustible.

Si un cliente entrega el coche con menos combustible que la cantidad de combustible inicial, se aplicará automáticamente un cargo adicional

- RN - 004 Penalización de cancelación.

Si el sistema detecta que la cancelación de la reserva ha sido realizada posteriormente a la fecha límite, se aplicará un cargo adicional automáticamente de 50.00€.

- RN - 005 Obligatoriedad de contratación de seguro.

Ninguna reserva podrá ser finalizada sin haber seleccionado uno de los dos tipos de seguros. 

- RN - 006 Restricción de antigüedad de carnet.

Los clientes deben tener una antigüedad mínima de carnet de un año  para poder conducir el vehículo.

- RN - 007 Oferta de fidelidad

La oferta de fidelidad se aplica cada 5 reservas de un mismo cliente.

- RN - 008 Mantenimiento de los vehiculos

Es obligatorio que cada vehículo pase una revisión después de cada cliente.

#### 4.1.3. Pruebas de aceptación.

- RN-001 Restricción de disponibilidad - Pruebas de aceptación

El vehículo se asigna a la reserva con éxito si su estado actual es Disponible.

El vehículo no se puede reservar (ni aparece en los resultados de búsqueda) si su estado actual es En mantenimiento o Alquilado.

- RN-002 Restricción de fecha - Pruebas de aceptación

Si al registrar la devolución la fecha real de entrega es menor o igual a la fecha límite pactada en la reserva, el sistema cierra el alquiler con éxito sin incidencias ni cargos extra.

Si la fecha real de devolución supera la fecha límite pactada en la reserva, el sistema detecta el incumplimiento de la fecha acordada y aplica automáticamente la penalización correspondiente (recargo del 20% del precio diario del vehículo por cada fracción de retraso) para poder cerrar la reserva.

- RN-003 Penalización de combustible - Pruebas de aceptación

Si al registrar la devolución el nivel de combustible final es igual o mayor que enivel de combustible inicial registrado en la entrega, la reserva se cierra sin aplicar ningún cargo adicional por combustible.

Si el nivel de combustible final es estrictamente menor que el nivel de combustible inicial, el sistema calcula y añade automáticamente un cargo adicional por repostaje al importe final del alquiler.

- RN-004 Penalización de cancelación - Pruebas de aceptación

Si se solicita la cancelación de la reserva en una fecha igual o anterior a la fecha límite establecida, el sistema cancela la reserva sin aplicar ningún cargo adicional.

Si el sistema detecta que la cancelación se realiza posteriormente a la fecha límite pactada, aplica automáticamente el cargo adicional por cancelación fuera de plazo.

- RN-005 Obligatoriedad de contratación de seguro - Pruebas de aceptación

La reserva se finaliza y confirma correctamente cuando se ha seleccionado obligatoriamente una de las dos modalidades de seguro disponibles.

El sistema impide finalizar la reserva y muestra un aviso de validación si no se ha seleccionado ninguno de los dos tipos de seguro.

- RN-006 Restricción de antigüedad de carnet - Pruebas de aceptación

La reserva se confirma con éxito si la fecha de expedición del carnet de conducir del cliente tiene una antigüedad igual o superior a 1 año respecto a la fecha de recogida del vehículo.

La reserva no se crea y el sistema rechaza la operación si el carnet del cliente tiene menos de 1 año de antigüedad respecto a la fecha de recogida.

- RN-007 Oferta de fidelidad - Pruebas de aceptación

Para un mismo cliente, las reservas 1, 2, 3 y 4 se facturan con la tarifa estándar sin aplicar ningún descuento de fidelidad.

Al realizar la 5.ª reserva de ese mismo cliente (y en cada múltiplo de 5: 10.ª, 15.ª, etc.), el sistema detecta el acumulado y aplica automáticamente la oferta de fidelidad sobre el importe de la reserva.

- RN-008 Mantenimiento de los vehículos - Pruebas de aceptación

Al registrar la devolución de un vehículo tras finalizar el servicio con un cliente, el sistema cambia automáticamente su estado a En mantenimiento / En revisión, bloqueando su asignación a nuevos clientes.

### 4.2. Mapa de historias de usuario (opcional).
### Mapas de historias de usuario.

| R.G.01. Gestión de Usuarios | R.G.02. Gestión de Flota | R.G.03. Gestión de Reservas | R.G.04. Gestión de Extras y Facturación |
|---|---|---|---|
| **RF-004**<br><br>Inicio de sesión | **RF-005**<br><br>Búsqueda filtrada | **RF-001**<br><br>Realizar una reserva | **RF-006**<br><br>Añadir extras |
| | **RF-003**<br><br>Cambiar el estado de un vehículo | **RF-002**<br><br>Cancelar una reserva | **RF-007**<br><br>Contratar seguro de la reserva |
| | **RF-010**<br><br>Consultar vehículos pendientes de revisión | **RF-008**<br><br>Registrar devolución y nivel de combustible | **RF-009**<br><br>Aplicar penalización por cancelación tardía |
| **RI-001**<br><br>Info. Clientes | **RI-003**<br><br>Info. Flota de vehículos | **RI-004**<br><br>Info. Reservas | **RI-005**<br><br>Info. Cobros |
| **RI-002**<br><br>Info. Trabajadores | | | **RI-006**<br><br>Info. Penalizaciones |
| | | | **RI-007**<br><br>Ofertas y promociones |

### 4.3. Requisitos no funcionales (opcional).

- RNF - 001 Cifrado de credenciales.

Como: propietario de la empresa de alquiler de coches.

Quiero: que las credenciales de acceso (correo y contraseña) y los datos personales se almacenen de forma cifrada en el sistema.

Para: garantizar la seguridad de la cuentas y la privacidad.

- RNF - 002 Control de acceso por perfil.

Como: propietario de la empresa de alquiler de coches.

Quiero: que el sistema restrinja las opciones disponibles según el tipo de trabajador.

Para: evitar que un perfil técnico pueda modificar la facturación, los precios o las cuentas de usuario

- RNF - 003 Rendimiento de búsqueda.

Como: cliente

Quiero: que la búsqueda filtrada de vehículos devuelva los resultados en un tiempo inferior a 2 segundos.

Para: agilizar la navegación y poder realizar la reserva sin esperar prolongadas.

- RNF- 004 Adaptabilidad e interfaz.

Como: cliente 

Quiero: poder acceder y gestionar mis reservas desde cualquier dispositivo.

Para: consultar la información de mi alquiler cómodamente y en cualquier momento.

- RNF - 005 Disponibilidad continua del servicio.

Como: cliente.

Quiero: que la plataforma web esté accesible el 99.9% del tiempo.

Para: consultar la disponibilidad o formalizar alquileres de forma autónoma sin depender de los horarios comerciales de las oficinas físicas.


-- fin entregable 1 --

## 5. Modelo conceptual

![Modelado Conceptual](images/Modelado.jpg)

### 5.1. Diagramas de clases UML

![Modelado UML](images/Diagrama_final.jpg)

### 5.2. Escenarios de prueba

Un cliente cuyo nombre es Juan Pérez, su correo es juanperez@gmail.com (instancia de la subclase Cliente) efectúa la reserva de un vehículo de categoría SUV (Toyota RAV4, cuya matrícula es 9223 LMN y su estado era perfecto) la reserva la realizó para recoger el coche y devolverlo en la oficina central de Sevilla para el periodo comprendido entre el 10/11/2026 y el 15/11/2026.

En la contratación, el cliente elige la modalidad de Seguro Básico (cumpliendo la restricción que exige al menos un seguro activo) y añade la opción extra de GPS. Contando con esta reserva es la quinta que realiza, entonces el sistema aplica automáticamente el descuento de oferta por fidelidad.
Con estos datos se emite la Factura correspondiente. Una vez devuelto el vehículo al finalizar el contrato, el mecánico registra la Revisión lo que es obligatorio para verificar el estado del automóvil y el nivel de combustible final y compararlo con el inicial, que había antes que el cliente cogiese el coche, antes de poder habilitarlo para un nuevo cliente.

Cuando se realizó la revisión el vehículo llegó en peor estado del original, es por ello que tras la revisión mecánica, se le asignó la factura correspondiente a su tipo de seguro. Por otro lado, el nivel de gasolina era notablemente inferior al de la entrega del vehículo. Por ello se aplicó  también una factura correspondiente a eso

## 6. Matrices de trazabilidad

- Matriz de trazabilidad entre los elementos del modelo conceptual y los requisitos.

| Requisito / Regla | Ent. Cliente | Ent. Vehículo | Ent. Reserva | Ent. Oficina | Ent. Factura | Ent. Seguro | Ent. Extras | Ent. Mecánico | Ent. Revisión | Ent. Oferta | Asoc: realiza / cancela | Asoc: tiene (Reserva-Vehículo) | Asoc: tiene (Reserva-Oficina) | Asoc: tiene (Reserva-Seguro) | Asoc: tiene (Reserva-Extras) | Asoc: tiene (Reserva-Factura) | Asoc: tiene (Reserva-Oferta) | Asoc: tiene asig. (Vehículo-Revisión) | Asoc: tiene asig. (Mecánico-Revisión) | Restricciones (RN) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **RI - 001** | X | | | | | | | | | | | | | | | | | | | |
| **RI - 002** | X | | | | | | | X | X | | | | | | | | | | | |
| **RI - 003** | | X | | | | | | | | | | | | | | | | | | |
| **RI - 004** | | | X | | | | | | | | | | | | | | | | | |
| **RI - 005** | | | | | X | | | | | | | | | | | | | | | |
| **RI - 006** | | | | | X | | | | | | | | | | | | | | | |
| **RI - 007** | | | | | | | | | | X | | | | | | | | | | |
| **RF - 001** | X | X | X | X | | | | | | | X | X | X | | | | | | | |
| **RF - 002** | X | | X | | | | | | | | X | | | | | | | | | |
| **RF - 003** | X | X | | | | | | X | X | | | | | | | | | | X |
| **RF - 004** | X | | | | | | | | | | | | | | | | | | | |
| **RF - 005** | | X | | X | | | | | | | | | | | | | | | | |
| **RF - 006** | | | X | | | | X | | | | | | | | X | | | | | |
| **RF - 007** | | | X | | | X | | | | | | | | X | | | | | | X |
| **RF - 008** | | X | X | | X | | | | | | | X | | | | X | | | | X |
| **RF - 009** | | | X | | X | | | | | | X | | | | | X | | | | X |
| **RF - 010** | | X | | | | | | X | X | | | | | | | | | X | X | |
| **RN - 001** | | X | X | | | | | | | | | X | | | | | | | | X |
| **RN - 002** | | | X | | | | | | | | | | | | | | | | | X |
| **RN - 003** | | | X | | X | | | | | | | | | | | X | | | | X |
| **RN - 004** | | | X | | X | | | | | | X | | | | | X | | | | X |
| **RN - 005** | | | X | | | X | | | | | | | | X | | | | | | X |
| **RN - 006** | X | | X | | | | | | | | X | | | | | | | | | X |
| **RN - 007** | X | | X | | | | | | | X | X | | | | | | X | | | X |
| **RN - 008** | | X | X | | | | | X | X | | | X | | | | | | X | X | X |

-- fin entregable 2 --

## 7. Modelo relacional en 3FN

- Usuarios (!id, #correo, nombre, contraseña)

PK (id)
AK (correo)

- Clientes (!id, @usuarioId, #dni, #teléfono, fecha_carnet) 

PK (id)
AK (dni)
AK (teléfono)
FK ( usuarioId | Usuarios )

- Administradores (!id, @usuarioId, #id_trabajador)

PK (id)
AK (id_trabajador)
FK ( usuarioId | Usuarios )

- Mecánicos (!id, @usuarioId, #id_trabajador)

PK (id)
AK (id_trabajador)
FK ( usuarioId | Usuarios )

- Oficinas (!id, #telefono, ubicacion_recogida, ubicacion_devolucion, horario)

PK (id)
AK (teléfono)

- Seguros (!id, servicio_Basico, servicio_Premium, precio)

PK (id)

- Vehiculos (!id, #matricula, tipo, precio, marca, modelo, estado)

PK (id)
AK (matrícula)

- Reservas (!id, #numero_reserva, fecha_recogida, fecha_devolucion, fecha_limite, combustible_inicial, combustible_final, @clienteId, @clienteCancelaId, @vehiculoId, @seguroId, @oficinaId, @extraId)

PK (id)
AK ( número_reserva)
FK ( clienteRealizaId | Clientes )
FK ( clienteCancelaId | Clientes)
FK ( vehiculoId | Vehiculos)
FK ( seguroId | Seguros)
FK ( oficinaRecogidaId | Oficinas)
FK (oficinaDevolucionId | Oficinas)
FK ( extraId | Extras)

- Ofertas (!id, @reservaId, descuento_total, oferta_mes, oferta_fidelidad)

PK (id)
FK ( reservaId | Reservas)

- Facturas (!id, @reservaId, importe_total, penalizacion_cancelacion, penalizacion_combustible)

PK (id)
FK (reservaId | Reserva)

- Extras (!id, #tipo) 

PK (id)
 
- Revisiones (!id, fecha, observaciones, nivel_combustible, @vehiculoId, @mecanicoId)

PK (id)
FK ( vehiculoId | Vehiculos)
FK (mecanicoId | Mecanicos)


### 7.1.  Justificación de la estrategia de transformación de jerarquías

Jerarquía a transformar Generalización con Usuario como superclase y Cliente, Administrador y Mecánico como subclases, definida como completa y disjunta.

Estrategia elegida: Separación (una tabla para la superclase y una por cada subclase) Usuarios almacena los atributos comunes (nombre, correo, contraseña), mientras que cada subclase tiene su propia tabla con sus atributos específicos y una clave foránea única (#@usuarioId) hacia Usuarios para garantizar la relación 1:1.

Motivos de la elección

- Sin valores nulos innecesarios: Clientes (dni, teléfono, fecha carnet) y los empleados (id trabajador) tienen atributos distintos. Una tabla única obligaría a permitir NULL en campos obligatorios según el rol.

- Integridad referencial estricta: Solo Clientes se relaciona con Reservas y solo Mecánicos con Revisiones. Separar las tablas permite que el SGBD impida a nivel de clave foránea que un administrador reserve un coche.

- Unicidad y autenticación centralizada: El correo se valida como único globalmente en Usuarios, simplificando el inicio de sesión en una sola tabla y evitando duplicados entre roles.

- Superioridad frente a alternativas: Evita tanto los nulos de la tabla única como la duplicidad de datos y consultas múltiples de crear solo tablas para las subclases.

- Escalabilidad: Añadir nuevos roles en el futuro solo requiere crear una tabla adicional referenciando a Usuarios.

Limitaciones y control.

- Completa y disjunta: El modelo relacional no impide por sí solo crear un Usuario sin subclase o asignarlo a dos subclases a la vez; esto se garantiza mediante transacciones en la aplicación o triggers.

- Coste de consulta: Requiere un JOIN entre Usuarios y la subclase para obtener todos los datos del perfil, un coste mínimo frente a la integridad obtenida.

### 8. Matriz de trazabilidad MC/SQL (opcional):



Se consideran todo tipo de constraints declarativas (aquellas definidas durante el CREATE TABLE).
-- fin entregable 3 --

## Referencias


