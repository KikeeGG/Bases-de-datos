drop database if exists EscuelaMusica;
CREATE database EscuelaMusica;
use EscuelaMusica;

create table curso(
	idCurso tinyint unsigned auto_increment primary key,
    nombre varchar(100) not null,
    horas tinyint,
    check (horas>10)
);

create table alumno(
	dni char(9) primary key,
    nombre varchar(100),
    apellidos varchar(100),
    idCurso tinyint unsigned, -- Referencia al curso
    foreign key (idCurso) references curso(idCurso)
);

INSERT INTO curso (nombre) VALUES ('Canto');
INSERT INTO curso (nombre) VALUES ('Guitarra');
INSERT INTO curso (nombre) VALUES ('Piano');
INSERT INTO curso (nombre) VALUES ('Violín');
INSERT INTO curso (nombre) VALUES ('Batería');

select * from curso;

INSERT INTO alumno (dni, nombre, apellidos, idCurso) VALUES ('12345678A', 'Lucía', 'Martínez López', 1);   -- Canto
INSERT INTO alumno (dni, nombre, apellidos, idCurso) VALUES ('23456789B', 'Carlos', 'Gómez Ruiz', 2);      -- Guitarra
INSERT INTO alumno (dni, nombre, apellidos, idCurso) VALUES ('34567890C', 'Ana', 'Fernández Díaz', 3);     -- Piano
INSERT INTO alumno (dni, nombre, apellidos, idCurso) VALUES ('45678901D', 'Javier', 'Sánchez Torres', 4);  -- Violín
INSERT INTO alumno (dni, nombre, apellidos, idCurso) VALUES ('56789012E', 'Marta', 'Pérez García', 5);     -- Batería
INSERT INTO alumno (dni, nombre, apellidos, idCurso) VALUES ('67890123F', 'Sofía', 'Rodríguez Martín', 1); -- Canto
INSERT INTO alumno (dni, nombre, apellidos, idCurso) VALUES ('78901234G', 'Hugo', 'Ramírez Castro', 2);    -- Guitarra
INSERT INTO alumno (dni, nombre, apellidos, idCurso) VALUES ('89012345H', 'Laura', 'Moreno Jiménez', 3);   -- Piano
INSERT INTO alumno (dni, nombre, apellidos, idCurso) VALUES ('90123456I', 'David', 'Alonso Vega', 4);      -- Violín
INSERT INTO alumno (dni, nombre, apellidos, idCurso) VALUES ('01234567J', 'Elena', 'Cruz Molina', 5);      -- Batería
INSERT INTO alumno (dni, nombre, apellidos, idCurso) VALUES ('11223344K', 'Manuel', 'Navarro León', 1);    -- Canto
INSERT INTO alumno (dni, nombre, apellidos, idCurso) VALUES ('22334455L', 'Clara', 'Herrera Ríos', 2);     -- Guitarra
INSERT INTO alumno (dni, nombre, apellidos, idCurso) VALUES ('33445566M', 'Raúl', 'Domínguez Lara', 3);    -- Piano
INSERT INTO alumno (dni, nombre, apellidos, idCurso) VALUES ('44556677N', 'Patricia', 'Reyes Cano', 4);    -- Violín
INSERT INTO alumno (dni, nombre, apellidos, idCurso) VALUES ('55667788O', 'Alejandro', 'Ibáñez Salas', 5); -- Batería

select * from alumno;

-- Filtro sobre producto cartesiano
select * from curso, alumno
where curso.idCurso = alumno.idCurso;

INSERT INTO alumno (dni, nombre, apellidos, idCurso)
VALUES ('11273344K', 'Maricruz', 'Navarro León', 1);

delete from curso where idCurso = 1;

