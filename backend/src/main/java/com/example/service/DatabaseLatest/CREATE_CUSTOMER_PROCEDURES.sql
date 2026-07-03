USE VehicleMaintenance;
GO

SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;
GO

-- Create sp_GetCustomerById
CREATE PROCEDURE app.sp_GetCustomerById
    @CustomerID INT
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        CustomerID,
        FullName,
        Email,
        Phone,
        CreatedAt
    FROM app.Customers
    WHERE CustomerID = @CustomerID;
END;
GO

-- Create sp_ListCustomers
CREATE PROCEDURE app.sp_ListCustomers
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        CustomerID,
        FullName,
        Email,
        Phone,
        CreatedAt
    FROM app.Customers
    ORDER BY FullName;
END;
GO

-- Test the procedures
PRINT 'Testing sp_GetCustomerById...';
EXEC app.sp_GetCustomerById @CustomerID = 1;

PRINT 'Testing sp_ListCustomers...';
EXEC app.sp_ListCustomers;

PRINT 'Customer stored procedures created successfully!'; 