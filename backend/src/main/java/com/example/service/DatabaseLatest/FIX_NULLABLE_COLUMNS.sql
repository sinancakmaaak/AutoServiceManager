USE [VehicleMaintenance];
GO

-- Mevcut tabloları NULL kabul edecek şekilde güncelle

-- 1. Customers tablosunu güncelle
ALTER TABLE app.Customers 
ALTER COLUMN CreatedAt DATETIME2 NULL;
GO

-- 2. Vehicles tablosunu güncelle  
ALTER TABLE app.Vehicles
ALTER COLUMN CreatedAt DATETIME2 NULL;
GO

-- 3. ServiceRequests tablosunu güncelle
ALTER TABLE app.ServiceRequests
ALTER COLUMN RequestDate DATETIME2 NULL;
GO

-- 4. ServiceOrders tablosunu güncelle
ALTER TABLE app.ServiceOrders
ALTER COLUMN OrderDate DATETIME2 NULL;
GO

-- 5. Parts tablosunu güncelle
ALTER TABLE app.Parts
ALTER COLUMN CreatedAt DATETIME2 NULL;
GO

-- 6. Invoices tablosunu güncelle
ALTER TABLE app.Invoices
ALTER COLUMN InvoiceDate DATETIME2 NULL;
GO

-- 7. Payments tablosunu güncelle
ALTER TABLE app.Payments
ALTER COLUMN PaidDate DATETIME2 NULL;
GO

-- 8. WorkNotes tablosunu güncelle
ALTER TABLE app.WorkNotes
ALTER COLUMN CreatedAt DATETIME2 NULL;
GO

-- 9. Logs tablosunu güncelle
ALTER TABLE app.Logs
ALTER COLUMN PerformedAt DATETIME2 NULL;
GO

PRINT 'Tüm DATETIME2 column''ları NULL kabul edecek şekilde güncellendi!'; 