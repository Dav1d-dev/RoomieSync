
USE master;
GO
IF DB_ID('RoomieSync') IS NOT NULL
    THROW 50001, 'RoomieSync ya existe. Utilice una instancia limpia.', 1;
EXEC('CREATE DATABASE RoomieSync');
-- Todo el esquema y los datos se crean en una sola transaccion.
EXEC(N'USE RoomieSync;
SET XACT_ABORT ON;
BEGIN TRANSACTION;
CREATE TABLE Usuarios (
 usuario_id int IDENTITY PRIMARY KEY,
 nombre nvarchar(80) NOT NULL,
 correo varchar(254) NOT NULL UNIQUE
);
CREATE TABLE Perfiles (
 usuario_id int PRIMARY KEY REFERENCES Usuarios(usuario_id),
 biografia nvarchar(300) NOT NULL,
 presupuesto decimal(10,2) NOT NULL CHECK(presupuesto>=0)
);
CREATE TABLE Preferencias (
 usuario_id int PRIMARY KEY REFERENCES Perfiles(usuario_id),
 acepta_mascotas bit NOT NULL,
 horario varchar(10) NOT NULL CHECK(horario IN (''diurno'',''nocturno'',''mixto''))
);
CREATE TABLE Viviendas (
 vivienda_id int IDENTITY PRIMARY KEY,
 nombre nvarchar(80) NOT NULL,
 sector nvarchar(80) NOT NULL
);
CREATE TABLE MiembrosVivienda (
 vivienda_id int REFERENCES Viviendas(vivienda_id),
 usuario_id int REFERENCES Usuarios(usuario_id),
 rol varchar(15) NOT NULL CHECK(rol IN (''administrador'',''residente'')),
 PRIMARY KEY(vivienda_id,usuario_id)
);
CREATE TABLE Solicitudes (
 vivienda_id int REFERENCES Viviendas(vivienda_id),
 solicitante_id int REFERENCES Usuarios(usuario_id),
 estado varchar(12) NOT NULL CHECK(estado IN (''pendiente'',''aceptada'',''rechazada'')),
 PRIMARY KEY(vivienda_id,solicitante_id)
);
CREATE TABLE Gastos (
 vivienda_id int NOT NULL,
 gasto_num int NOT NULL,
 pagador_id int NOT NULL,
 concepto nvarchar(100) NOT NULL,
 fecha date NOT NULL,
 PRIMARY KEY(vivienda_id,gasto_num),
 FOREIGN KEY(vivienda_id,pagador_id) REFERENCES MiembrosVivienda(vivienda_id,usuario_id)
);
-- El total se obtiene sumando las cuotas, sin duplicar importes.
CREATE TABLE DetallesGasto (
 vivienda_id int NOT NULL,
 gasto_num int NOT NULL,
 usuario_id int NOT NULL,
 cuota decimal(10,2) NOT NULL CHECK(cuota>0),
 PRIMARY KEY(vivienda_id,gasto_num,usuario_id),
 FOREIGN KEY(vivienda_id,gasto_num) REFERENCES Gastos(vivienda_id,gasto_num),
 FOREIGN KEY(vivienda_id,usuario_id) REFERENCES MiembrosVivienda(vivienda_id,usuario_id)
);
CREATE TABLE Tareas (
 tarea_id int IDENTITY PRIMARY KEY,
 vivienda_id int NOT NULL,
 responsable_id int NOT NULL,
 titulo nvarchar(100) NOT NULL,
 completada bit NOT NULL DEFAULT 0,
 FOREIGN KEY(vivienda_id,responsable_id) REFERENCES MiembrosVivienda(vivienda_id,usuario_id)
);
CREATE TABLE Mensajes (
 mensaje_id int IDENTITY PRIMARY KEY,
 emisor_id int NOT NULL REFERENCES Usuarios(usuario_id),
 receptor_id int NOT NULL REFERENCES Usuarios(usuario_id),
 contenido nvarchar(500) NOT NULL,
 enviado datetime2 NOT NULL DEFAULT SYSDATETIME(),
 CHECK(emisor_id<>receptor_id)
);
INSERT Usuarios(nombre,correo) VALUES (''Ana'',''ana@example.org''),(''Luis'',''luis@example.org''),(''Sara'',''sara@example.org''),(''Joel'',''joel@example.org'');
INSERT Perfiles VALUES (1,''Estudio medicina y prefiero ambientes tranquilos.'',12000),(2,''Trabajo desde casa.'',15000),(3,''Estudio arquitectura.'',13000),(4,''Busco vivienda cerca de la universidad.'',10000);
INSERT Preferencias VALUES (1,1,''diurno''),(2,0,''mixto''),(3,1,''nocturno''),(4,0,''diurno'');
INSERT Viviendas(nombre,sector) VALUES (''Casa Palma'',''Gazcue''),(''Residencia Sol'',''Naco''),(''Casa Azul'',''Mirador Sur'');
INSERT MiembrosVivienda VALUES (1,1,''administrador''),(1,2,''residente''),(2,3,''administrador''),(3,4,''administrador'');
INSERT Solicitudes VALUES (1,2,''aceptada''),(2,4,''pendiente''),(3,1,''rechazada'');
INSERT Gastos VALUES (1,1,1,''Internet'',''20261201''),(1,2,2,''Agua'',''20261202''),(1,3,1,''Electricidad'',''20261203'');
INSERT DetallesGasto VALUES (1,1,1,600),(1,1,2,600),(1,2,1,250),(1,2,2,250),(1,3,1,900),(1,3,2,900);
INSERT Tareas(vivienda_id,responsable_id,titulo) VALUES (1,1,''Limpiar cocina''),(1,2,''Sacar basura''),(2,3,''Regar plantas'');
INSERT Mensajes(emisor_id,receptor_id,contenido) VALUES (4,3,''¿Hay una habitación disponible?''),(3,4,''Sí, puedes visitarla el viernes.''),(4,3,''Gracias, me interesa.'');
COMMIT;');
GO
