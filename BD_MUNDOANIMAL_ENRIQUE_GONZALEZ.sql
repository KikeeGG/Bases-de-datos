DROP DATABASE if exists ANIMALES;
-- Crear la base de datos llamada ANIMALES
CREATE DATABASE ANIMALES;
USE ANIMALES;

-- Crear la tabla "familia" y tabla "animal" con un campo idfamilia como clave primaria
CREATE TABLE familia(
	idfamilia int primary key,
    familia varchar(20)
);

CREATE TABLE animal(
	idanimal int primary key,
    idfamilia int,
    foreign key (idfamilia) references familia(idfamilia),
    animal varchar(50),
    cuantos int
);

-- Insertar datos en la tabla "familia" y "animal"
insert into familia values (1, 'Aves');
insert into familia values (2, 'Mamíferos');
insert into familia values (3, 'Peces');
insert into animal values (1, 1, 'Garza Real', 3);
insert into animal values (2, 1, 'Cigüeña Blanca', 4);
insert into animal values (3, 1, 'Gorrión', 7);
insert into animal values (4, 2, 'Zorro', 3);
insert into animal values (5, 2, 'Lobo', 2);
insert into animal values (6, 2, 'Ciervo', 4);
insert into animal values (7, 3, 'Pez globo', 10);
insert into animal values (8, 3, 'Pez payaso', 12);
insert into animal values (9, 3, 'Angel llama', 15);

-- Ver todos los registros de la tabla "familia"
select * from familia;

-- Ver los identificadores de los animales ordenados de menor a mayor
select idanimal from animal
order by idanimal asc;

-- Ver los animales que tienen más de 3 ejemplares
select idanimal, cuantos FROM animal
where cuantos > 3;

-- Ver los animales ordenados por el número de ejemplares de menor a mayor
select idanimal, cuantos FROM animal
order by cuantos ASC;

-- Relacionar los animales con sus respectivas familias
select a.idanimal, a.cuantos, f.idfamilia
FROM animal a
INNER JOIN familia f ON a.idfamilia = f.idfamilia;

-- Errores diversos

insert into familia values (1, 'Reptiles');
-- Error Code: 1062. Duplicate entry '1' for key 'familia.PRIMARY'

insert into animal values (7, 1, 'Cóndor Andino', 2);
-- Error Code: 1062. Duplicate entry '7' for key 'animal.PRIMARY'

delete from familia where idfamilia = 1;
-- Error Code: 1451. Cannot delete or update a parent row: a foreign key constraint fails (`animales`.`animal`, CONSTRAINT `animal_ibfk_1` FOREIGN KEY (`idfamilia`) REFERENCES `familia` (`idfamilia`))

insert into animal values (10, 2, 'Oso Panda', 'muchos');
-- Error Code: 1366. Incorrect integer value: 'muchos' for column 'cuantos' at row 1


	