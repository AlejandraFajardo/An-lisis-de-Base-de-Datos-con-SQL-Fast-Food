USE [FastFoodDb]

--  Listar todos los productos y sus categorías
-- 1.¿Cómo puedo obtener una lista de todos los productos junto con sus categorías?

SELECT 
   C.CategoriaID,
   P.Nombre AS NombreProducto,
   C.Nombre AS NombreCategoria
FROM [dbo].[Productos] AS P
INNER JOIN [dbo].[Categorias] AS C
ON P.CategoriaID = C.CategoriaID

--Obtener empleados y su sucursal asignada
--2.¿Cómo puedo saber a qué sucursal está asignado cada empleado?
SELECT
  E.EmpleadoID,
  E.Nombre AS NombreEmpleado,
  S.Nombre AS NombreSucursal
FROM [dbo].[Empleados] AS E
LEFT JOIN [dbo].[Sucursales] AS S
ON E.SucursalID = S.SucursalID

--Identificar productos sin categoría asignada
-- 3.¿Existen productos que no tienen una categoría asignada?
SELECT 
   C.CategoriaID,
   P.Nombre AS NombreProducto,
   C.Nombre AS NombreCategoria
FROM [dbo].[Productos] AS P
LEFT JOIN [dbo].[Categorias] AS C
ON P.CategoriaID = C.CategoriaID
 WHERE C.CategoriaID IS NULL

 --Detalle completo de órdenes

-- 4.¿Cómo puedo obtener un detalle completo de las órdenes, 
--incluyendo el Nombre del cliente, Nombre del empleado que tomó la orden,
--y Nombre del mensajero que la entregó?

SELECT 
    O.OrdenID,
	C.ClienteID,
	C.Nombre AS NombreCliente,
	E.EmpleadoID,
	E.Nombre AS NombreEmpleado,
	M.MensajeroID,
	M.Nombre AS NombreMensajero
FROM [dbo].[Ordenes] AS O
INNER JOIN [dbo].[Clientes] AS C
ON O.ClienteID = C.ClienteID
INNER JOIN [dbo].[Empleados] AS E
ON O.EmpleadoID = E.EmpleadoID
INNER JOIN [dbo].[Mensajeros] AS M
ON O.MensajeroID = M.MensajeroID

--Productos vendidos por sucursal
--¿Cuántos artículos correspondientes a cada
--Categoría de Productos se han vendido en cada sucursal?
SELECT 
  SUM(D.Cantidad) AS CantidadDeArticulos,
  C.Nombre AS NombreCategoria,
  S.Nombre AS NombreSucursal
FROM [dbo].[Ordenes] AS O
INNER JOIN [dbo].[DetalleOrdenes] AS D
  ON O.OrdenID = D.OrdenID
INNER JOIN [dbo].[Productos] AS P
  ON D.ProductoID = P.ProductoID
INNER JOIN [dbo].[Categorias] AS C
  ON P.CategoriaID = C.CategoriaID
INNER JOIN [dbo].[Sucursales] AS S
  ON O.SucursalID = S.SucursalID

GROUP BY C.Nombre, S.Nombre
ORDER BY CantidadDeArticulos DESC