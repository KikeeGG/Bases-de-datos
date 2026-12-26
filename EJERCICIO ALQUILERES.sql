CREATE DATABASE IF NOT EXISTS ALQUILERES;
USE ALQUILERES;
-- TABLAS
CREATE TABLE Cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    telefono VARCHAR(20),
    email VARCHAR(100)
);
CREATE TABLE Alojamiento (
    id_alojamiento INT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(50),
    direccion VARCHAR(150),
    precio_noche FLOAT(10,2)
);
CREATE TABLE Alquila (
    id_cliente INT,
    id_alojamiento INT,
    fecha_inicio DATE PRIMARY KEY,
    fecha_fin DATE,
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente),
    FOREIGN KEY (id_alojamiento) REFERENCES Alojamiento(id_alojamiento)
);
-- INSERT INTOS
INSERT INTO Cliente (nombre, telefono, email) VALUES
('Juan Pérez', '555-1234', 'juan@gmail.com'),
('María López', '555-5678', 'maria@hotmail.com'),
('Carlos Díaz', '555-9876', 'carlos@yahoo.com');

INSERT INTO Alojamiento (tipo, direccion, precio_noche) VALUES
('Casa', 'Calle 10 #23', 80.00),
('Apartamento', 'Av. Central 45', 60.00),
('Cabaña', 'Camino al Lago 12', 120.00);

INSERT INTO Alquila (id_cliente, id_alojamiento, fecha_inicio, fecha_fin) VALUES
(1, 1, '2025-10-01', '2025-10-05'),
(1, 2, '2025-11-10', '2025-11-12'),
(2, 3, '2025-12-01', '2025-12-10'),
(3, 1, '2025-10-15', '2025-10-20');

-- SELECTS
-- El semcillo
SELECT * FROM Alojamiento;
-- Listar todos los clientes con los alojamientos que alquilaron
SELECT c.nombre, a.tipo, a.direccion, al.fecha_inicio, al.fecha_fin FROM Alquila al
JOIN Cliente c ON al.id_cliente = c.id_cliente
JOIN Alojamiento a ON al.id_alojamiento = a.id_alojamiento;
-- Mostrar los alojamientos alquilados por “Juan Pérez”
SELECT a.tipo, a.direccion, al.fecha_inicio, al.fecha_fin FROM Alquila al
JOIN Cliente c ON al.id_cliente = c.id_cliente
JOIN Alojamiento a ON al.id_alojamiento = a.id_alojamiento
WHERE c.nombre = 'Juan Pérez';
-- Mostrar los alojamientos que han sido alquilados más de una vez
SELECT a.tipo, a.direccion, COUNT(*) AS veces_alquilado
FROM Alquila al JOIN Alojamiento a 
ON al.id_alojamiento = a.id_alojamiento
GROUP BY a.id_alojamiento
HAVING count(*)>1;
