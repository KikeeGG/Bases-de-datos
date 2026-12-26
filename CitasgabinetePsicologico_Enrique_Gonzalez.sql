-- Creación de base de datos
drop database if exists gabinetePsicológico;
create database gabinetePsicológico;
use gabinetePsicológico;

-- Creación de tablas
create table Paciente(
	idPaciente int auto_increment primary key,
    Nombre varchar(100),
    Apellidos varchar(100),
    FechaNacimiento date,
    Telefono varchar(15)
);

create table Psicologo(
	idPsicologo int auto_increment primary key,
    Nombre varchar(100),
    Apellidos varchar(100),
    Especialidad varchar(100)
);

create table Cita(
	idCita	int auto_increment primary key,
    Fecha date,
    Hora time,
    Modalidad set('Presencial', 'Telefono', 'Videollamada'),
    idPaciente int,
    idPsicologo int,
    foreign key (idPaciente) references Paciente(idPaciente),
    foreign key (idPsicologo) references Psicologo(idPsicologo)
);
INSERT INTO Paciente (Nombre, Apellidos, FechaNacimiento, Telefono) VALUES
('Juan', 'Pérez', '1985-04-10', '555-123456'),
('Ana', 'González', '1990-06-25', '555-234567'),
('Luis', 'Martínez', '1992-02-15', '555-345678'),
('María', 'Rodríguez', '1988-07-30', '555-456789'),
('Carlos', 'López', '1991-12-12', '555-567890'),
('Elena', 'Sánchez', '1989-11-05', '555-678901'),
('Marta', 'Ramírez', '1993-03-22', '555-789012'),
('Javier', 'Torres', '1987-09-14', '555-890123'),
('Lucía', 'Flores', '1994-08-11', '555-901234'),
('David', 'Gutiérrez', '1986-01-18', '555-012345');

INSERT INTO Psicologo (Nombre, Apellidos, Especialidad) VALUES
('Pedro', 'Díaz', 'Psicología Clínica'),
('Laura', 'Molina', 'Psicología Infantil'),
('José', 'Hernández', 'Psicología de Pareja');
INSERT INTO Cita (Fecha, Hora, Modalidad, idPaciente, idPsicologo) VALUES
('2023-10-05', '10:00:00', 'Presencial', 1, 1),
('2023-10-06', '11:30:00', 'Telefono', 2, 2),
('2023-10-07', '09:00:00', 'Videollamada', 3, 3),
('2023-10-08', '13:00:00', 'Presencial', 4, 1),
('2023-10-09', '14:30:00', 'Telefono', 5, 2),
('2023-10-10', '15:00:00', 'Videollamada', 6, 3),
('2023-10-11', '10:30:00', 'Presencial', 7, 1),
('2023-10-12', '16:00:00', 'Telefono', 8, 2),
('2023-10-13', '11:00:00', 'Videollamada', 9, 3),
('2023-10-14', '12:00:00', 'Presencial', 10, 1),
('2023-10-15', '10:00:00', 'Telefono', 1, 2),
('2023-10-16', '14:00:00', 'Videollamada', 2, 3),
('2023-10-17', '09:00:00', 'Presencial', 3, 1),
('2023-10-18', '11:30:00', 'Telefono', 4, 2),
('2023-10-19', '13:00:00', 'Videollamada', 5, 3),
('2023-10-20', '15:00:00', 'Presencial', 6, 1),
('2023-10-21', '10:30:00', 'Telefono', 7, 2),
('2023-10-22', '12:00:00', 'Videollamada', 8, 3),
('2023-10-23', '14:30:00', 'Presencial', 9, 1),
('2023-10-24', '10:00:00', 'Telefono', 10, 2),
('2023-10-25', '15:00:00', 'Videollamada', 1, 3),
('2023-10-26', '09:30:00', 'Presencial', 2, 1),
('2023-10-27', '13:00:00', 'Telefono', 3, 2),
('2023-10-28', '16:00:00', 'Videollamada', 4, 3),
('2023-10-29', '10:00:00', 'Presencial', 5, 1),
('2023-10-30', '11:30:00', 'Telefono', 6, 2),
('2023-10-31', '12:30:00', 'Videollamada', 7, 3),
('2023-11-01', '14:00:00', 'Presencial', 8, 1),
('2023-11-02', '10:00:00', 'Telefono', 9, 2),
('2023-11-03', '15:00:00', 'Videollamada', 10, 3);

-- 5 Consultas SQL para extraer información relevante
select * from paciente
order by nombre asc;

select cita.fecha, paciente.nombre, paciente.apellido
from cita
join paciente on cita.idPaciente = paciente.idPaciente
where date(cita, fecha) = current_date();

select cita.fecha, paciente.nombre
from cita
join paciente on cita.idPaciente = paciente.idPaciente
where cita.idPsicologo = 1
and date(cita, fecha) = "2025-10-04";

select paciente.nombre
from cita
join paciente on cita.idPaciente = paciente.idPaciente
where modalidad ="videollamada";

select * from Paciente;
select * from psicologo;
select * from cita;


