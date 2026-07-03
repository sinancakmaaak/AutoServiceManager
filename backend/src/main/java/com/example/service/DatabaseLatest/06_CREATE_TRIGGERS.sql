USE [VehicleMaintenance];
GO

-- 1. Log Customer INSERT
CREATE OR ALTER TRIGGER app.trg_Customers_InsertLog
ON app.Customers
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO app.Logs(TableName,ActionType,RecordID,PerformedAt,Details)
    SELECT 
        'Customers', 
        'INSERT', 
        i.CustomerID, 
        SYSUTCDATETIME(),
        'Yeni müşteri: ' + i.FullName
    FROM inserted i;
END;
GO

-- 2. Log Vehicle UPDATE (Mileage changes)
CREATE OR ALTER TRIGGER app.trg_Vehicles_UpdateLog
ON app.Vehicles
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO app.Logs(TableName,ActionType,RecordID,PerformedAt,Details)
    SELECT 
        'Vehicles', 
        'UPDATE', 
        i.VehicleID, 
        SYSUTCDATETIME(),
        'Mileage: ' + CONVERT(NVARCHAR(20), d.Mileage) 
        + '→' + CONVERT(NVARCHAR(20), i.Mileage)
    FROM deleted d
    JOIN inserted i ON d.VehicleID = i.VehicleID
    WHERE d.Mileage <> i.Mileage;
END;
GO

-- 3. Log ServiceOrders UPDATE (TotalCost changes)
CREATE OR ALTER TRIGGER app.trg_ServiceOrders_UpdateLog
ON app.ServiceOrders
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO app.Logs(TableName,ActionType,RecordID,PerformedAt,Details)
    SELECT 
        'ServiceOrders',
        'UPDATE',
        i.OrderID,
        SYSUTCDATETIME(),
        'TotalCost=' + CONVERT(NVARCHAR(20), i.TotalCost)
    FROM inserted i
    WHERE EXISTS (
        SELECT 1 FROM deleted d 
        WHERE d.OrderID = i.OrderID AND d.TotalCost <> i.TotalCost
    );
END;
GO

-- 4. Log ServiceOrderParts INSERT
CREATE OR ALTER TRIGGER app.trg_SOParts_InsertLog
ON app.ServiceOrderParts
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO app.Logs(TableName,ActionType,RecordID,PerformedAt,Details)
    SELECT 
        'ServiceOrderParts',
        'INSERT',
        i.SOPartID,
        SYSUTCDATETIME(),
        'PartID=' + CONVERT(NVARCHAR(10), i.PartID)
    FROM inserted i;
END;
GO

-- 5. Log Inventory UPDATE (QuantityOnHand changes)
CREATE OR ALTER TRIGGER app.trg_Inventory_UpdateLog
ON app.Inventory
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO app.Logs(TableName,ActionType,RecordID,PerformedAt,Details)
    SELECT 
        'Inventory',
        'UPDATE',
        i.InventoryID,
        SYSUTCDATETIME(),
        'Qty ' + CONVERT(NVARCHAR(10), d.QuantityOnHand)
        + '→' + CONVERT(NVARCHAR(10), i.QuantityOnHand)
    FROM deleted d
    JOIN inserted i ON d.InventoryID = i.InventoryID
    WHERE d.QuantityOnHand <> i.QuantityOnHand;
END;
GO

-- 6. Log Appointments DELETE
CREATE OR ALTER TRIGGER app.trg_Appointments_DeleteLog
ON app.Appointments
AFTER DELETE
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO app.Logs(TableName,ActionType,RecordID,PerformedAt,Details)
    SELECT 
        'Appointments',
        'DELETE',
        d.AppointmentID,
        SYSUTCDATETIME(),
        'Randevu silindi'
    FROM deleted d;
END;
GO

-- 7. Log Invoices INSERT
CREATE OR ALTER TRIGGER app.trg_Invoices_InsertLog
ON app.Invoices
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO app.Logs(TableName,ActionType,RecordID,PerformedAt,Details)
    SELECT 
        'Invoices',
        'INSERT',
        i.InvoiceID,
        SYSUTCDATETIME(),
        'Fatura: ' + CONVERT(NVARCHAR(20), i.Total)
    FROM inserted i;
END;
GO

-- 8. Log Payments INSERT
CREATE OR ALTER TRIGGER app.trg_Payments_InsertLog
ON app.Payments
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO app.Logs(TableName,ActionType,RecordID,PerformedAt,Details)
    SELECT 
        'Payments',
        'INSERT',
        i.PaymentID,
        SYSUTCDATETIME(),
        'Ödeme: ' + CONVERT(NVARCHAR(20), i.Amount)
    FROM inserted i;
END;
GO

-- 9. Log Parts INSERT
CREATE OR ALTER TRIGGER app.trg_Parts_InsertLog
ON app.Parts
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO app.Logs(TableName,ActionType,RecordID,PerformedAt,Details)
    SELECT 
        'Parts',
        'INSERT',
        i.PartID,
        SYSUTCDATETIME(),
        'Parça eklendi: ' + i.PartName
    FROM inserted i;
END;
GO

-- 10. Log WorkNotes INSERT
CREATE OR ALTER TRIGGER app.trg_WorkNotes_InsertLog
ON app.WorkNotes
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO app.Logs(TableName,ActionType,RecordID,PerformedAt,Details)
    SELECT 
        'WorkNotes',
        'INSERT',
        i.NoteID,
        SYSUTCDATETIME(),
        'Not kaydedildi'
    FROM inserted i;
END;
GO
