/*Creacion de base de datos*/
CREATE DATABASE BD_ESCOBEDO
GO
/*Creacion de tablas*/
CREATE TABLE Categoria(
	IdCategoria Int PRIMARY KEY Identity (1000,1),
	Nombre varchar(200) NOT NULL,
	Descripcion varchar(500) not null
);
GO
CREATE TABLE Producto(
	IdProducto Int Primary Key Identity(2000,1),
	Nombre varchar(200) not null,
	Precio decimal(10,2) not null,
	Stock int not null,
    IdCategoria INT NOT NULL,
	CONSTRAINT FK_Producto_Categoria
	Foreign Key (IdCategoria) references Categoria (IdCategoria)
);
GO



/*Insertando registros para tabla categoria*/
INSERT INTO Categoria (Nombre, Descripcion)
VALUES 
('Bebidas', 'Productos líquidos para consumo'),
('Snacks', 'Alimentos ligeros y bocadillos'),
('Lácteos', 'Productos derivados de la leche');
GO


/*Insertando registros para tabla producto*/
INSERT INTO Producto (Nombre, Precio, Stock, IdCategoria)
VALUES
('Refresco Cola', 18.50, 100, 1000),
('Papas Fritas', 25.00, 50, 1001),
('Leche Entera', 22.30, 80, 1002);
GO

CREATE PROCEDURE sp_ListarProductosPagina
    @page INT = 1,
    @pageSize INT = 6
AS
BEGIN
    SET NOCOUNT ON;
    
    DECLARE @offset INT = (@page - 1) * @pageSize;
    DECLARE @totalRegistros INT;
    
    SELECT @totalRegistros = COUNT(*) FROM Producto;
    
    SELECT 
        p.IdProducto,
        p.Nombre,
        p.Precio,
        p.Stock,
        p.IdCategoria,
        c.Nombre AS nomCate,
        @totalRegistros AS TotalRegistros
    FROM Producto p
    INNER JOIN Categoria c ON p.idcategoria = c.idcategoria
    ORDER BY p.idproducto DESC
    OFFSET @offset ROWS
    FETCH NEXT @pageSize ROWS ONLY;
END
GO

Create Procedure sp_AgregarProducto
    @nombre nvarchar(120),
    @precio decimal(10,2),
    @stock int,
    @idcategoria int
As
Begin
    Set NoCount On;

    Begin Try
        Insert Into Producto (Nombre, Precio, Stock, IdCategoria)
        Values (@nombre, @precio, @stock, @idcategoria);

        Select 
            'OK' As Resultado,
            'Producto agregado correctamente' As Mensaje;
    End Try
    Begin Catch
        Select 
            'ERROR' As Resultado,
            Error_Message() As Mensaje;
    End Catch
End
Go


Create Procedure sp_ActualizarProducto
    @idproducto int,
    @nombre nvarchar(120),
    @precio decimal(10,2),
    @stock int,
    @idcategoria int
As
Begin
    Set NoCount On;

    Begin Try
        Update Producto
        Set Nombre = @nombre,
            Precio = @precio,
            Stock = @stock,
            IdCategoria = @idcategoria
        Where IdProducto = @idproducto;

        If @@RowCount > 0
            Select 
                'OK' As Resultado,
                'Producto actualizado correctamente' As Mensaje;
        Else
            Select 
                'ERROR' As Resultado,
                'No se encontró el producto' As Mensaje;
    End Try
    Begin Catch
        Select 
            'ERROR' As Resultado,
            Error_Message() As Mensaje;
    End Catch
End
Go



Create Procedure sp_ObtenerProductoPorId
    @idproducto int
As
Begin
    Set NoCount On;

    Select
        p.IdProducto,
        p.Nombre,
        p.Precio,
        p.Stock,
        p.IdCategoria,
        c.Nombre As nomCate,
        c.Descripcion As desCate
    From Producto p
    Inner Join Categoria c On p.IdCategoria = c.IdCategoria
    Where p.IdProducto = @idproducto;
End
Go



Create Procedure sp_EliminarProducto
    @idproducto int
As
Begin
    Set NoCount On;

    Begin Try
        Delete From Producto
        Where IdProducto = @idproducto;

        If @@RowCount > 0
            Select 
                'OK' As Resultado,
                'Producto eliminado correctamente' As Mensaje;
        Else
            Select 
                'ERROR' As Resultado,
                'No se encontró el producto' As Mensaje;
    End Try
    Begin Catch
        Select 
            'ERROR' As Resultado,
            Error_Message() As Mensaje;
    End Catch
End
Go



CREATE PROCEDURE sp_ListarCategorias
AS
BEGIN
    SELECT IdCategoria, Nombre, Descripcion
    FROM Categoria
    ORDER BY Nombre;
END
GO

