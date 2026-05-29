-- ============================================================
-- PROYECTO: Sistema de Gestión de Torneos para Videojuegos.
-- Asignatura: Base de Datos
-- AUTOR: James Sebastian Pinto Vasquez
-- FECHA: miércoles, 13 de mayo de 2026
-- Ciclo: 3° "A"
-- ============================================================

/*
  TABLA: Torneo
  Insercion de datos de prueba.
*/
INSERT INTO torneo (id_torneo, nombre, videojuego, formato, fecha_inicio, fecha_fin, estado) VALUES
  ('FF_05', 'Eliminatorias', 'Call Of Duty', 'Eliminación directa', '2026-06-01', '2026-06-03', 'Finalizado'),
  ('FC_02', 'Clasificaciones', 'Pokemon Unite', 'Grupos + Eliminación', '2026-07-23', '2026-07-25', 'Activo'),
  ('FI_01', 'Apertura', 'Clash Royale', 'Grupos + Eliminación', '2027-01-01', NULL, 'Pendiente');

/*
  TABLA: Equipo
  Insercion de datos de prueba.
*/
INSERT INTO equipo (id_equipo, id_torneo, nombre, tag, fecha_registro) VALUES
  ('A01', 'FF_05', '100 Thieves', '100T', '2026-05-25'),
  ('A02', 'FF_05', 'The Killers', 'TS', '2026-05-28'),
  ('B01', 'FC_02', 'Team Liquid', 'TL', '2026-07-20'),
  ('B02', 'FC_02', 'Team Rocket', 'TR', '2026-07-22'),
  ('B03', 'FC_02', 'Team SoloMid', 'TSM', '2026-07-22'),
  ('C01', 'FI_01', 'Free Kingdom', 'FK', '2026-12-31'),
  ('C02', 'FI_01', 'The Unstoppable', 'TU', '2026-12-30');

/*
  TABLA: Jugador
  Insercion de datos de prueba.
*/
INSERT INTO jugador (id_jugador, id_equipo, username, nombre_real, rol, pais) VALUES
  ('001', 'A01', 'El Capi', 'Kleyner Buri', 'In-Game Leader', 'Ecuador'),
  ('002', 'A01', 'Negociador', 'Eduardo Moreno', 'Sniper', 'Ecuador'),
  ('003', 'A01', 'MataMancos', 'Steven Perez', 'Lurker', 'Ecuador'),
  ('004', 'A01', 'Guardian', 'Fernando Ortega', 'Support', 'Ecuador'),
  ('005', 'A01', 'Phanton', 'David Ruiz', 'Flanker', 'Ecuador'),
  ('006', 'A02', 'Sgto.JamesK', 'James Pinto', 'In-Game Leader', 'Ecuador'),
  ('007', 'A02', 'ROMPEQKs', 'Cristian Morocho', 'Entry Fragger', 'Ecuador'),
  ('008', 'A02', 'campero_hp', 'Joel Jacome', 'Sniper', 'Ecuador'),
  ('009', 'A02', 'PapaLuchon', 'Hugo Jimenez', 'Support', 'Ecuador'),
  ('010', 'A02', 'Es.el.Manco', 'Denis Vasquez', 'Flanker', 'Ecuador'),
  ('011', 'B01', 'AFKGamer', 'Luis Rios', 'Agil', 'Ecuador'),
  ('012', 'B01', 'John777', 'Johanel Castillo', 'Defensivo', 'Ecuador'),
  ('013', 'B01', 'RedHeart', 'Anahi Vasquez', 'Ofensivo', 'Ecuador'),
  ('014', 'B01', 'PinkHeart', 'Mireli Vasquez', 'Equilibrado', 'Ecuador'),
  ('015', 'B01', 'Sovietico', 'Matias Encarnacion', 'Auxiliar', 'Ecuador'),
  ('016', 'B02', 'Cmte.JamesK', 'James Pinto', 'Defensivo', 'Ecuador'),
  ('017', 'B02', 'ROMPEQKsPokeTrainer', 'Cristian Morocho', 'Agil', 'Ecuador'),
  ('018', 'B02', 'Rojo2.0', 'Joel Jacome', 'Ofensivo', 'Ecuador'),
  ('019', 'B02', 'Brock', 'Hugo Jimenez', 'Equilibrado', 'Ecuador'),
  ('020', 'B02', 'Legendario', 'Denis Vasquez', 'Ofensivo', 'Ecuador'),
  ('021', 'B03', 'Hunter', 'Kleyner Buri', 'Agil', 'Ecuador'),
  ('022', 'B03', 'Geovani', 'Eduardo Moreno', 'Ofensivo', 'Ecuador'),
  ('023', 'B03', 'Crono', 'Steven Perez', 'Ofensivo', 'Ecuador'),
  ('024', 'B03', 'OakPro', 'Fernando Ortega', 'Auxiliar', 'Ecuador'),
  ('025', 'B03', 'Tank', 'David Ruiz', 'Defensivo', 'Ecuador'),
  ('026', 'C01', 'Lord Magnus', 'James Pinto', 'Atacante', 'Ecuador'),
  ('027', 'C01', 'Lord Odin', 'Cristian Morocho', 'Atacante', 'Ecuador'),
  ('028', 'C02', 'White Knight', 'Steven Perez', 'Atacante', 'Ecuador'),
  ('029', 'C02', 'Black Knight', 'Luis Rios', 'Defensa', 'Ecuador');
  