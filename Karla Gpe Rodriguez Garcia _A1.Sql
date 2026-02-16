# KarlaGpeA1.SQL / TiendaSara
#Actividad 1 Base de datos sistema web (TiendaSara)
-- Crear la base de Datos
CREATE DATABASE TiendaSara;

USE TiendaSara;
-- 1. Tabla Categorias
CREATE TABLE Categorias (
 Id INT PRIMARY IDENTITY(1,1),
 Descripcion VARCHAR(100) NOT NULL
 );
 -- 2. Tabla Marcas 
 CREATE TABLE Marcas (
 Id INT PRIMARY IDENTITY(1,1),
 Descripcion VARCHAR(100) NOT NULL
 );
 -- 3. Tabla ProductosCarrito
 CREATE TABLE ProductosCarrito (
 Id INT PRIMARY IDENTITY(1,1),
 Descripcion VARCHAR(255) NOT NULL,
 Precio DECIMAL(10,2) NOT NULL,
 Cantidad INT NOT NULL DEFAULT 0,
 idMarca INT,
 CONSTRAINT fk_categoria FOREIGN KEY (idCategoria) REFERENCES Categorias(Id),
 CONSTRAINT fk_marca FOREIGN KEY (idMarca) REFERENCES Marca(Id)
 );
 
CREATE TABLE Carrito (
     Id INT PRIMARY IDENTITY(1,1),
    FolioVenta VARCHAR(20) UNIQUE NOT NULL,
    TotalCompra DECIMAL(10,2) DEFAULT 0,
    Estatus VARCHAR(20) DEFAULT 'Pendiente',
    Fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 5. Tabla CarritoDetalle
CREATE TABLE CarritoDetalle (
 Id INT PRIMARY IDENTITY(1,1),
IdCarrito INT,
Cantidad INT NOT NULL,
Subtotal DECIMAL(10,2) NOT NULL,
CONSTRAINT fk_carrito FOREIGN KEY (IdCarrito) REFERENCES Carrito(Id),
CONSTRAINT fk_producto FOREIGN KEY (IdProducto) REFERENCES ProductosCarrito(Id)
);





#Productos, marcas y categorias

SELECT P.Descripcion AS Producto, M.Descripcion AS Marca, C.Descripcion AS Categoria, P.precio
FROM productoscarritos p
INNER JOIN Marcas M ON P.idMarca = M.Id 
INNER JOIN Categorias C ON P.idCategorias = C.Id;

#Consulta Completa

SELECT CA.FolioVenta, PR.Descripcion AS Producto, CD.Cantidad, CD.Subtotal, MA.Descripcion AS Marca
FROM Carrito CA
INNER JOIN CarritoDetalle CD ON CA.Id = CD.IdCarrito
INNER JOIN ProductosCarrito PR ON CD.IdProducto = PR.Id
INNER JOIN Marcas MA ON PR.idMarca = MA.Id; 
