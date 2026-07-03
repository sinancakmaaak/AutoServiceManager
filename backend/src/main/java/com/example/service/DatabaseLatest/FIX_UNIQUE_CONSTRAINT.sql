-- FIX_UNIQUE_CONSTRAINT.sql
-- Unique constraint'i kaldır, verileri güncelle

USE VehicleMaintenance;
GO

-- Unique constraint'i kaldır
ALTER TABLE app.MaintenanceTypes 
DROP CONSTRAINT UQ__Maintena__D4E7DFA8409FE648;

-- Verileri güncelle
UPDATE app.MaintenanceTypes SET TypeName = 'Yağ Değişimi', BaseCost = 200.00 WHERE MaintenanceTypeID = 1;
UPDATE app.MaintenanceTypes SET TypeName = 'Fren Bakımı', BaseCost = 350.00 WHERE MaintenanceTypeID = 2;
UPDATE app.MaintenanceTypes SET TypeName = 'Genel Bakım', BaseCost = 150.00 WHERE MaintenanceTypeID = 3;
UPDATE app.MaintenanceTypes SET TypeName = 'Klima Bakımı', BaseCost = 120.00 WHERE MaintenanceTypeID = 4;
UPDATE app.MaintenanceTypes SET TypeName = 'Lastik Değişimi', BaseCost = 400.00 WHERE MaintenanceTypeID = 5;
UPDATE app.MaintenanceTypes SET TypeName = 'Akü Değişimi', BaseCost = 300.00 WHERE MaintenanceTypeID = 6;
UPDATE app.MaintenanceTypes SET TypeName = 'Motor Arızası', BaseCost = 500.00 WHERE MaintenanceTypeID = 7;
UPDATE app.MaintenanceTypes SET TypeName = 'Amortisör Bakımı', BaseCost = 250.00 WHERE MaintenanceTypeID = 8;
UPDATE app.MaintenanceTypes SET TypeName = 'Egzoz Sistemi', BaseCost = 180.00 WHERE MaintenanceTypeID = 9;

-- Unique constraint'i tekrar ekle (opsiyonel)
-- ALTER TABLE app.MaintenanceTypes 
-- ADD CONSTRAINT UQ_MaintenanceTypes_TypeName UNIQUE (TypeName);

-- Kontrol et
SELECT MaintenanceTypeID, TypeName, BaseCost 
FROM app.MaintenanceTypes 
ORDER BY MaintenanceTypeID;

PRINT 'Bakım türleri başarıyla güncellendi!'; 