IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'EmpresaUNI')
BEGIN
    CREATE DATABASE EmpresaUNI;
END;
GO

USE EmpresaUNI;
GO




IF NOT EXISTS (SELECT * FROM sys.objects 
               WHERE name = 'CENTRO_TRABAJO' AND type = 'U')
BEGIN
    CREATE TABLE CENTRO_TRABAJO (
        idCentro INT PRIMARY KEY,
        nombreCentro VARCHAR(80)
    );
END;
GO


IF NOT EXISTS (SELECT * FROM sys.objects 
               WHERE name = 'EMPLEADO' AND type = 'U')
BEGIN
    CREATE TABLE EMPLEADO (
        idEmpleado INT PRIMARY KEY,
        nombre VARCHAR(60),
        apPaterno VARCHAR(60),
        apMaterno VARCHAR(60),
        fechaNacimiento DATE,
        RFC VARCHAR(20),
        puesto VARCHAR(60),
        descripcion VARCHAR(100),
        directivo BIT,
        idCentro INT NOT NULL,

        CONSTRAINT FK_Empleado_Centro
            FOREIGN KEY (idCentro)
            REFERENCES CENTRO_TRABAJO(idCentro)
    );
END;
GO


IF NOT EXISTS (SELECT * FROM sys.objects 
               WHERE name = 'DIRECTIVO' AND type = 'U')
BEGIN
    CREATE TABLE DIRECTIVO (
        idEmpleado INT PRIMARY KEY,
        centroSupervisa INT,
        combustible BIT,
        CONSTRAINT FK_Directivo_Empleado
            FOREIGN KEY (idEmpleado)
            REFERENCES EMPLEADO(idEmpleado)
    );
END;
GO



EXEC sp_help 'EMPLEADO';
EXEC sp_help 'DIRECTIVO';


INSERT INTO CENTRO_TRABAJO (idCentro, nombreCentro)
VALUES 
(201, 'Tiendas Ángel Flores: Ropa'),
(202, 'Tiendas Ángel Flores: Muebles'),
(203, 'Tiendas Ángel Flores: Cajos'),
(49001, 'La Primavera Ropa'),
(49002, 'La Primavera Muebles'),
(49003, 'La Primavera Cajos');


INSERT INTO EMPLEADO 
(idEmpleado, nombre, apPaterno, apMaterno, fechaNacimiento, RFC, puesto, descripcion, directivo, idCentro)
VALUES
(1, 'Jesus', 'Vega', 'Castro', '1988-03-26', 'VECJ880326XXX', 'Vendedor', 'Atención en piso de venta', 0, 201),
(2, 'Jose', 'Lopez', 'Perez', '1980-01-01', 'LOPJ800101XXX', 'Gerente', 'Gerente general de tienda', 1, 49003),
(3, 'Maria', 'Gomez', 'Ruiz', '1990-06-15', 'GORM900615XXX', 'Cajera', 'Atención en caja', 0, 202),
(4, 'Carlos', 'Hernandez', 'Diaz', '1995-11-20', 'HEDC951120XXX', 'Supervisor', 'Supervisa área de ventas', 1, 203),
(5, 'Ana', 'Torres', 'Mendez', '1992-09-10', 'TOMA920910XXX', 'Auxiliar', 'Apoya en organización de tienda', 0, 49002);


INSERT INTO DIRECTIVO (idEmpleado, centroSupervisa, combustible)
VALUES
(2, 203, 1),
(4, 201, 0);
