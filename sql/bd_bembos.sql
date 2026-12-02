-- =====================================================
-- Base de datos: Bembos - Gestión de Sucursales
-- Motor: MySQL 8.x
-- =====================================================

DROP DATABASE IF EXISTS bd_bembos;
CREATE DATABASE bd_bembos CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE bd_bembos;

CREATE TABLE sucursal (
    id_sucursal     INT AUTO_INCREMENT PRIMARY KEY,
    nombre          VARCHAR(100) NOT NULL,
    region          VARCHAR(50)  NOT NULL,
    provincia       VARCHAR(50)  NOT NULL,
    distrito        VARCHAR(50)  NOT NULL,
    direccion       VARCHAR(150) NOT NULL,
    fecha_registro  DATE         NOT NULL,
    gerente         VARCHAR(100) NOT NULL,
    dni_gerente     CHAR(8)      NOT NULL,
    estado          BOOLEAN      NOT NULL DEFAULT TRUE,   -- TRUE: abierto, FALSE: cerrado
    CONSTRAINT uq_sucursal_nombre UNIQUE (nombre),
    CONSTRAINT chk_dni CHECK (dni_gerente REGEXP '^[0-9]{8}$')
);

-- Datos de prueba
INSERT INTO sucursal (nombre, region, provincia, distrito, direccion, fecha_registro, gerente, dni_gerente, estado) VALUES
('Bembos Larcomar',      'Lima',     'Lima',     'Miraflores', 'Malecón de la Reserva 610',       CURDATE(), 'Carlos Ramírez Soto',  '45879632', TRUE),
('Bembos Jockey Plaza',  'Lima',     'Lima',     'Santiago de Surco', 'Av. Javier Prado Este 4200', CURDATE(), 'María Torres Vega',    '41236587', TRUE),
('Bembos Real Plaza Arequipa', 'Arequipa', 'Arequipa', 'Cayma', 'Av. Ejército 793',              CURDATE(), 'Luis Quispe Mamani',   '40125896', FALSE);
