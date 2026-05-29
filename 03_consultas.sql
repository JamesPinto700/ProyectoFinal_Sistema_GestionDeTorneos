-- ============================================================
-- PROYECTO: Sistema de Gestión de Torneos para Videojuegos.
-- Asignatura: Base de Datos
-- AUTOR: James Sebastian Pinto Vasquez
-- FECHA: miércoles, 13 de mayo de 2026
-- Ciclo: 3° "A"
-- ============================================================

-- Consulta 1 — Proyección
CREATE VIEW v_proyeccion_jugador AS
SELECT id_equipo, username, nombre_real
FROM jugador;

SELECT * FROM v_proyeccion_jugador;

-- Consulta 2 — Selección
CREATE VIEW v_seleccion_jugador AS
SELECT *
FROM jugador
WHERE nombre_real = 'James Pinto'
   OR nombre_real = 'Cristian Morocho';

SELECT * FROM v_seleccion_jugador;

-- Consulta 3 — Selección + Proyección
CREATE VIEW v_seleccion_proyeccion_jugador AS
SELECT id_equipo, username, rol
FROM jugador
WHERE nombre_real = 'Hugo Jimenez'
   OR nombre_real = 'Joel Jacome';

SELECT * FROM v_seleccion_proyeccion_jugador;

-- Consulta 4 — Join Natural
CREATE VIEW v_join_natural_equipo_torneo AS
SELECT e.id_equipo,
       e.nombre AS equipo,
       e.tag,
       e.fecha_registro,
       t.id_torneo,
       t.nombre AS torneo,
       t.videojuego,
       t.formato,
       t.fecha_inicio,
       t.fecha_fin,
       t.estado
FROM equipo e
JOIN torneo t ON e.id_torneo = t.id_torneo;

SELECT * FROM v_join_natural_equipo_torneo;

-- Consulta 5 — Agrupamiento y funciones de agregación
CREATE VIEW v_agrupamiento_jugadores AS
SELECT e.nombre AS equipo, t.nombre AS torneo,
       COUNT(j.id_jugador) AS total_jugadores
FROM jugador j
JOIN equipo e ON j.id_equipo = e.id_equipo
JOIN torneo t ON e.id_torneo = t.id_torneo
GROUP BY e.nombre, t.nombre
HAVING COUNT(j.id_jugador) > 3;

SELECT * FROM v_agrupamiento_jugadores;
