USE [VehicleMaintenance];
GO

-- 1. Get Customer Full Name
CREATE OR ALTER FUNCTION app.fn_GetCustomerFullName(@cid INT)
RETURNS NVARCHAR(100)
AS
BEGIN
    RETURN (
        SELECT FullName
        FROM app.Customers
        WHERE CustomerID = @cid
    );
END;
GO

-- 2. Calculate Vehicle Age
CREATE OR ALTER FUNCTION app.fn_CalcVehicleAge(@vid INT)
RETURNS INT
AS
BEGIN
    RETURN (
        SELECT YEAR(GETDATE()) - Year
        FROM app.Vehicles
        WHERE VehicleID = @vid
    );
END;
GO

-- 3. Calculate Service Cost (order cost + parts)
CREATE OR ALTER FUNCTION app.fn_CalcServiceCost(@oid INT)
RETURNS DECIMAL(10,2)
AS
BEGIN
    RETURN (
        SELECT o.TotalCost
        FROM app.ServiceOrders o
        WHERE o.OrderID = @oid
    )
    + ISNULL((
        SELECT SUM(p.Quantity * p.UnitPrice)
        FROM app.ServiceOrderParts p
        WHERE p.OrderID = @oid
    ), 0);
END;
GO

-- 4. Get Mechanic Full Name
CREATE OR ALTER FUNCTION app.fn_GetMechanicFullName(@mid INT)
RETURNS NVARCHAR(100)
AS
BEGIN
    RETURN (
        SELECT FullName
        FROM app.Mechanics
        WHERE MechanicID = @mid
    );
END;
GO

-- 5. Is Part In Stock?
CREATE OR ALTER FUNCTION app.fn_IsPartInStock(@pid INT)
RETURNS BIT
AS
BEGIN
    RETURN CASE
        WHEN (SELECT QuantityOnHand FROM app.Inventory WHERE PartID = @pid) > 0 THEN 1
        ELSE 0
    END;
END;
GO

-- 6. Get Invoice Total
CREATE OR ALTER FUNCTION app.fn_GetInvoiceTotal(@invID INT)
RETURNS DECIMAL(10,2)
AS
BEGIN
    RETURN (
        SELECT Total
        FROM app.Invoices
        WHERE InvoiceID = @invID
    );
END;
GO

-- 7. Calculate Next Service Date (6 months after request)
CREATE OR ALTER FUNCTION app.fn_CalcNextServiceDate(@rid INT)
RETURNS DATETIME2
AS
BEGIN
    RETURN DATEADD(
        MONTH, 
        6,
        (SELECT RequestDate FROM app.ServiceRequests WHERE RequestID = @rid)
    );
END;
GO

-- 8. Get User Roles (comma-separated)
CREATE OR ALTER FUNCTION app.fn_GetUserRole(@uid INT)
RETURNS NVARCHAR(200)
AS
BEGIN
    RETURN (
        SELECT STRING_AGG(r.RoleName, ',')
        FROM app.UserRoles ur
        JOIN app.Roles r ON ur.RoleID = r.RoleID
        WHERE ur.UserID = @uid
    );
END;
GO

-- 9. Get Average Service Time (minutes since note creation)
CREATE OR ALTER FUNCTION app.fn_GetAverageServiceTime()
RETURNS DECIMAL(10,2)
AS
BEGIN
    RETURN (
        SELECT AVG(DATEDIFF(
            MINUTE, 
            CreatedAt, 
            GETDATE()
        ))
        FROM app.WorkNotes
    );
END;
GO

-- 10. Get Total Parts Cost for Order
CREATE OR ALTER FUNCTION app.fn_GetTotalPartsCost(@oid INT)
RETURNS DECIMAL(10,2)
AS
BEGIN
    RETURN (
        SELECT SUM(Quantity * UnitPrice)
        FROM app.ServiceOrderParts
        WHERE OrderID = @oid
    );
END;
GO
