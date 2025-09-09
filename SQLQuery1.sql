CREATE DATABASE Biblioteca
GO

USE Biblioteca

CREATE TABLE Editorial (
    id_editorial int IDENTITY NOT NULL,
	CONSTRAINT pk_Editorial_Id_editorial PRIMARY KEY(Id_editorial),
    nombre VARCHAR(200) NOT NULL,
    ubicacion VARCHAR(100),
	)

CREATE TABLE Publicacion (
    id_publicacion int IDENTITY NOT NULL,
	CONSTRAINT pk_Publicacion_Id_publicacion PRIMARY KEY(Id_publicacion),
    titulo VARCHAR(300) NOT NULL,
    ano int NULL,
    tipo VARCHAR(50) NOT NULL,
    volumen VARCHAR(50),
    id_editorial int NOT NULL,
    CONSTRAINT fk_Publicacion_Id_editorial_Editorial FOREIGN KEY (id_editorial) REFERENCES Editorial(id_editorial)
	)

	CREATE UNIQUE INDEX ix_Publicacion_titulo 
		ON Publicacion(titulo)

	CREATE INDEX ix_Publicacion_ano 
		ON Publicacion(ano)


CREATE TABLE Autor (
    id_autor int IDENTITY NOT NULL,
	CONSTRAINT pk_Autor_Id_autor PRIMARY KEY(Id_autor),
    nombre VARCHAR(200) NOT NULL,
	tipo_autor VARCHAR(50) NOT NULL
	)

	CREATE UNIQUE INDEX ix_Autor_nombre 
		ON Autor(nombre);


CREATE TABLE Publicacion_Autor (
    id_publicacion INT NOT NULL,
	CONSTRAINT fk_Publicacion_Autor_id_publicacion FOREIGN KEY (id_publicacion) REFERENCES Publicacion(id_publicacion),
    id_autor INT NOT NULL,
	CONSTRAINT fk_Publicacion_Autor_id_autor FOREIGN KEY (id_autor) REFERENCES Autor(id_autor),
    CONSTRAINT pk_Publicacion_Autor PRIMARY KEY (id_publicacion, id_autor),
	)


CREATE TABLE Descriptor (
    id_descriptor int NOT NULL,
	CONSTRAINT pk_Descriptor_id_descriptor PRIMARY KEY(id_descriptor),
    nombre VARCHAR(100) NOT NULL
	)

	CREATE UNIQUE INDEX ix_Descriptor_nombre 
		ON Descriptor(nombre);


CREATE TABLE Publicacion_Descriptor (
    id_publicacion INT,
	CONSTRAINT fk_Publicacion_Descriptor_id_publicacion FOREIGN KEY (id_publicacion) REFERENCES Publicacion(id_publicacion),
    id_descriptor INT,
	CONSTRAINT fk_Publicacion_Descriptor_id_descriptor FOREIGN KEY (id_descriptor) REFERENCES Descriptor(id_descriptor),
    CONSTRAINT pk_Publicacion_Descriptor PRIMARY KEY (id_publicacion, id_descriptor)
	)

	SELECT NAME
	FROM sys.tables;