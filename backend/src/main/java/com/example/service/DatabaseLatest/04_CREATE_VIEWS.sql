USE [VehicleMaintenance];
GO

-- 1. CustomerVehicles
IF OBJECT_ID(N'app.vw_CustomerVehicles','V') IS NULL
EXEC('
CREATE VIEW app.vw_CustomerVehicles AS
SELECT c.CustomerID, c.FullName, v.VehicleID, v.VIN, v.PlateNumber, v.Year
FROM app.Customers c
JOIN app.Vehicles v ON c.CustomerID = v.CustomerID;
');
GO

-- 2. ServiceHistory
IF OBJECT_ID(N'app.vw_ServiceHistory','V') IS NULL
EXEC('
CREATE VIEW app.vw_ServiceHistory AS
SELECT o.OrderID, r.RequestDate, o.OrderDate, m.FullName AS Mechanic
FROM app.ServiceOrders o
JOIN app.ServiceRequests r ON o.RequestID = r.RequestID
JOIN app.Mechanics m      ON o.MechanicID = m.MechanicID;
');
GO

-- 3. UpcomingAppointments
IF OBJECT_ID(N'app.vw_UpcomingAppointments','V') IS NULL
EXEC('
CREATE VIEW app.vw_UpcomingAppointments AS
SELECT a.AppointmentID, a.ScheduledFor, m.FullName AS Mechanic, c.FullName AS Customer
FROM app.Appointments a
JOIN app.ServiceRequests r ON a.RequestID = r.RequestID
JOIN app.Vehicles v       ON r.VehicleID   = v.VehicleID
JOIN app.Customers c      ON v.CustomerID  = c.CustomerID
JOIN app.Mechanics m      ON a.MechanicID  = m.MechanicID
WHERE a.ScheduledFor > SYSUTCDATETIME();
');
GO

-- 4. PendingRequests
IF OBJECT_ID(N'app.vw_PendingRequests','V') IS NULL
EXEC('
CREATE VIEW app.vw_PendingRequests AS
SELECT *
FROM app.ServiceRequests
WHERE Status = ''New'';
');
GO

-- 5. MechanicWorkload
IF OBJECT_ID(N'app.vw_MechanicWorkload','V') IS NULL
EXEC('
CREATE VIEW app.vw_MechanicWorkload AS
SELECT MechanicID, COUNT(*) AS ActiveOrders
FROM app.ServiceOrders
WHERE TotalCost > 0
GROUP BY MechanicID;
');
GO

-- 6. PartsInventory
IF OBJECT_ID(N'app.vw_PartsInventory','V') IS NULL
EXEC('
CREATE VIEW app.vw_PartsInventory AS
SELECT p.PartID, p.PartName, i.QuantityOnHand
FROM app.Parts p
JOIN app.Inventory i ON p.PartID = i.PartID;
');
GO

-- 7. OutOfStockParts
IF OBJECT_ID(N'app.vw_OutOfStockParts','V') IS NULL
EXEC('
CREATE VIEW app.vw_OutOfStockParts AS
SELECT p.PartID, p.PartName, i.QuantityOnHand
FROM app.Parts p
JOIN app.Inventory i ON p.PartID = i.PartID
WHERE i.QuantityOnHand <= i.ReorderLevel;
');
GO

-- 8. RevenueByMonth
IF OBJECT_ID(N'app.vw_RevenueByMonth','V') IS NULL
EXEC('
CREATE VIEW app.vw_RevenueByMonth AS
SELECT YEAR(InvoiceDate) AS [Year], MONTH(InvoiceDate) AS [Month], SUM(Total) AS Revenue
FROM app.Invoices
GROUP BY YEAR(InvoiceDate), MONTH(InvoiceDate);
');
GO

-- 9. CostByServiceType
IF OBJECT_ID(N'app.vw_CostByServiceType','V') IS NULL
EXEC('
CREATE VIEW app.vw_CostByServiceType AS
SELECT t.TypeName, SUM(o.TotalCost) AS TotalCost
FROM app.ServiceOrders o
JOIN app.ServiceRequests r ON o.RequestID = r.RequestID
JOIN app.MaintenanceTypes t ON r.MaintenanceTypeID = t.MaintenanceTypeID
GROUP BY t.TypeName;
');
GO

-- 10. UserRoles
IF OBJECT_ID(N'app.vw_UserRoles','V') IS NULL
EXEC('
CREATE VIEW app.vw_UserRoles AS
SELECT u.Username, r.RoleName
FROM app.Users u
JOIN app.UserRoles ur ON u.UserID = ur.UserID
JOIN app.Roles r      ON ur.RoleID = r.RoleID;
');
GO
