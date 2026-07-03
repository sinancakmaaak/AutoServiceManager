-- CHECK_ALL_TEXT_DATA.sql
-- Türkçe karakter içerebilecek tüm text verilerini kontrol et

USE VehicleMaintenance;
GO

PRINT '=== CUSTOMERS ===';
SELECT TOP 3 CustomerID, FullName, Email FROM app.Customers;

PRINT '=== MECHANICS ===';
SELECT TOP 3 MechanicID, FullName, Email FROM app.Mechanics;

PRINT '=== ROLES ===';
SELECT RoleID, RoleName FROM app.Roles;

PRINT '=== USERS ===';
SELECT TOP 3 UserID, Username FROM app.Users;

PRINT '=== VEHICLE MODELS ===';
SELECT TOP 5 ModelID, Brand, ModelName FROM app.VehicleModels;

PRINT '=== MAINTENANCE TYPES ===';
SELECT MaintenanceTypeID, TypeName, BaseCost FROM app.MaintenanceTypes;

PRINT '=== PARTS ===';
SELECT TOP 5 PartID, PartName, Manufacturer FROM app.Parts;

PRINT 'Tüm text verileri kontrol edildi!'; 