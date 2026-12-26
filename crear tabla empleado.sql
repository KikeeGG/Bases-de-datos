drop database if exists trabajo
-- crear BD trabajo
create database if not exists trabajo;
use trabajo
drop table if exists empleado
create table empleado (
	id_empleado smallint auto_increment primary key,
    nombre varchar(100) not null,
    apellidos varchar(100) not null,
    edad tinyint unsigned,
    fecha_nacimiento date,
	fecha_registro timestamp default current_timestamp,
    salario decimal(8,2),
    plus float,
	activo boolean,
    email tinytext,
    estadoCivil set('soletero','casado','viudo','divorciado')
);

INSERT INTO empleado (nombre, apellidos, edad, fecha_nacimiento, salario, plus, activo, email, estadoCivil)
VALUES ('Juan', 'Pérez', 30, '1993-04-15', 2500.00, 150.5, TRUE, 'juan.perez@example.com', 'casado');

INSERT INTO empleado (nombre, apellidos, edad, fecha_nacimiento, salario, plus, activo, email, estadoCivil)
VALUES ('Ana', 'Gómez', 25, '1998-09-20', 2200.00, 100.0, TRUE, 'ana.gomez@example.com', 'soletero');

INSERT INTO empleado (nombre, apellidos, edad, fecha_nacimiento, salario, plus, activo, email, estadoCivil)
VALUES ('Luis', 'Ramírez', 45, '1978-11-01', 3200.50, 200.0, TRUE, 'luis.ramirez@example.com', 'divorciado');

INSERT INTO empleado (nombre, apellidos, edad, fecha_nacimiento, salario, plus, activo, email, estadoCivil)
VALUES ('María', 'López', 38, '1985-06-23', 2800.75, 120.0, FALSE, 'maria.lopez@example.com', 'casado');

INSERT INTO empleado (nombre, apellidos, edad, fecha_nacimiento, salario, plus, activo, email, estadoCivil)
VALUES ('Carlos', 'Martínez', 29, '1994-02-11', 2300.00, 130.0, TRUE, 'carlos.martinez@example.com', 'soletero');

INSERT INTO empleado (nombre, apellidos, edad, fecha_nacimiento, salario, plus, activo, email, estadoCivil)
VALUES ('Sofía', 'Hernández', 33, '1990-12-30', 2700.00, 110.0, TRUE, 'sofia.hernandez@example.com', 'viudo');

INSERT INTO empleado (nombre, apellidos, edad, fecha_nacimiento, salario, plus, activo, email, estadoCivil)
VALUES ('Miguel', 'Torres', 40, '1983-07-08', 3000.00, 180.0, TRUE, 'miguel.torres@example.com', 'casado');

INSERT INTO empleado (nombre, apellidos, edad, fecha_nacimiento, salario, plus, activo, email, estadoCivil)
VALUES ('Laura', 'Sánchez', 27, '1996-05-19', 2400.00, 140.0, TRUE, 'laura.sanchez@example.com', 'soletero');

INSERT INTO empleado (nombre, apellidos, edad, fecha_nacimiento, salario, plus, activo, email, estadoCivil)
VALUES ('Pedro', 'Flores', 35, '1988-08-25', 2600.00, 160.0, TRUE, 'pedro.flores@example.com', 'casado');

INSERT INTO empleado (nombre, apellidos, edad, fecha_nacimiento, salario, plus, activo, email, estadoCivil)
VALUES ('Elena', 'Vega', 31, '1992-03-14', 2550.00, 155.0, TRUE, 'elena.vega@example.com', 'soletero');

UPDATE empleado
SET fecha_registro = DATE_SUB(CURRENT_TIMESTAMP, INTERVAL 7 DAY)
WHERE nombre IN ('Pedro', 'Elena');
-- 3 formas de decir lo mismo (activo)
select nombre, apellidos, edad, activo from empleado
where activo;
select nombre, apellidos, edad, activo from empleado
where activo=1;
select nombre, apellidos, edad, activo from empleado
where activo=true
-- 3 formas de decir lo mismo (inactivo)
select nombre, apellidos, edad, activo from empleado
where not activo;
select nombre, apellidos, edad, activo from empleado
where activo=0;
select nombre, apellidos, edad, activo from empleado
where activo=false;




