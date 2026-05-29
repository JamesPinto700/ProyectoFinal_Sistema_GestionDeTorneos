-- ============================================================
-- PROYECTO: Sistema de Gestión de Torneos para Videojuegos.
-- Asignatura: Base de Datos
-- AUTOR: James Sebastian Pinto Vasquez
-- FECHA: miércoles, 13 de mayo de 2026
-- Ciclo: 3° "A"
-- ============================================================

-- Tipo ENUM para el estado del torneo
CREATE TYPE estado_torneo AS ENUM ('Pendiente', 'Activo', 'Finalizado');

/*
  TABLA: Torneo
  Almacena los torneos del sistema.
*/
CREATE TABLE torneo (
  id_torneo    VARCHAR (20) PRIMARY KEY,
  nombre       VARCHAR(100) NOT NULL,
  videojuego   VARCHAR(100) NOT NULL,
  formato      VARCHAR(50),
  fecha_inicio DATE NOT NULL,
  fecha_fin    DATE,
  estado estado_torneo NOT NULL DEFAULT 'Pendiente'
);

/*
  TABLA: Equipo
  Almacena los equipos que participan en los torneos.
*/
CREATE TABLE equipo (
  id_equipo      VARCHAR(20) PRIMARY KEY,
  id_torneo      VARCHAR(20) NOT NULL,
  nombre         VARCHAR(100) NOT NULL,
  tag            VARCHAR(10),
  fecha_registro DATE NOT NULL,
  FOREIGN KEY (id_torneo) REFERENCES torneo (id_torneo)
);

/*
  TABLA: Jugador
  Almacena los Jugadores que se registran en un equipo.
*/
CREATE TABLE jugador (
  id_jugador   VARCHAR(20) PRIMARY KEY,
  id_equipo    VARCHAR(20) NOT NULL,
  username     VARCHAR(50),
  nombre_real  VARCHAR(100) NOT NULL,
  rol          VARCHAR(50),
  pais         VARCHAR(50) NOT NULL,
  FOREIGN KEY (id_equipo) REFERENCES equipo (id_equipo)
);