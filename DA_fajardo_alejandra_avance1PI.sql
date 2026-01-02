--CREAR BASE DE DATOS
CREATE DATABASE FastFoodDb
ON
(
   NAME = 'FastFoodDb_Data',
   FILENAME = 'C:\SQL PI\FastFoodDb_Data.mdf',
   SIZE = 50MB,
   MAXSIZE = 1GB,
   FILEGROWTH = 5MB
)
LOG ON
( 
   NAME = 'FastFoodDb_log',
   FILENAME = 'C:\SQL PI\FastFoodDb_log.ldf',
   SIZE = 25MB,
   MAXSIZE = 256MB,
   FILEGROWTH = 5MB
);

--ACTIVAR LA BASE DE DATOS
USE FastfoodDb;

--CREAR TABLAS
--CATEGORIAS
CREATE TABLE Categorias
(
   CategoriaID INT PRIMARY KEY IDENTITY(1,1),
   Nombre NVARCHAR(100) NOT NULL
)
;

--PRODUCTOS
CREATE TABLE Productos
(
   ProductoID INT PRIMARY KEY IDENTITY,
   Nombre NVARCHAR(100) NOT NULL,
   CategoriaID INT,
   Precio DECIMAL(10,2) NOT NULL,
   FOREIGN KEY(CategoriaID) REFERENCES Categorias(CategoriaID)
)
;

--SUCURSALES
CREATE TABLE Sucursales
( 
   SucursalID INT PRIMARY KEY IDENTITY,
   Nombre NVARCHAR(100) NOT NULL,
   Direccion NVARCHAR(100) NOT NULL,
)
;

--EMPLEADOS
CREATE TABLE Empleados
(
   EmpleadoID INT PRIMARY KEY IDENTITY,
   Nombre NVARCHAR(100) NOT NULL,
   Posicion NVARCHAR(100),
   Departamento NVARCHAR(100),
   SucursalID INT,
   Rol NVARCHAR(50) NOT NULL,
   FOREIGN KEY(SucursalID) REFERENCES Sucursales(SucursalID)
)
;

--CLIENTES
CREATE TABLE Clientes
(
   ClienteID INT PRIMARY KEY IDENTITY,
   Nombre NVARCHAR(100) NOT NULL,
   Direccion NVARCHAR(100) NOT NULL
)
;

--ORIGEN ORDEN
CREATE TABLE OrigenOrden
(
   OrigenID INT PRIMARY KEY IDENTITY,
   Descripcion NVARCHAR (255) NOT NULL
)
;

--TIPO DE PAGO
CREATE TABLE TiposPago
(
   TipoPagoID INT PRIMARY KEY IDENTITY,
   Descripcion NVARCHAR(100) NOT NULL
)
;

--MENSAJERO
CREATE TABLE Mensajeros
(
   MensajeroID INT PRIMARY KEY IDENTITY,
   Nombre NVARCHAR(100) NOT NULL,
   EsExterno BIT NOT NULL
)
;

--ORDENES
CREATE TABLE Ordenes
(
   OrdenID INT PRIMARY KEY IDENTITY,
   ClienteID INT,
   EmpleadoID INT,
   SucursalID INT,
   MensajeroID INT,
   TipoPagoID INT,
   OrigenID INT,
   HorarioVenta NVARCHAR(100) NOT NULL,
   TotalCompra DECIMAL(18,2) NOT NULL,
   FechaDespacho DATETIME,
   FechaDeEntrega DATETIME,
   FechaOrdenTomada DATETIME,
   FechaOrdenLista DATETIME,
   FOREIGN KEY(ClienteID) REFERENCES Clientes(ClienteID),
   FOREIGN KEY(EmpleadoID) REFERENCES Empleados(EmpleadoID),
   FOREIGN KEY(SucursalID) REFERENCES Sucursales(SucursalID),
   FOREIGN KEY(MensajeroID) REFERENCES Mensajeros(MensajeroID),
   FOREIGN KEY(TipoPagoID) REFERENCES TiposPago(TipoPagoID),
   FOREIGN KEY(OrdenID) REFERENCES OrigenOrden(OrigenID),
)
;

--DETALLES ORDENES
CREATE TABLE DetalleOrdenes
(
   OrdenID INT,
   ProductoID INT,
   Cantidad INT,
   Precio DECIMAL(10,2),
   PRIMARY KEY(OrdenID,ProductoID),
   FOREIGN KEY (ProductoID) REFERENCES Productos(ProductoID),
   FOREIGN KEY (OrdenID) REFERENCES Ordenes(OrdenID),
)
;




   




   


   