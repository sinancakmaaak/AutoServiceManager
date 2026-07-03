USE [VehicleMaintenance];
GO

-- 1. Vehicles: VIN için unique nonclustered index
IF NOT EXISTS (
    SELECT 1 FROM sys.indexes 
    WHERE name = N'IX_Vehicles_VIN' 
      AND object_id = OBJECT_ID(N'app.Vehicles')
)
    CREATE UNIQUE NONCLUSTERED INDEX IX_Vehicles_VIN
        ON app.Vehicles(VIN);
GO

-- 2. ServiceOrders: OrderDate + MechanicID
IF NOT EXISTS (
    SELECT 1 FROM sys.indexes 
    WHERE name = N'IX_Orders_Date_Mech' 
      AND object_id = OBJECT_ID(N'app.ServiceOrders')
)
    CREATE NONCLUSTERED INDEX IX_Orders_Date_Mech
        ON app.ServiceOrders(OrderDate, MechanicID);
GO

-- 3. ServiceRequests: Status
IF NOT EXISTS (
    SELECT 1 FROM sys.indexes 
    WHERE name = N'IX_Requests_Status' 
      AND object_id = OBJECT_ID(N'app.ServiceRequests')
)
    CREATE NONCLUSTERED INDEX IX_Requests_Status
        ON app.ServiceRequests(Status);
GO

-- 4. Inventory: ReorderLevel
IF NOT EXISTS (
    SELECT 1 FROM sys.indexes 
    WHERE name = N'IX_Inventory_Reorder' 
      AND object_id = OBJECT_ID(N'app.Inventory')
)
    CREATE NONCLUSTERED INDEX IX_Inventory_Reorder
        ON app.Inventory(ReorderLevel);
GO

-- 5. Appointments: ScheduledFor
IF NOT EXISTS (
    SELECT 1 FROM sys.indexes 
    WHERE name = N'IX_Appointments_Scheduled' 
      AND object_id = OBJECT_ID(N'app.Appointments')
)
    CREATE NONCLUSTERED INDEX IX_Appointments_Scheduled
        ON app.Appointments(ScheduledFor);
GO

-- 6. Invoices: InvoiceDate
IF NOT EXISTS (
    SELECT 1 FROM sys.indexes 
    WHERE name = N'IX_Invoices_Date' 
      AND object_id = OBJECT_ID(N'app.Invoices')
)
    CREATE NONCLUSTERED INDEX IX_Invoices_Date
        ON app.Invoices(InvoiceDate);
GO

-- 7. Payments: PaidDate
IF NOT EXISTS (
    SELECT 1 FROM sys.indexes 
    WHERE name = N'IX_Payments_Date' 
      AND object_id = OBJECT_ID(N'app.Payments')
)
    CREATE NONCLUSTERED INDEX IX_Payments_Date
        ON app.Payments(PaidDate);
GO

-- 8. WorkNotes: OrderID
IF NOT EXISTS (
    SELECT 1 FROM sys.indexes 
    WHERE name = N'IX_WorkNotes_Order' 
      AND object_id = OBJECT_ID(N'app.WorkNotes')
)
    CREATE NONCLUSTERED INDEX IX_WorkNotes_Order
        ON app.WorkNotes(OrderID);
GO
