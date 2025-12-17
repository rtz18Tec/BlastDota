-- ==========================================================
--    SCRIPT FINAL BD_DOTA - BLAST SLAM MANAGEMENT
--    (Estructura optimizada: Columnas integradas)
-- ==========================================================

DROP DATABASE IF EXISTS bd_dota;
CREATE DATABASE bd_dota CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE bd_dota;

-- =========================================
--    1. TABLAS Y DATOS INICIALES
-- =========================================

-- TABLA: EQUIPO
CREATE TABLE equipo (
  ID INT NOT NULL AUTO_INCREMENT,
  Nombre VARCHAR(150) NOT NULL,
  Servidor VARCHAR(100) NOT NULL,
  Logo LONGBLOB DEFAULT NULL,
  PRIMARY KEY (ID),
  UNIQUE KEY Nombre (Nombre)
) ENGINE=InnoDB;

INSERT INTO equipo (ID, Nombre, Servidor) VALUES
(1, 'Team Spirit', 'EEU (Europa del Este)'),
(2, 'OG', 'WEU (Europa Occidental)'),
(3, 'PSG.LGD', 'CN (China)'),
(4, 'Team Liquid', 'WEU (Europa Occidental)'),
(5, 'Beastcoast', 'SA (Sudamérica)');

-- TABLA: JUGADOR (Completa desde el inicio)
CREATE TABLE jugador (
  ID INT NOT NULL AUTO_INCREMENT,
  NickName VARCHAR(100) NOT NULL,
  Nombre VARCHAR(150) NOT NULL,
  EquipoID INT NOT NULL,
  Pais VARCHAR(100) DEFAULT NULL,
  Posicion VARCHAR(50) DEFAULT NULL,
  -- AQUÍ ESTÁN LAS COLUMNAS INTEGRADAS DIRECTAMENTE:
  FechaNacimiento DATE DEFAULT NULL,
  Genero VARCHAR(20) DEFAULT NULL,
  
  PRIMARY KEY (ID),
  UNIQUE KEY NickName (NickName),
  KEY EquipoID (EquipoID),
  CONSTRAINT jugador_ibfk_1 FOREIGN KEY (EquipoID) 
      REFERENCES equipo (ID)
      ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Inserts Base (Especificamos columnas para que no falle por los campos nuevos vacíos)
INSERT INTO jugador (ID, NickName, Nombre, EquipoID, Pais, Posicion, FechaNacimiento, Genero) VALUES
(1,'Yatoro','Illya Mulyarchuk',1,'Ucrania','Carry','2000-09-06', 'Masulino'),
(2,'Collapse','Magomed Khalilov',1,'Rusia','Offlane','2000-09-06', 'Masulino'),
(3,'Ammar','Ammar Al-Assaf',2,'Jordania','Offlane','2000-09-06', 'Masulino'),
(4,'Nisha','Michał Jankowski',4,'Polonia','Mid Laner','2000-09-06', 'Masulino'),
(5,'Parker','David Nicho Flores',5,'Perú','Carry','2000-09-06', 'Masulino');

-- TABLA: ROL
CREATE TABLE rol (
  ID INT NOT NULL AUTO_INCREMENT,
  Nombre VARCHAR(100) NOT NULL,
  PRIMARY KEY (ID),
  UNIQUE KEY Nombre (Nombre)
) ENGINE=InnoDB;

INSERT INTO rol VALUES
(1,'Administrador'),
(2,'Moderador');

-- TABLA: USUARIO
CREATE TABLE usuario (
  ID INT NOT NULL AUTO_INCREMENT,
  Nombre VARCHAR(150) NOT NULL,
  ClaveHash VARCHAR(64) NOT NULL,
  Correo VARCHAR(150) NOT NULL,
  FechaCreacion DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (ID),
  UNIQUE KEY Correo (Correo)
) ENGINE=InnoDB;

INSERT INTO usuario (ID, Nombre, ClaveHash, Correo) VALUES
(1, 'Admin Supremo', '123', 'admin@dota.com'),
(2, 'Juan Caster',   '123', 'juan@dota.com');

-- TABLA: USUARIOROL
CREATE TABLE usuariorol (
  UsuarioID INT NOT NULL,
  RolID INT NOT NULL,
  PRIMARY KEY (UsuarioID, RolID),
  KEY RolID (RolID),
  CONSTRAINT usuariorol_ibfk_1 FOREIGN KEY (UsuarioID) 
      REFERENCES usuario (ID)
      ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT usuariorol_ibfk_2 FOREIGN KEY (RolID) 
      REFERENCES rol (ID)
      ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

INSERT INTO usuariorol VALUES
(1, 1), -- Admin
(2, 2); -- Juan Moderador

-- =========================================
--    2. PROCEDIMIENTOS ALMACENADOS
-- =========================================

DELIMITER $$

-- --- EQUIPOS ---

-- Buscar equipo por nombre
CREATE PROCEDURE buscarNombre(IN p_nombre VARCHAR(150))
BEGIN
    SELECT 
        ID, Nombre, Servidor, Logo
    FROM equipo
    WHERE Nombre LIKE CONCAT('%', p_nombre, '%');
END $$

-- Listar todos los equipos
CREATE PROCEDURE obtenerTodoEquipos()
BEGIN
    SELECT ID, Nombre, Servidor, Logo
    FROM equipo;
END $$

-- --- JUGADORES ---

-- Registrar Jugador
CREATE PROCEDURE registrarJugador(
    IN p_nick VARCHAR(100),
    IN p_nombre VARCHAR(150),
    IN p_equipoID INT,
    IN p_pais VARCHAR(100),
    IN p_posicion VARCHAR(50),
    IN p_fecha DATE,
    IN p_genero VARCHAR(20)
)
BEGIN
    INSERT INTO jugador (NickName, Nombre, EquipoID, Pais, Posicion, FechaNacimiento, Genero)
    VALUES (p_nick, p_nombre, p_equipoID, p_pais, p_posicion, p_fecha, p_genero);
END $$

-- Actualizar Jugador
CREATE PROCEDURE actualizarJugador(
    IN p_id INT,
    IN p_nick VARCHAR(100),
    IN p_nombre VARCHAR(150),
    IN p_equipoID INT,
    IN p_pais VARCHAR(100),
    IN p_posicion VARCHAR(50),
    IN p_fecha DATE,
    IN p_genero VARCHAR(20)
)
BEGIN
    UPDATE jugador 
    SET NickName = p_nick, 
        Nombre = p_nombre, 
        EquipoID = p_equipoID, 
        Pais = p_pais, 
        Posicion = p_posicion,
        FechaNacimiento = p_fecha,
        Genero = p_genero
    WHERE ID = p_id;
END $$

-- Buscar jugador por ID
CREATE PROCEDURE BuscarId(IN p_id INT)
BEGIN
    SELECT 
        j.ID, j.NickName, j.Nombre, j.EquipoID, e.Nombre AS EquipoNombre, 
        j.Pais, j.Posicion, j.FechaNacimiento, j.Genero
    FROM jugador j
    INNER JOIN equipo e ON j.EquipoID = e.ID
    WHERE j.ID = p_id;
END $$

-- Buscar jugador por NickName
CREATE PROCEDURE buscarNickName(IN p_nick VARCHAR(100))
BEGIN
    SELECT 
        j.ID, j.NickName, j.Nombre, j.EquipoID, e.Nombre AS EquipoNombre, 
        j.Pais, j.Posicion, j.FechaNacimiento, j.Genero
    FROM jugador j
    INNER JOIN equipo e ON j.EquipoID = e.ID
    WHERE j.NickName LIKE CONCAT('%', p_nick, '%');
END $$

-- Listar todos los jugadores
-- (Se mantiene versión original para compatibilidad básica, como solicitaste)
CREATE PROCEDURE obtenerTodoJugadores()
BEGIN
    SELECT 
        j.ID, j.NickName, j.Nombre, j.EquipoID, e.Nombre AS EquipoNombre, j.Pais, j.Posicion
    FROM jugador j
    INNER JOIN equipo e ON j.EquipoID = e.ID;
END $$

-- --- LOGIN ---

-- Validar Usuario
CREATE PROCEDURE SP_VALIDAR(
    IN p_correo VARCHAR(150),
    IN p_clave VARCHAR(64)
)
BEGIN
    SELECT 
        u.ID, u.Nombre, u.Correo, r.ID AS RolID, r.Nombre AS RolNombre
    FROM usuario u
    INNER JOIN usuariorol ur ON u.ID = ur.UsuarioID
    INNER JOIN rol r ON ur.RolID = r.ID
    WHERE u.Correo = p_correo AND u.ClaveHash = p_clave;
END $$

DELIMITER ;