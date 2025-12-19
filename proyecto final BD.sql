
USE [master]
GO

IF DB_ID('NoticiasDB') IS NOT NULL
BEGIN
    ALTER DATABASE NoticiasDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE NoticiasDB;
END
GO

CREATE DATABASE NoticiasDB;
GO

USE NoticiasDB;
GO
-- Tabla Roles
IF OBJECT_ID('dbo.Rol', 'U') IS NOT NULL DROP TABLE dbo.Rol;
CREATE TABLE dbo.Rol(
    RolId INT IDENTITY(1,1) NOT NULL,
    Nombre NVARCHAR(50) NOT NULL,
    Activo BIT NOT NULL DEFAULT 1, -- Soft delete
    CONSTRAINT PK_Rol PRIMARY KEY CLUSTERED (RolId ASC)
);
GO

-- Tabla Usuarios
IF OBJECT_ID('dbo.Usuario', 'U') IS NOT NULL DROP TABLE dbo.Usuario;
CREATE TABLE dbo.Usuario(
    UsuarioId INT IDENTITY(1,1) NOT NULL,
    Nombre NVARCHAR(50) NOT NULL,
    Apellido NVARCHAR(50) NOT NULL,
    Correo NVARCHAR(100) NOT NULL,
    Contrasena NVARCHAR(200) NOT NULL,
    RolId INT NOT NULL,
    Activo BIT NOT NULL DEFAULT 1, -- Soft delete
    CONSTRAINT PK_Usuario PRIMARY KEY CLUSTERED (UsuarioId ASC),
    CONSTRAINT FK_Usuario_Rol FOREIGN KEY(RolId) REFERENCES Rol(RolId)
);
GO

-- Tabla Paises
IF OBJECT_ID('dbo.Pais', 'U') IS NOT NULL DROP TABLE dbo.Pais;
CREATE TABLE dbo.Pais(
    PaisId INT IDENTITY(1,1) NOT NULL,
    Nombre NVARCHAR(100) NOT NULL,
    Activo BIT NOT NULL DEFAULT 1, -- Soft delete
    CONSTRAINT PK_Pais PRIMARY KEY CLUSTERED (PaisId ASC)
);
GO

-- Tabla Categorias
IF OBJECT_ID('dbo.Categoria', 'U') IS NOT NULL DROP TABLE dbo.Categoria;
CREATE TABLE dbo.Categoria(
    CategoriaId INT IDENTITY(1,1) NOT NULL,
    Nombre NVARCHAR(100) NOT NULL,
    Activo BIT NOT NULL DEFAULT 1, -- Soft delete
    CONSTRAINT PK_Categoria PRIMARY KEY CLUSTERED (CategoriaId ASC)
);
GO

-- Tabla Noticias
IF OBJECT_ID('dbo.Noticia', 'U') IS NOT NULL DROP TABLE dbo.Noticia;
CREATE TABLE dbo.Noticia(
    NoticiaId INT IDENTITY(1,1) NOT NULL,
    Titulo NVARCHAR(200) NOT NULL,
    Contenido NVARCHAR(MAX) NOT NULL,
    FechaPublicacion DATETIME NOT NULL,
    UsuarioId INT NOT NULL,
    CategoriaId INT NOT NULL,
    PaisId INT NOT NULL,
    Activo BIT NOT NULL DEFAULT 1, -- Soft delete
    CONSTRAINT PK_Noticia PRIMARY KEY CLUSTERED (NoticiaId ASC),
    CONSTRAINT FK_Noticia_Usuario FOREIGN KEY(UsuarioId) REFERENCES Usuario(UsuarioId),
    CONSTRAINT FK_Noticia_Categoria FOREIGN KEY(CategoriaId) REFERENCES Categoria(CategoriaId),
    CONSTRAINT FK_Noticia_Pais FOREIGN KEY(PaisId) REFERENCES Pais(PaisId)
);
GO

-- Roles
INSERT INTO dbo.Rol(Nombre) VALUES ('Administrador'), ('Editor');
GO

-- Usuarios
INSERT INTO dbo.Usuario(Nombre, Apellido, Correo, Contrasena, RolId)
VALUES 
('Andrady', 'Reyes', 'Andrady@correo.com', '123456', 1),
('Maribel', 'Castillo', 'maribel@correo.com', '123456', 2);
GO

-- Paises
INSERT INTO dbo.Pais(Nombre) VALUES ('Republica Dominicana'), ('Estados Unidos');
GO

-- Categorias
INSERT INTO dbo.Categoria(Nombre) VALUES ('Tecnologia'), ('Deportes'), ('Salud');
GO

-- Noticias
INSERT INTO dbo.Noticia(Titulo, Contenido, FechaPublicacion, UsuarioId, CategoriaId, PaisId)
VALUES
('Nueva app de noticias', 'Se lanza una app innovadora...', GETDATE(), 1, 1, 1),
('Resultados de futbol', 'El equipo local gano 2-1...', GETDATE(), 2, 2, 2);
GO


