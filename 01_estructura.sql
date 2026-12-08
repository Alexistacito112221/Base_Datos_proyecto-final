DROP DATABASE IF EXISTS barberia_el_puerto;
CREATE DATABASE barberia_el_puerto;
USE barberia_el_puerto;

CREATE TABLE Clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    telefono VARCHAR(20) NOT NULL UNIQUE,
    fecha_nacimiento DATE NULL,
    fecha_registro DATE NOT NULL
);

CREATE TABLE Barberos (
    id_barbero INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    fecha_ingreso DATE NOT NULL,
    porcentaje_comision DECIMAL(5,2) NOT NULL,
    CONSTRAINT chk_barberos_comision
        CHECK (porcentaje_comision BETWEEN 0 AND 60)
);

CREATE TABLE Servicios (
    id_servicio INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(80) NOT NULL UNIQUE,
    duracion_minutos SMALLINT UNSIGNED NOT NULL,
    precio DECIMAL(10,2) NOT NULL
);

CREATE TABLE Productos (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    marca VARCHAR(80) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    existencia INT UNSIGNED NOT NULL
);

CREATE TABLE Citas (
    id_cita INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_barbero INT NOT NULL,
    fecha_hora DATETIME NOT NULL,
    estado ENUM('agendada', 'atendida', 'cancelada', 'no asistió') NOT NULL,
    CONSTRAINT fk_citas_cliente
        FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente),
    CONSTRAINT fk_citas_barbero
        FOREIGN KEY (id_barbero) REFERENCES Barberos(id_barbero)
);

CREATE TABLE CitaServicio (
    id_cita_servicio INT AUTO_INCREMENT PRIMARY KEY,
    id_cita INT NOT NULL,
    id_servicio INT NOT NULL,
    precio_cobrado DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_citaservicio_cita
        FOREIGN KEY (id_cita) REFERENCES Citas(id_cita),
    CONSTRAINT fk_citaservicio_servicio
        FOREIGN KEY (id_servicio) REFERENCES Servicios(id_servicio),
    CONSTRAINT uq_citaservicio UNIQUE (id_cita, id_servicio)
);

CREATE TABLE VentaProducto (
    id_venta_producto INT AUTO_INCREMENT PRIMARY KEY,
    id_producto INT NOT NULL,
    id_cita INT NULL,
    fecha_venta DATETIME NOT NULL,
    cantidad INT UNSIGNED NOT NULL,
    precio_cobrado DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_ventaproducto_producto
        FOREIGN KEY (id_producto) REFERENCES Productos(id_producto),
    CONSTRAINT fk_ventaproducto_cita
        FOREIGN KEY (id_cita) REFERENCES Citas(id_cita)
);
