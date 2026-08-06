-- ============================================================
-- SCRIPT DE CREACIÓN DE BASE DE DATOS
-- Sistema: EcoRoute Backend
-- Base de Datos: MySQL
-- ============================================================

CREATE DATABASE IF NOT EXISTS ecoroute_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE ecoroute_db;

-- ------------------------------------------------------------
-- 1. Tabla: usuarios (Obligatoria)
-- ------------------------------------------------------------
CREATE TABLE usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    rol ENUM('ADMIN', 'CONDUCTOR') DEFAULT 'CONDUCTOR',
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 2. Tabla: vehiculos
-- ------------------------------------------------------------
CREATE TABLE vehiculos (
    id_vehiculo INT AUTO_INCREMENT PRIMARY KEY,
    placa VARCHAR(20) NOT NULL UNIQUE,
    modelo VARCHAR(50) NOT NULL,
    tipo_combustible VARCHAR(30) NOT NULL,
    estado ENUM('DISPONIBLE', 'EN_TRANSITO', 'MANTENIMIENTO') DEFAULT 'DISPONIBLE'
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 3. Tabla: rutas
-- ------------------------------------------------------------
CREATE TABLE rutas (
    id_ruta INT AUTO_INCREMENT PRIMARY KEY,
    origen VARCHAR(100) NOT NULL,
    destino VARCHAR(100) NOT NULL,
    distancia_km DECIMAL(6,2) NOT NULL
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 4. Tabla: viajes
-- ------------------------------------------------------------
CREATE TABLE viajes (
    id_viaje INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_vehiculo INT NOT NULL,
    id_ruta INT NOT NULL,
    fecha_inicio DATETIME NOT NULL,
    fecha_fin DATETIME NULL,
    estado ENUM('PROGRAMADO', 'EN_CURSO', 'COMPLETADO', 'CANCELADO') DEFAULT 'PROGRAMADO',
    CONSTRAINT fk_viajes_usuarios FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario) ON DELETE CASCADE,
    CONSTRAINT fk_viajes_vehiculos FOREIGN KEY (id_vehiculo) REFERENCES vehiculos(id_vehiculo) ON DELETE CASCADE,
    CONSTRAINT fk_viajes_rutas FOREIGN KEY (id_ruta) REFERENCES rutas(id_ruta) ON DELETE CASCADE
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 5. Tabla: mantenimientos
-- ------------------------------------------------------------
CREATE TABLE mantenimientos (
    id_mantenimiento INT AUTO_INCREMENT PRIMARY KEY,
    id_vehiculo INT NOT NULL,
    descripcion TEXT NOT NULL,
    costo DECIMAL(8,2) NOT NULL,
    fecha_mantenimiento DATE NOT NULL,
    CONSTRAINT fk_mantenimientos_vehiculos FOREIGN KEY (id_vehiculo) REFERENCES vehiculos(id_vehiculo) ON DELETE CASCADE
) ENGINE=InnoDB;