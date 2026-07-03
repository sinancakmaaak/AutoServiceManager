USE [VehicleMaintenance];
GO

-- 1. Add Customer
CREATE OR ALTER PROCEDURE app.sp_AddCustomer
    @FullName NVARCHAR(100),
    @Email    NVARCHAR(150),
    @Phone    NVARCHAR(20),
    @TCNo     NVARCHAR(11)
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO app.Customers(FullName,Email,Phone,CreatedAt)
    VALUES(@FullName,@Email,@Phone,SYSUTCDATETIME());
    SELECT SCOPE_IDENTITY() AS NewCustomerID;
END;
GO

-- 2. Add Vehicle
CREATE OR ALTER PROCEDURE app.sp_AddVehicle
    @CustomerID INT,
    @VIN        CHAR(17),
    @Plate      NVARCHAR(10),
    @ModelID    INT,
    @Year       SMALLINT
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO app.Vehicles(CustomerID,VIN,PlateNumber,ModelID,Year,CreatedAt)
    VALUES(@CustomerID,@VIN,@Plate,@ModelID,@Year,SYSUTCDATETIME());
    SELECT SCOPE_IDENTITY() AS NewVehicleID;
END;
GO

-- 3. Create Service Request
CREATE OR ALTER PROCEDURE app.sp_CreateServiceRequest
    @VehicleID         INT,
    @MaintenanceTypeID INT,
    @Notes             NVARCHAR(500)
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO app.ServiceRequests(VehicleID,MaintenanceTypeID,RequestDate,Notes,Status)
    VALUES(@VehicleID,@MaintenanceTypeID,SYSUTCDATETIME(),@Notes,'New');
    SELECT SCOPE_IDENTITY() AS NewRequestID;
END;
GO

-- 4. Create Service Order
CREATE OR ALTER PROCEDURE app.sp_CreateServiceOrder
    @RequestID  INT,
    @MechanicID INT
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO app.ServiceOrders(RequestID,MechanicID,OrderDate,TotalCost)
    VALUES(@RequestID,@MechanicID,SYSUTCDATETIME(),0);
    SELECT SCOPE_IDENTITY() AS NewOrderID;
END;
GO

-- 5. Add Part to Order
CREATE OR ALTER PROCEDURE app.sp_AddServiceOrderPart
    @OrderID   INT,
    @PartID    INT,
    @Quantity  INT,
    @UnitPrice DECIMAL(10,2)
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO app.ServiceOrderParts(OrderID,PartID,Quantity,UnitPrice)
    VALUES(@OrderID,@PartID,@Quantity,@UnitPrice);
END;
GO

-- 6. Create Appointment
CREATE OR ALTER PROCEDURE app.sp_CreateAppointment
    @RequestID    INT,
    @MechanicID   INT,
    @ScheduledFor DATETIME2,
    @Notes        NVARCHAR(300)
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO app.Appointments(RequestID,MechanicID,ScheduledFor,Notes)
    VALUES(@RequestID,@MechanicID,@ScheduledFor,@Notes);
    SELECT SCOPE_IDENTITY() AS NewAppointmentID;
END;
GO

-- 7. Create Invoice
CREATE OR ALTER PROCEDURE app.sp_CreateInvoice
    @OrderID INT,
    @TaxRate DECIMAL(5,2)
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @sub DECIMAL(10,2) = (
        SELECT TotalCost FROM app.ServiceOrders WHERE OrderID = @OrderID
    );
    INSERT INTO app.Invoices(OrderID,InvoiceDate,Subtotal,Tax)
    VALUES(@OrderID,SYSUTCDATETIME(),@sub,@sub * @TaxRate / 100);
    SELECT SCOPE_IDENTITY() AS NewInvoiceID;
END;
GO

-- 8. Record Payment
CREATE OR ALTER PROCEDURE app.sp_RecordPayment
    @InvoiceID INT,
    @Amount    DECIMAL(10,2),
    @Method    NVARCHAR(30),
    @CCBinary  VARBINARY(MAX) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO app.Payments(InvoiceID,PaidDate,Amount,Method,EncryptedCC)
    VALUES(@InvoiceID,SYSUTCDATETIME(),@Amount,@Method,@CCBinary);
END;
GO

-- 9. Get Service History by Customer
CREATE OR ALTER PROCEDURE app.sp_GetServiceHistory
    @CustomerID INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT h.*
    FROM app.vw_ServiceHistory h
    WHERE h.OrderID IN (
        SELECT o.OrderID
        FROM app.ServiceOrders o
        JOIN app.ServiceRequests r ON o.RequestID = r.RequestID
        JOIN app.Vehicles v        ON r.VehicleID = v.VehicleID
        WHERE v.CustomerID = @CustomerID
    );
END;
GO

-- 10. Get Inventory Status
CREATE OR ALTER PROCEDURE app.sp_GetInventoryStatus
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM app.vw_PartsInventory;
END;
GO
