CREATE DATABASE cinemaxcesde;

USE cinemaxcesde;

CREATE TABLE tblpeliculas (
    id_pelicula INT PRIMARY KEY IDENTITY(1,1),
    titulo VARCHAR(100) NOT NULL,
    genero VARCHAR(10) NOT NULL,
    duracion INT NOT NULL,
    fechaLanzamiento DATE NOT NULL
);

INSERT INTO tblpeliculas (titulo, genero, duracion, fechaLanzamiento)
VALUES
('Avengers Endgame', 'Accion', 181, '2019-04-26'),
('Avatar', 'Ficcion', 162, '2009-12-10'),
('Titanic', 'Romance', 195, '1997-12-19'),
('Toy Story 4', 'Animacion', 100, '2019-10-04'),
('Frozen 2', 'Animacion', 103, '2019-11-27'),
('Joker', 'Drama', 122, '2019-10-04'),
('Batman Begins', 'Accion', 140, '2005-06-10'),
('The Dark Knight', 'Accion', 152, '2008-07-18'),
('Inception', 'Ficcion', 148, '2010-07-16'),
('Interstellar', 'Ficcion', 169, '2014-11-07'),
('Coco', 'Animacion', 105, '2017-10-27'),
('Shrek', 'Comedia', 90, '2001-05-23'),
('Cars', 'Animacion', 117, '2006-06-08'),
('Finding Nemo', 'Animacion', 100, '2003-05-30'),
('The Lion King', 'Aventura', 118, '1994-06-23'),
('Spider-Man No Way Home', 'Accion', 148, '2021-12-17'),
('Doctor Strange', 'Accion', 126, '2016-10-07'),
('Black Panther', 'Accion', 134, '2018-02-16'),
('The Matrix', 'Ficcion', 136, '1999-03-31'),
('Fast & Furious 7', 'Accion', 137, '2015-04-10');

SELECT * FROM tblpeliculas;

CREATE TABLE tblsalas (
    id_sala INT PRIMARY KEY IDENTITY(1,1),
    nombre VARCHAR(80) NOT NULL,
    capacidad INT NOT NULL
);

INSERT INTO tblsalas (nombre, capacidad)
VALUES
('Sala 1', 120),
('Sala 2', 100),
('Sala 3', 80),
('Sala VIP', 50);

SELECT * FROM tblsalas;

CREATE TABLE tblfunciones (
    id_funcion INT PRIMARY KEY IDENTITY(1,1),
    id_pelicula INT NOT NULL,
    id_sala INT NOT NULL,
    fechaHora DATETIME NOT NULL,
    
    CONSTRAINT FK_funciones_peliculas
    FOREIGN KEY (id_pelicula) 
    REFERENCES tblpeliculas(id_pelicula),

    CONSTRAINT FK_funciones_salas
    FOREIGN KEY (id_sala)
    REFERENCES tblsalas(id_sala)
);

INSERT INTO tblfunciones (id_pelicula, id_sala, fechaHora)
VALUES
(16, 1, '2026-06-10 14:00:00'),
(17, 2, '2026-06-10 16:00:00'),
(18, 3, '2026-06-10 18:00:00'),
(19, 4, '2026-06-10 20:00:00'),
(20, 1, '2026-06-11 14:00:00'),
(21, 2, '2026-06-11 16:00:00'),
(22, 3, '2026-06-11 18:00:00'),
(23, 4, '2026-06-11 20:00:00'),
(24, 1, '2026-06-12 14:00:00'),
(25, 2, '2026-06-12 16:00:00'),
(26, 3, '2026-06-12 18:00:00'),
(27, 4, '2026-06-12 20:00:00');

SELECT * FROM tblfunciones;

CREATE TABLE tblclientes (
    id_cliente INT PRIMARY KEY IDENTITY(1,1),
    nombre VARCHAR(80) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    celular VARCHAR(10) NOT NULL
);

INSERT INTO tblclientes (nombre, email, celular)
VALUES
('Juan Perez', 'juan@gmail.com', '3001234567'),
('Maria Gomez', 'maria@gmail.com', '3012345678'),
('Carlos Ruiz', 'carlos@gmail.com', '3023456789'),
('Laura Torres', 'laura@gmail.com', '3034567890'),
('Andres Martinez', 'andres@gmail.com', '3045678901'),
('Sofia Castro', 'sofia@gmail.com', '3056789012'),
('Miguel Lopez', 'miguel@gmail.com', '3067890123'),
('Valentina Rojas', 'valentina@gmail.com', '3078901234'),
('Daniel Herrera', 'daniel@gmail.com', '3089012345'),
('Camila Diaz', 'camila@gmail.com', '3090123456');

SELECT * FROM tblclientes;

CREATE TABLE tblboletos (
    id_boleto INT PRIMARY KEY IDENTITY(1,1),
    numeroAsiento VARCHAR(3) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL,
    id_funcion INT NOT NULL,
    id_cliente INT NOT NULL
);

ALTER TABLE tblboletos
ADD CONSTRAINT FK_boletos_funciones
FOREIGN KEY (id_funcion)
REFERENCES tblfunciones(id_funcion);

INSERT INTO tblboletos 
(numeroAsiento, precio, id_funcion, id_cliente)
VALUES
('A1', 1, 16, 1),
('A2', 2, 17, 2),
('A3', 3, 20, 3),
('A4', 4, 21, 4),
('B1', 5, 19, 5),
('B2', 6, 25, 6),
('B3', 7, 16, 7),
('B4', 8, 19, 8),
('C1', 9, 19, 9),
('C2', 10, 27, 10),
('C3', 1, 26, 1),
('C4', 2, 22, 2),
('D1', 3, 20, 3),
('D2', 4, 16, 4),
('D3', 5, 19, 5),
('D4', 6, 20, 6),
('E1', 7, 16, 7),
('E2', 8, 20, 8),
('E3', 9, 16, 9),
('E4', 10, 17, 10);


                                          --  JOINS --
----------------------------Boletos comprados por los clientes-------------------------------

SELECT
    c.nombre,
    COUNT(b.id_boleto) AS boletos_comprados
FROM tblclientes c
INNER JOIN tblboletos b
ON c.id_cliente = b.id_cliente
GROUP BY c.nombre;


----------------------------Peliculas y sus funciones-------------------------------

SELECT
    p.titulo,
    f.fechaHora
FROM tblpeliculas p
LEFT JOIN tblfunciones f
ON p.id_pelicula = f.id_pelicula;

SELECT
    p.titulo,
    f.fechaHora
FROM tblpeliculas p
INNER JOIN tblfunciones f
ON p.id_pelicula = f.id_pelicula;


----------------------------Boletos con datos del cliente y funcion-------------------------------
SELECT
    b.numeroAsiento,
    b.precio,
    c.nombre AS cliente,
    f.fechaHora AS funcion
FROM tblboletos b
INNER JOIN tblclientes c
ON b.id_cliente = c.id_cliente
INNER JOIN tblfunciones f
ON b.id_funcion = f.id_funcion;



                            --Procedimientos Almacenados--

----------------------------Buscar una plicula----------------------------

GO
CREATE PROCEDURE sp_buscarPelicula
    @id_pelicula INT
AS
BEGIN
    SELECT *
    FROM tblpeliculas
    WHERE id_pelicula = @id_pelicula;
END;
GO

EXEC sp_buscarPelicula @id_pelicula = 16;

----------------------------Cantidad de peliculas registradas----------------------------

GO
CREATE PROCEDURE sp_totalPeliculas
AS
BEGIN
    SELECT COUNT(*) AS totalPeliculas
    FROM tblpeliculas;
END;
GO

DECLARE @total INT;
EXEC sp_totalPeliculas; 


----------------------------DCL - Control de Acceso a Datos-------------------------------

CREATE LOGIN cajero
WITH PASSWORD = '1234*CINE';

CREATE USER cajero FOR LOGIN cajero;


GRANT SELECT ON tblpeliculas TO cajero;
GRANT SELECT ON tblsalas TO cajero;
GRANT SELECT ON tblfunciones TO cajero;

GRANT INSERT ON tblfunciones TO cajero;

DENY UPDATE ON tblpeliculas TO cajero;
DENY UPDATE ON tblsalas TO cajero;

REVOKE INSERT ON tblfunciones FROM cajero;  