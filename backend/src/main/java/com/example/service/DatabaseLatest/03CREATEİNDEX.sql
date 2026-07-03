USE [VehicleMaintenance];
GO

-- 1. Vehicles: VIN için unique nonclustered index
CREATE UNIQUE NONCLUSTERED INDEX IX_Vehicles_VIN
    ON app.Vehicles(VIN);
GO

-- 2. ServiceOrders: OrderDate + MechanicID
CREATE NONCLUSTERED INDEX IX_Orders_Date_Mech
    ON app.ServiceOrders(OrderDate, MechanicID);
GO

-- 3. ServiceRequests: Status
CREATE NONCLUSTERED INDEX IX_Requests_Status
    ON app.ServiceRequests(Status);
GO

-- 4. Inventory: ReorderLevel
CREATE NONCLUSTERED INDEX IX_Inventory_Reorder
    ON app.Inventory(ReorderLevel);
GO

-- 5. Appointments: ScheduledFor
CREATE NONCLUSTERED INDEX IX_Appointments_Scheduled
    ON app.Appointments(ScheduledFor);
GO

-- 6. Invoices: InvoiceDate
CREATE NONCLUSTERED INDEX IX_Invoices_Date
    ON app.Invoices(InvoiceDate);
GO

-- 7. Payments: PaidDate
CREATE NONCLUSTERED INDEX IX_Payments_Date
    ON app.Payments(PaidDate);
GO

-- 8. WorkNotes: OrderID
CREATE NONCLUSTERED INDEX IX_WorkNotes_Order
    ON app.WorkNotes(OrderID);
GO
