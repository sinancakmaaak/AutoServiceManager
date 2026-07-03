USE VehicleMaintenance;
GO

-- Update maintenance types with proper Turkish characters
UPDATE app.MaintenanceTypes SET TypeName = 'Yag Degisimi', BaseCost = 201.00 WHERE MaintenanceTypeID = 1;
UPDATE app.MaintenanceTypes SET TypeName = 'Fren Bakimi', BaseCost = 350.00 WHERE MaintenanceTypeID = 2;
UPDATE app.MaintenanceTypes SET TypeName = 'Genel Bakim', BaseCost = 150.00 WHERE MaintenanceTypeID = 3;
UPDATE app.MaintenanceTypes SET TypeName = 'Klima Bakimi', BaseCost = 120.00 WHERE MaintenanceTypeID = 4;
UPDATE app.MaintenanceTypes SET TypeName = 'Lastik Degisimi', BaseCost = 400.00 WHERE MaintenanceTypeID = 5;
UPDATE app.MaintenanceTypes SET TypeName = 'Aku Degisimi', BaseCost = 300.00 WHERE MaintenanceTypeID = 6;
UPDATE app.MaintenanceTypes SET TypeName = 'Motor Arizasi', BaseCost = 500.00 WHERE MaintenanceTypeID = 7;
UPDATE app.MaintenanceTypes SET TypeName = 'Amortisör Bakimi', BaseCost = 250.00 WHERE MaintenanceTypeID = 8;
UPDATE app.MaintenanceTypes SET TypeName = 'Egzoz Sistemi', BaseCost = 180.00 WHERE MaintenanceTypeID = 9;

-- Verify the updates
SELECT MaintenanceTypeID, TypeName, BaseCost 
FROM app.MaintenanceTypes 
ORDER BY MaintenanceTypeID;

PRINT 'Maintenance types updated with Turkish characters (without special characters)!'; 