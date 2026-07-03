USE VehicleMaintenance;
GO

SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;
GO

-- =============================================
-- Invoice Stored Procedures
-- =============================================

-- Drop existing procedures if they exist
IF OBJECT_ID('app.sp_CreateInvoice', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_CreateInvoice;
GO

IF OBJECT_ID('app.sp_GetInvoiceById', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_GetInvoiceById;
GO

IF OBJECT_ID('app.sp_ListInvoices', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_ListInvoices;
GO

-- Create sp_CreateInvoice
CREATE PROCEDURE app.sp_CreateInvoice
    @OrderID INT
AS
BEGIN
    SET NOCOUNT ON;
    
    DECLARE @NewInvoiceID INT;
    DECLARE @Subtotal DECIMAL(10,2);
    DECLARE @Tax DECIMAL(10,2);
    DECLARE @Total DECIMAL(10,2);
    
    -- Get order total cost
    SELECT @Subtotal = TotalCost FROM app.ServiceOrders WHERE OrderID = @OrderID;
    SET @Tax = @Subtotal * 0.18; -- 18% tax
    SET @Total = @Subtotal + @Tax;
    
    INSERT INTO app.Invoices (OrderID, InvoiceDate, Subtotal, Tax, Total)
    VALUES (@OrderID, SYSUTCDATETIME(), @Subtotal, @Tax, @Total);
    
    SET @NewInvoiceID = SCOPE_IDENTITY();
    
    SELECT @NewInvoiceID as InvoiceID;
END;
GO

-- Create sp_GetInvoiceById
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
        Total
    FROM app.Invoices
    WHERE InvoiceID = @InvoiceID;
END;
GO

-- Create sp_ListInvoices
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
        Total
    FROM app.Invoices
    ORDER BY InvoiceDate DESC;
END;
GO

-- =============================================
-- Payment Stored Procedures
-- =============================================

-- Drop existing procedures if they exist
IF OBJECT_ID('app.sp_RecordPayment', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_RecordPayment;
GO

IF OBJECT_ID('app.sp_GetPaymentById', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_GetPaymentById;
GO

IF OBJECT_ID('app.sp_ListPayments', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_ListPayments;
GO

-- Create sp_RecordPayment
CREATE PROCEDURE app.sp_RecordPayment
    @InvoiceID INT,
    @Amount DECIMAL(10,2),
    @Method NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;
    
    DECLARE @NewPaymentID INT;
    
    INSERT INTO app.Payments (InvoiceID, PaidDate, Amount, Method)
    VALUES (@InvoiceID, SYSUTCDATETIME(), @Amount, @Method);
    
    SET @NewPaymentID = SCOPE_IDENTITY();
    
    SELECT @NewPaymentID as PaymentID;
END;
GO

-- Create sp_GetPaymentById
CREATE PROCEDURE app.sp_GetPaymentById
    @PaymentID INT
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        PaymentID,
        InvoiceID,
        PaidDate as PaidAt,
        Amount,
        Method
    FROM app.Payments
    WHERE PaymentID = @PaymentID;
END;
GO

-- Create sp_ListPayments
CREATE PROCEDURE app.sp_ListPayments
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        PaymentID,
        InvoiceID,
        PaidDate as PaidAt,
        Amount,
        Method
    FROM app.Payments
    ORDER BY PaidDate DESC;
END;
GO

PRINT 'Invoice and Payment stored procedures created successfully!'; 