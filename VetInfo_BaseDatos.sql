IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'VetInfo')
    CREATE DATABASE VetInfo;
GO

USE VetInfo;
GO

CREATE TABLE ESPECIE (
    id_especie  INT          PRIMARY KEY IDENTITY(1,1),
    nombre      VARCHAR(50)  NOT NULL UNIQUE
);
INSERT INTO ESPECIE (nombre) VALUES
('Perro'), ('Gato'), ('Ave'), ('Conejo'), ('Reptil'), ('Otro');
GO

CREATE TABLE ESTADO_MASCOTA (
    id_estado_mascota  INT         PRIMARY KEY IDENTITY(1,1),
    nombre             VARCHAR(50) NOT NULL UNIQUE
);
INSERT INTO ESTADO_MASCOTA (nombre) VALUES
('Activo'), ('Inactivo'), ('Fallecido');
GO

CREATE TABLE USUARIO (
    documento        VARCHAR(20)  NOT NULL PRIMARY KEY,
    nombre1          VARCHAR(100) NOT NULL,
    nombre2          VARCHAR(100) NULL,
    apellido1        VARCHAR(100) NOT NULL,
    apellido2        VARCHAR(100) NULL,
    correo           VARCHAR(200) NOT NULL UNIQUE,
    contrasena       VARCHAR(255) NOT NULL,
    direccion        VARCHAR(255) NOT NULL,
    telefono         VARCHAR(20)  NOT NULL,
    fecha_nacimiento DATE         NOT NULL
);
GO

CREATE TABLE TUTOR (
    id_tutor   INT          PRIMARY KEY IDENTITY(1,1),
    documento  VARCHAR(20)  NOT NULL UNIQUE,
    nombre1    VARCHAR(100) NOT NULL,
    nombre2    VARCHAR(100) NULL,
    apellido1  VARCHAR(100) NOT NULL,
    apellido2  VARCHAR(100) NULL,
    correo     VARCHAR(200) NOT NULL UNIQUE,
    telefono   VARCHAR(20)  NOT NULL,
    direccion  VARCHAR(255) NOT NULL,
    -- Auditoría: qué usuario registró este tutor
    documento_usuario VARCHAR(20) NULL,
    CONSTRAINT FK_tutor_usuario FOREIGN KEY (documento_usuario)
        REFERENCES USUARIO(documento) ON DELETE SET NULL
);
GO

CREATE TABLE MASCOTA (
    id_mascota        INT           PRIMARY KEY IDENTITY(1,1),
    nombre            VARCHAR(100)  NOT NULL,
    id_especie        INT           NOT NULL,
    raza              VARCHAR(100)  NULL,
    edad              INT           NULL,
    peso              DECIMAL(5,2)  NULL,
    id_tutor          INT           NOT NULL,
    id_estado_mascota INT           NOT NULL DEFAULT 1,
    -- Auditoría: qué usuario registró esta mascota
    documento_usuario VARCHAR(20)   NULL,
    CONSTRAINT FK_mascota_especie        FOREIGN KEY (id_especie)
        REFERENCES ESPECIE(id_especie),
    CONSTRAINT FK_mascota_tutor          FOREIGN KEY (id_tutor)
        REFERENCES TUTOR(id_tutor) ON DELETE CASCADE,
    CONSTRAINT FK_mascota_estado         FOREIGN KEY (id_estado_mascota)
        REFERENCES ESTADO_MASCOTA(id_estado_mascota),
    CONSTRAINT FK_mascota_usuario        FOREIGN KEY (documento_usuario)
        REFERENCES USUARIO(documento) ON DELETE SET NULL
);
GO