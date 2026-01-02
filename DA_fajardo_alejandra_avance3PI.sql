--ACTIVAR LA BASE DE DATOS
USE [FastFoodDb]

--Preguntas para consultas

--1. ¿Cuál es el total de ventas (TotalCompra) a nivel global?
SELECT
   SUM(TotalCompra) AS TotalVentasNivelGlobal  
FROM [dbo].[Ordenes]
;

--2. ¿Cuál es el precio promedio de los productos dentro de cada categoría?
SELECT 
   CategoriaID,
   AVG(Precio) AS PromedioCategoria
FROM [dbo].[Productos]
GROUP BY CategoriaID
ORDER BY PromedioCategoria DESC
;

--3. ¿Cuál es el valor de la orden mínima y máxima por cada sucursal?
SELECT
   SucursalID,
   MIN(TotalCompra) MenorOrdenSucursal,
   MAX(TotalCompra) MayorOrdenSucursal
FROM [dbo].[Ordenes]
GROUP BY SucursalID
ORDER BY SucursalID
;

--4. ¿Cuál es el mayor número de kilómetros recorridos para una entrega?
SELECT
   MAX(KilometrosRecorrer) AS MayorNumeroKilometros
FROM [dbo].[Ordenes]
;

--5. ¿Cuál es la cantidad promedio de productos por orden?
SELECT
   OrdenID,
   AVG(Cantidad) AS PromedioCantidadOrden
FROM [dbo].[DetalleOrdenes]
GROUP BY OrdenID
;

--6. ¿Cómo se distribuye la Facturación Total
--del Negocio de acuerdo a los métodos de pago?
SELECT
   TipoPagoID,
   SUM(TotalCompra) AS MontoPorMetodosdePago
FROM [dbo].[Ordenes]
GROUP BY TipoPagoID
ORDER BY MontoPorMetodosdePago DESC
;

--7. ¿Cuál Sucursal tiene el ingreso promedio más alto?
SELECT 
   TOP 1
   SucursalID,
   AVG(TotalCompra) AS IngresoPromedioSucursal
FROM[dbo].[Ordenes]
GROUP BY SucursalID
ORDER BY IngresoPromedioSucursal DESC
;

--8. ¿Cuáles son las sucursales que han generado ventas 
--totales por encima de $ 1000?

SELECT 
   SucursalID,
   SUM(TotalCompra) AS IngresoTotalSucursal
FROM[dbo].[Ordenes]
GROUP BY SucursalID
HAVING SUM(TotalCompra) > 1000
ORDER BY IngresoTotalSucursal DESC
;

--9. ¿Cómo se comparan las ventas promedio antes y después del 1 de julio de 2023?
SELECT
    AVG(TotalCompra) AS PromedioAntes
FROM[dbo].[Ordenes]
WHERE FechaDespacho < '2023-07-01'
;

SELECT
    AVG(TotalCompra) AS PromedioDespues
FROM[dbo].[Ordenes]
WHERE FechaDespacho >= '2023-07-01'
;

--10. ¿Durante qué horario del día (mañana, tarde, noche) 
--se registra la mayor cantidad de ventas,
--cuál es el ingreso promedio de estas ventas,
--y cuál ha sido el importe máximo alcanzado por una orden en dicha jornada?

SELECT
   TOP 1
   HorarioVenta,
   COUNT(OrdenID) AS CantidadDeVentas,
   AVG(TotalCompra) AS PromedioDeVentas,
   MAX(TotalCompra) AS MaximoDeVentas
FROM [dbo].[Ordenes]
GROUP BY HorarioVenta
ORDER BY CantidadDeVentas DESC
;