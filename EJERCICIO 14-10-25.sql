-- EJERCICIO 14/10/25 ENRIQUE GONZALEZ
CREATE DATABASE IF NOT EXISTS FiestasPrivadas;
USE FiestasPrivadas;

-- Tabla Locales
CREATE TABLE Locales (
    id_local INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(150),
    capacidad INT,
    costo_alquiler DECIMAL(10,2)
);
-- Tabla Clientes
CREATE TABLE Clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    telefono VARCHAR(20),
    email VARCHAR(100)
);
-- Tabla Fiestas
CREATE TABLE Fiestas (
    id_fiesta INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT,
    id_local INT,
    fecha DATE,
    tema VARCHAR(100),
    costo_total DECIMAL(10,2),
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente),
    FOREIGN KEY (id_local) REFERENCES Locales(id_local)
);
-- Tabla Invitados
CREATE TABLE Invitados (
    id_invitado INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100)
);
-- Tabla Asistencia (relación N:N)
CREATE TABLE Asistencia (
    id_fiesta INT,
    id_invitado INT,
    confirmado BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (id_fiesta, id_invitado),
    FOREIGN KEY (id_fiesta) REFERENCES Fiestas(id_fiesta),
    FOREIGN KEY (id_invitado) REFERENCES Invitados(id_invitado)
);
-- Contenido
INSERT INTO Locales (nombre, direccion, capacidad, costo_alquiler) VALUES
('Salón Dorado', 'Av. Libertad 123', 150, 1200.00),
('Club Nocturno Eclipse', 'Calle Luna 45', 300, 2500.00),
('Quinta Sol', 'Camino Real 999', 500, 4000.00);
INSERT INTO Clientes (nombre, telefono, email) VALUES
('María López', '555-1234', 'maria@gmail.com'),
('Carlos Pérez', '555-5678', 'carlos@gmail.com');
INSERT INTO Fiestas (id_cliente, id_local, fecha, tema, costo_total) VALUES
(1, 1, '2025-10-25', 'Cumpleaños 30', 1800.00),
(2, 3, '2025-12-15', 'Fiesta de Fin de Año', 5000.00);
INSERT INTO Invitados (nombre, email) VALUES
('Lucía Torres', 'lucia@mail.com'),
('Juan Gómez', 'juan@mail.com'),
('Ana Rivas', 'ana@mail.com'),
('Pedro Díaz', 'pedro@mail.com');
INSERT INTO Asistencia (id_fiesta, id_invitado, confirmado) VALUES
(1, 1, TRUE),
(1, 2, FALSE),
(1, 3, TRUE),
(2, 2, TRUE),
(2, 4, TRUE);

-- CONSULTAS RELEVANTES
-- 1
SELECT id_fiesta, fecha, tema, nombre AS cliente, nombre AS local
FROM Fiestas 
JOIN Clientes ON id_cliente = id_cliente
JOIN Locales ON id_local = id_local;
-- 2
SELECT tema, nombre AS invitado, confirmado
FROM Asistencia
JOIN Fiestas ON id_fiesta = id_fiesta
JOIN Invitados ON id_invitado = id_invitado
WHERE confirmado = TRUE;
-- 3
SELECT nombre AS cliente, SUM(costo_total) AS gasto_total
FROM Clientes
JOIN Fiestas ON id_cliente = id_cliente
GROUP BY id_cliente;
-- 4
SELECT tema, COUNT(id_invitado) AS invitados_confirmados
FROM Fiestas
JOIN Asistencia ON id_fiesta = id_fiesta
WHERE confirmado = TRUE
GROUP BY id_fiesta;
-- 5
SELECT nombre, COUNT(id_fiesta) AS total_fiestas
FROM Locales
JOIN Fiestas ON id_local = id_local
GROUP BY id_local
ORDER BY total_fiestas desc;
