USE [VehicleMaintenance];
GO

-- 1) Temporarily disable Row-Level Security
ALTER SECURITY POLICY app.CustomerFilterPolicy  
    WITH (STATE = OFF);
GO

-- 2) Declare variables for IDs
DECLARE
    @CustomerID    INT,
    @ModelID       INT,
    @VehicleID     INT,
    @MechanicID    INT,
    @MaintID1      INT,
    @MaintID2      INT,
    @RequestID     INT,
    @OrderID       INT,
    @PartID        INT,
    @InvoiceID     INT;

-- 3) Insert Customer
SELECT @CustomerID = CustomerID
  FROM app.Customers
 WHERE Email = 'ahmet@example.com';

IF @CustomerID IS NULL
BEGIN
    INSERT INTO app.Customers(FullName,Email,Phone,CreatedAt)
    VALUES('Ahmet Yılmaz','ahmet@example.com','05551234567',SYSUTCDATETIME());
    SET @CustomerID = SCOPE_IDENTITY();
END

-- 4) Insert Vehicle Model
SELECT @ModelID = ModelID
  FROM app.VehicleModels
 WHERE Brand = 'Toyota'
   AND ModelName = 'Corolla';

IF @ModelID IS NULL
BEGIN
    INSERT INTO app.VehicleModels(Brand,ModelName)
    VALUES('Toyota','Corolla');
    SET @ModelID = SCOPE_IDENTITY();
END

-- 5) Insert Vehicle
SELECT @VehicleID = VehicleID
  FROM app.Vehicles
 WHERE VIN = '1HGCM82633A004352';

IF @VehicleID IS NULL
BEGIN
    INSERT INTO app.Vehicles(CustomerID,VIN,PlateNumber,ModelID,Year,CreatedAt)
    VALUES(@CustomerID,'1HGCM82633A004352','34AB1234',@ModelID,2018,SYSUTCDATETIME());
    SET @VehicleID = SCOPE_IDENTITY();
END

-- 6) Insert Mechanic
SELECT @MechanicID = MechanicID
  FROM app.Mechanics
 WHERE Email = 'mehmet@servis.com';

IF @MechanicID IS NULL
BEGIN
    INSERT INTO app.Mechanics(FullName,Email,Phone,HireDate,Active)
    VALUES('Mehmet Usta','mehmet@servis.com','05559876543','2020-01-15',1);
    SET @MechanicID = SCOPE_IDENTITY();
END

-- 7) Insert Maintenance Types
SELECT @MaintID1 = MaintenanceTypeID
  FROM app.MaintenanceTypes
 WHERE TypeName = 'Yağ Değişimi';

IF @MaintID1 IS NULL
BEGIN
    INSERT INTO app.MaintenanceTypes(TypeName,BaseCost)
    VALUES('Yağ Değişimi',200);
    SET @MaintID1 = SCOPE_IDENTITY();
END

SELECT @MaintID2 = MaintenanceTypeID
  FROM app.MaintenanceTypes
 WHERE TypeName = 'Fren Bakımı';

IF @MaintID2 IS NULL
BEGIN
    INSERT INTO app.MaintenanceTypes(TypeName,BaseCost)
    VALUES('Fren Bakımı',350);
    SET @MaintID2 = SCOPE_IDENTITY();
END

-- 8) Insert Service Request
SELECT @RequestID = RequestID
  FROM app.ServiceRequests
 WHERE VehicleID = @VehicleID
   AND MaintenanceTypeID = @MaintID1;

IF @RequestID IS NULL
BEGIN
    INSERT INTO app.ServiceRequests(VehicleID,MaintenanceTypeID,RequestDate,Notes,Status)
    VALUES(@VehicleID,@MaintID1,SYSUTCDATETIME(),'Periyodik bakım','New');
    SET @RequestID = SCOPE_IDENTITY();
END

-- 9) Insert Service Order
SELECT @OrderID = OrderID
  FROM app.ServiceOrders
 WHERE RequestID = @RequestID
   AND MechanicID = @MechanicID;

IF @OrderID IS NULL
BEGIN
    INSERT INTO app.ServiceOrders(RequestID,MechanicID,OrderDate,TotalCost)
    VALUES(@RequestID,@MechanicID,SYSUTCDATETIME(),0);
    SET @OrderID = SCOPE_IDENTITY();
END

-- 10) Insert Parts & Inventory
SELECT @PartID = PartID
  FROM app.Parts
 WHERE PartName = 'Motor Yağı';

IF @PartID IS NULL
BEGIN
    INSERT INTO app.Parts(PartName,Manufacturer,UnitCost,CreatedAt)
    VALUES('Motor Yağı','Castrol',50,SYSUTCDATETIME());
    SET @PartID = SCOPE_IDENTITY();
END

IF NOT EXISTS (
    SELECT 1 FROM app.Inventory
     WHERE PartID = @PartID
)
    INSERT INTO app.Inventory(PartID,QuantityOnHand,ReorderLevel)
    VALUES(@PartID,20,5);

-- 11) Add Part to Order
IF NOT EXISTS (
    SELECT 1 FROM app.ServiceOrderParts
     WHERE OrderID = @OrderID
       AND PartID  = @PartID
)
    INSERT INTO app.ServiceOrderParts(OrderID,PartID,Quantity,UnitPrice)
    VALUES(@OrderID,@PartID,4,50);

-- 12) Create Invoice
SELECT @InvoiceID = InvoiceID
  FROM app.Invoices
 WHERE OrderID = @OrderID;

IF @InvoiceID IS NULL
BEGIN
    DECLARE @sub DECIMAL(10,2) = (
        SELECT TotalCost FROM app.ServiceOrders WHERE OrderID = @OrderID
    );
    INSERT INTO app.Invoices(OrderID,InvoiceDate,Subtotal,Tax)
    VALUES(@OrderID,SYSUTCDATETIME(),@sub,@sub * 0.18);
    SET @InvoiceID = SCOPE_IDENTITY();
END

-- 13) Record Payment
IF NOT EXISTS (
    SELECT 1 FROM app.Payments
     WHERE InvoiceID = @InvoiceID
)
    INSERT INTO app.Payments(InvoiceID,PaidDate,Amount,Method,EncryptedCC)
    VALUES(
        @InvoiceID,
        SYSUTCDATETIME(),
        (SELECT Total FROM app.Invoices WHERE InvoiceID = @InvoiceID),
        'Kredi Kartı',
        NULL
    );

-- 14) Re-enable Row-Level Security
ALTER SECURITY POLICY app.CustomerFilterPolicy  
    WITH (STATE = ON);
GO
