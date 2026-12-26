-- ELIMINAR BASE DE DATOS CINE (POR SI ACASO)
DROP DATABASE IF EXISTS CINE;
-- CREARMOS BASE DE DATOS "CINE".
CREATE DATABASE IF NOT EXISTS CINE;
USE CINE;
-- CREAMOS TABLA "PELÍCULAS"
CREATE TABLE PELICULAS (
	TITULO CHAR(225) PRIMARY KEY,
	DURACIÓN VARCHAR(70),
	GENERO VARCHAR(70)
);
-- AÑADIR UN NUEVO CAMPO A LA TABLA PELICULAS
ALTER TABLE PELICULAS
ADD DIRECTOR VARCHAR(50);
-- AÑADIMOS LAS 30 PELICULAS A LA BASE DE DATOS
INSERT INTO PELICULAS VALUES ('El Padrino', 175, 'Crimen', 'Francis Ford Coppola');
INSERT INTO PELICULAS VALUES ('Titanic', 195, 'Romance', 'James Cameron');
INSERT INTO PELICULAS VALUES ('Jurassic Park', 127, 'Ciencia Ficción', 'Steven Spielberg');
INSERT INTO PELICULAS VALUES ('Forrest Gump', 142, 'Drama', 'Robert Zemeckis');
INSERT INTO PELICULAS VALUES ('Matrix', 136, 'Ciencia Ficción', 'Hermanas Wachowski');
INSERT INTO PELICULAS VALUES ('Inception', 148, 'Ciencia Ficción', 'Christopher Nolan');
INSERT INTO PELICULAS VALUES ('The Shawshank Redemption', 142, 'Drama', 'Frank Darabont');
INSERT INTO PELICULAS VALUES ('The Dark Knight', 152, 'Acción', 'Christopher Nolan');
INSERT INTO PELICULAS VALUES ('Pulp Fiction', 154, 'Crimen', 'Quentin Tarantino');
INSERT INTO PELICULAS VALUES ('The Godfather Part II', 202, 'Crimen', 'Francis Ford Coppola');
INSERT INTO PELICULAS VALUES ('The Lord of the Rings: The Fellowship of the Ring', 178, 'Aventura', 'Peter Jackson');
INSERT INTO PELICULAS VALUES ('The Empire Strikes Back', 124, 'Ciencia Ficción', 'Irvin Kershner');
INSERT INTO PELICULAS VALUES ('Back to the Future', 116, 'Ciencia Ficción', 'Robert Zemeckis');
INSERT INTO PELICULAS VALUES ('Schindler\'s List', 195, 'Drama', 'Steven Spielberg');
INSERT INTO PELICULAS VALUES ('Fight Club', 139, 'Drama', 'David Fincher');
INSERT INTO PELICULAS VALUES ('Gladiator', 155, 'Acción', 'Ridley Scott');
INSERT INTO PELICULAS VALUES ('The Silence of the Lambs', 118, 'Thriller', 'Jonathan Demme');
INSERT INTO PELICULAS VALUES ('Goodfellas', 146, 'Crimen', 'Martin Scorsese');
INSERT INTO PELICULAS VALUES ('The Matrix Reloaded', 138, 'Ciencia Ficción', 'Hermanas Wachowski');
INSERT INTO PELICULAS VALUES ('The Lord of the Rings: The Return of the King', 201, 'Aventura', 'Peter Jackson');
INSERT INTO PELICULAS VALUES ('The Godfather Part III', 162, 'Crimen', 'Francis Ford Coppola');
INSERT INTO PELICULAS VALUES ('The Departed', 151, 'Crimen', 'Martin Scorsese');
INSERT INTO PELICULAS VALUES ('The Prestige', 130, 'Misterio', 'Christopher Nolan');
INSERT INTO PELICULAS VALUES ('The Green Mile', 189, 'Drama', 'Frank Darabont');
INSERT INTO PELICULAS VALUES ('Interstellar', 169, 'Ciencia Ficción', 'Christopher Nolan');
INSERT INTO PELICULAS VALUES ('The Lion King', 88, 'Animación', 'Roger Allers');
INSERT INTO PELICULAS VALUES ('Star Wars: A New Hope', 121, 'Ciencia Ficción', 'George Lucas');
INSERT INTO PELICULAS VALUES ('Avatar', 162, 'Ciencia Ficción', 'James Cameron');
INSERT INTO PELICULAS VALUES ('The Social Network', 120, 'Drama', 'David Fincher');
INSERT INTO PELICULAS VALUES ('The Revenant', 156, 'Aventura', 'Alejandro González Iñárritu');
-- AÑADIMOS UNA NUEVA COLUMNA Y SUS RESPECTIVOS DATOS 
ALTER TABLE PELICULAS
ADD COLUMN año_estreno INT;
UPDATE PELICULAS SET año_estreno = 1972 WHERE titulo = 'El Padrino';
UPDATE PELICULAS SET año_estreno = 1997 WHERE titulo = 'Titanic';
UPDATE PELICULAS SET año_estreno = 1993 WHERE titulo = 'Jurassic Park';
UPDATE PELICULAS SET año_estreno = 1994 WHERE titulo = 'Forrest Gump';
UPDATE PELICULAS SET año_estreno = 1999 WHERE titulo = 'Matrix';
UPDATE PELICULAS SET año_estreno = 2010 WHERE titulo = 'Inception';
UPDATE PELICULAS SET año_estreno = 1994 WHERE titulo = 'The Shawshank Redemption';
UPDATE PELICULAS SET año_estreno = 2008 WHERE titulo = 'The Dark Knight';
UPDATE PELICULAS SET año_estreno = 1994 WHERE titulo = 'Pulp Fiction';
UPDATE PELICULAS SET año_estreno = 1974 WHERE titulo = 'The Godfather Part II';
UPDATE PELICULAS SET año_estreno = 2001 WHERE titulo = 'The Lord of the Rings: The Fellowship of the Ring';
UPDATE PELICULAS SET año_estreno = 1980 WHERE titulo = 'The Empire Strikes Back';
UPDATE PELICULAS SET año_estreno = 1985 WHERE titulo = 'Back to the Future';
UPDATE PELICULAS SET año_estreno = 1993 WHERE titulo = 'Schindler\'s List';
UPDATE PELICULAS SET año_estreno = 1999 WHERE titulo = 'Fight Club';
UPDATE PELICULAS SET año_estreno = 2000 WHERE titulo = 'Gladiator';
UPDATE PELICULAS SET año_estreno = 1991 WHERE titulo = 'The Silence of the Lambs';
UPDATE PELICULAS SET año_estreno = 1990 WHERE titulo = 'Goodfellas';
UPDATE PELICULAS SET año_estreno = 2003 WHERE titulo = 'The Matrix Reloaded';
UPDATE PELICULAS SET año_estreno = 2003 WHERE titulo = 'The Lord of the Rings: The Return of the King';
UPDATE PELICULAS SET año_estreno = 1990 WHERE titulo = 'The Godfather Part III';
UPDATE PELICULAS SET año_estreno = 2006 WHERE titulo = 'The Departed';
UPDATE PELICULAS SET año_estreno = 2006 WHERE titulo = 'The Prestige';
UPDATE PELICULAS SET año_estreno = 1999 WHERE titulo = 'The Green Mile';
UPDATE PELICULAS SET año_estreno = 2014 WHERE titulo = 'Interstellar';
UPDATE PELICULAS SET año_estreno = 1994 WHERE titulo = 'The Lion King';
UPDATE PELICULAS SET año_estreno = 1977 WHERE titulo = 'Star Wars: A New Hope';
UPDATE PELICULAS SET año_estreno = 2009 WHERE titulo = 'Avatar';
UPDATE PELICULAS SET año_estreno = 2010 WHERE titulo = 'The Social Network';
UPDATE PELICULAS SET año_estreno = 2015 WHERE titulo = 'The Revenant';
-- EDITAMOS EL NOMBRE DE UNA DE LAS COLUMNAS 
ALTER TABLE PELICULAS
CHANGE COLUMN año_estreno estreno INT;
-- BUSCAMOS EN LA BASE DE DATOS CON LOS SIGUIENTES COMANDOS 
SELECT * FROM PELICULAS;
SELECT * FROM PELICULAS WHERE DIRECTOR = 'James Cameron';
SELECT * FROM PELICULAS WHERE DURACIÓN > 120;
SELECT * FROM PELICULAS WHERE estreno < 2000;

-- ESTO ES LO QUE EXPLICASTE EN LA PIZARRA PERO YO YA LO HE HECHO ARRIBA AL PRINCIPIO 
-- ALTER TABLE PELICULAS 
-- ADD TITULO INT auto_increment primary key 
-- FIN 