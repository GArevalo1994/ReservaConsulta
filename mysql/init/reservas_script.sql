-- SCRIPT CREACION DE BASE DE DATOS - SISTEMA DE RESERVAS

CREATE DATABASE IF NOT EXISTS reserva_consulta;
USE reserva_consulta;

-- CREACION DE TABLAS
CREATE TABLE estado_reserva(
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(20) NOT NULL,
    descripcion VARCHAR(100)
);

CREATE TABLE doctor(
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE paciente(
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(20) NOT NULL
);

CREATE TABLE reserva_consulta(
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    fecha_hora DATETIME NOT NULL,
    motivo VARCHAR(500) NOT NULL,
    estado_id INT NOT NULL,
    paciente_id BIGINT NOT NULL,
    doctor_id BIGINT NOT NULL,
    FOREIGN KEY (estado_id) REFERENCES estado_reserva(id),
    FOREIGN KEY (paciente_id) REFERENCES paciente(id),
    FOREIGN KEY (doctor_id) REFERENCES doctor(id)
);

CREATE INDEX idx_reserva_fecha ON reserva_consulta(fecha_hora);
CREATE INDEX idx_reserva_estado ON reserva_consulta(estado_id);
CREATE INDEX idx_reserva_paciente ON reserva_consulta(paciente_id);
CREATE INDEX idx_reserva_doctor ON reserva_consulta(doctor_id);
CREATE INDEX idx_paciente_email ON paciente(email);
CREATE INDEX idx_doctor_email ON doctor(email);