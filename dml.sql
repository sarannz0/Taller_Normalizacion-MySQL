
INSERT INTO categorias (categoria, descripcion) VALUES
('Sub-15', 'Jugadores menores de 15 años'),
('Sub-17', 'Jugadores menores de 17 años'),
('Sub-20', 'Jugadores menores de 20 años'),
('Mayores', 'Categoría profesional del club');


INSERT INTO posiciones (posicion, descripcion) VALUES
('Portero', 'Encargado de evitar goles del equipo contrario'),
('Defensa', 'Protege el área y evita el avance rival'),
('Centrocampista', 'Conecta defensa y ataque, controla el balón'),
('Delantero', 'Principal responsable de anotar goles');

INSERT INTO equipos (nombre) VALUES
('Leones FC'),
('Tigres Dorados'),
('Águilas Rojas');


INSERT INTO entrenadores (nombres, apellidos, cedula, telefono, correo, especialidad) VALUES
('Carlos', 'Ramírez', 10123456, '3114567890', 'carlos.ramirez@club.com', 'Preparador físico'),
('María', 'Gómez', 10234567, '3125678901', 'maria.gomez@club.com', 'Estrategia y táctica'),
('Luis', 'Martínez', 10345678, '3136789012', 'luis.martinez@club.com', 'Entrenamiento técnico');


INSERT INTO programa_entrenamiento (id_programa_entrenamiento, nombre, fecha_inic, duracion, id_entrenador_fk) VALUES
(1, 'Pretemporada Sub-15', '2025-01-10', 60, 1),
(2, 'Resistencia Sub-17', '2025-02-05', 45, 2),
(3, 'Técnica Avanzada Mayores', '2025-03-01', 90, 3);


INSERT INTO programa_categoria (id_programa_entrenamiento_fk, id_categoria_fk) VALUES
(1, 1),
(2, 2),
(3, 4);



INSERT INTO ciudades (ciudad) VALUES
('Bogotá'),
('Medellín'),
('Cali');


INSERT INTO sedes (nombre, direccion, id_ciudad_fk) VALUES
('Sede Norte', 'Calle 100 #20-30', 1),
('Sede Sur', 'Carrera 80 #45-12', 2),
('Sede Central', 'Av. Las Américas #12-50', 3);



INSERT INTO complejos_deportivo (nombre, estado, tipo, capacidad, id_sede_fk) VALUES
('Cancha Principal', 'disponible', 'cancha', 500, 1),
('Gimnasio Elite', 'disponible', 'gym', 100, 2),
('Piscina Olímpica', 'mantenimiento', 'piscina', 60, 3);



INSERT INTO jugadores (nombres, apellidos, fecha_nacimiento, peso, estatura, telefono, correo, id_categoria_fk, id_posicion_fk, id_equipo_fk) VALUES
('Juan', 'Pérez', '2010-06-15', 60.5, 1.65, '3101234567', 'juan.perez@club.com', 1, 4, 1),
('Andrés', 'López', '2008-03-22', 68.3, 1.72, '3207654321', 'andres.lopez@club.com', 2, 3, 2),
('Carlos', 'García', '2005-09-10', 75.2, 1.78, '3009876543', 'carlos.garcia@club.com', 3, 2, 3),
('Pedro', 'Suárez', '1998-04-18', 80.0, 1.82, '3112223344', 'pedro.suarez@club.com', 4, 1, 1);



INSERT INTO eventos (nombre, tipo, fecha, descripcion) VALUES
('Torneo Apertura 2025', 'torneo', '2025-03-15 09:00:00', 'Competencia regional entre equipos locales'),
('Partido Amistoso vs Tigres', 'amistoso', '2025-04-10 15:00:00', 'Encuentro amistoso de pretemporada'),
('Copa Interna Sub-15', 'interno', '2025-05-05 10:00:00', 'Torneo interno para categorías menores');



INSERT INTO lugar_evento (id_complejo_deportivo_fk, id_evento_fk) VALUES
(1, 1),
(1, 2),
(2, 3);


INSERT INTO evento_equipo (id_evento_fk, id_equipo_fk, resultados, evento_equipocol) VALUES
(1, 1, 3, 'Clasificado'),
(1, 2, 1, 'Eliminado'),
(2, 3, 2, 'Empate');


INSERT INTO sesiones (fecha_sesion, objetivo, id_programa_entrenamiento_fk, id_jugador_fk) VALUES
('2025-01-12 08:00:00', 'Calentamiento y técnica básica', 1, 1),
('2025-02-08 09:30:00', 'Entrenamiento de resistencia', 2, 2),
('2025-03-05 10:00:00', 'Simulación de partido', 3, 3);

INSERT INTO arbitros (nombres, apellidos, cedula, telefono, correo) VALUES
('Jorge', 'Morales', 90123456, '3155551111', 'jorge.morales@liga.com'),
('Diana', 'Vega', 90234567, '3166662222', 'diana.vega@liga.com');


INSERT INTO evento_arbitro (id_arbitro_fk, id_evento_fk) VALUES
(1, 1),
(2, 2);


INSERT INTO comisarios (nombres, apellidos, cedula, telefono, correo) VALUES
('Ramiro', 'Torres', 80123456, '3177773333', 'ramiro.torres@liga.com'),
('Lucía', 'Pardo', 80234567, '3188884444', 'lucia.pardo@liga.com');



INSERT INTO evento_comisario (id_arbitro_fk, id_evento_fk) VALUES
(1, 1),
(2, 2);
