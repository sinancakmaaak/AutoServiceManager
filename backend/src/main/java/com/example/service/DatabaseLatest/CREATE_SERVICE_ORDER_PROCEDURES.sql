USE VehicleMaintenance;
GO

SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;
GO

-- Drop existing procedures if they exist
IF OBJECT_ID('app.sp_CreateServiceOrder', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_CreateServiceOrder;
GO

IF OBJECT_ID('app.sp_GetServiceOrderById', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_GetServiceOrderById;
GO

IF OBJECT_ID('app.sp_ListServiceOrders', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_ListServiceOrders;
GO

-- Create sp_CreateServiceOrder
CREATE PROCEDURE app.sp_CreateServiceOrder
    @RequestID INT,
    @MechanicID INT
AS
BEGIN
    SET NOCOUNT ON;
    
    DECLARE @NewOrderID INT;
    
    INSERT INTO app.ServiceOrders (RequestID, MechanicID, OrderDate, TotalCost)
    VALUES (@RequestID, @MechanicID, SYSUTCDATETIME(), 0);
    
    SET @NewOrderID = SCOPE_IDENTITY();
    
    SELECT @NewOrderID as OrderID;
END;
GO

-- Create sp_GetServiceOrderById
CREATE PROCEDURE app.sp_GetServiceOrderById
    @OrderID INT
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        so.OrderID,
        so.RequestID,
        so.MechanicID,
        so.OrderDate as AssignedAt,
        CAST(NULL AS DATETIME2) as CompletedAt,
        so.TotalCost
    FROM app.ServiceOrders so
    WHERE so.OrderID = @OrderID;
END;
GO

-- Create sp_ListServiceOrders
CREATE PROCEDURE app.sp_ListServiceOrders
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        so.OrderID,
        so.RequestID,
        so.MechanicID,
        so.OrderDate as AssignedAt,
        CAST(NULL AS DATETIME2) as CompletedAt,
        so.TotalCost
    FROM app.ServiceOrders so
    ORDER BY so.OrderDate DESC;
END;
GO

PRINT 'ServiceOrder stored procedures created successfully!'; 