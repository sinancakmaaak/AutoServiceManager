USE VehicleMaintenance;
GO

SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;
GO

-- Drop and recreate sp_CreateInvoice without Total column
IF OBJECT_ID('app.sp_CreateInvoice', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_CreateInvoice;
GO

CREATE PROCEDURE app.sp_CreateInvoice
    @OrderID INT
AS
BEGIN
    SET NOCOUNT ON;
    
    DECLARE @NewInvoiceID INT;
    DECLARE @Subtotal DECIMAL(10,2);
    DECLARE @Tax DECIMAL(10,2);
    
    -- Get order total cost
    SELECT @Subtotal = TotalCost FROM app.ServiceOrders WHERE OrderID = @OrderID;
    SET @Tax = @Subtotal * 0.18; -- 18% tax
    
    INSERT INTO app.Invoices (OrderID, InvoiceDate, Subtotal, Tax)
    VALUES (@OrderID, SYSUTCDATETIME(), @Subtotal, @Tax);
    
    SET @NewInvoiceID = SCOPE_IDENTITY();
    
    SELECT @NewInvoiceID as InvoiceID;
END;
GO

-- Update sp_GetInvoiceById to calculate Total
IF OBJECT_ID('app.sp_GetInvoiceById', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_GetInvoiceById;
GO

CREATE PROCEDURE app.sp_GetInvoiceById
    @InvoiceID INT
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        InvoiceID,
        OrderID,
        InvoiceDate as IssuedAt,
        Subtotal,
        Tax,
        (Subtotal + Tax) as Total
    FROM app.Invoices
    WHERE InvoiceID = @InvoiceID;
END;
GO

-- Update sp_ListInvoices to calculate Total
IF OBJECT_ID('app.sp_ListInvoices', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_ListInvoices;
GO

CREATE PROCEDURE app.sp_ListInvoices
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        InvoiceID,
        OrderID,
        InvoiceDate as IssuedAt,
        Subtotal,
        Tax,
        (Subtotal + Tax) as Total
    FROM app.Invoices
    ORDER BY InvoiceDate DESC;
END;
GO

PRINT 'Fixed Invoice stored procedures successfully!'; 