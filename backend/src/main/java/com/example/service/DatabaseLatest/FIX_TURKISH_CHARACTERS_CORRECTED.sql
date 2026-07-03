-- FIX_TURKISH_CHARACTERS_CORRECTED.sql
-- Türkçe karakter sorunlarını düzelt (duplicate olmadan)

USE VehicleMaintenance;
GO

-- Bozuk Türkçe karakterleri düzelt
UPDATE app.MaintenanceTypes 
SET TypeName = 'Genel Bakım'
WHERE MaintenanceTypeID = 3;

UPDATE app.MaintenanceTypes 
SET TypeName = 'Yağ Değişimi (Ekonomik)'
WHERE MaintenanceTypeID = 4;

UPDATE app.MaintenanceTypes 
SET TypeName = 'Fren Bakımı (Kapsamlı)'
WHERE MaintenanceTypeID = 5;

UPDATE app.MaintenanceTypes 
SET TypeName = 'Lastik Değişimi'
WHERE MaintenanceTypeID = 6;

UPDATE app.MaintenanceTypes 
SET TypeName = 'Akü Değişimi'
WHERE MaintenanceTypeID = 7;

UPDATE app.MaintenanceTypes 
SET TypeName = 'Klima Bakımı'
WHERE MaintenanceTypeID = 8;

UPDATE app.MaintenanceTypes 
SET TypeName = 'Motor Arızası'
WHERE MaintenanceTypeID = 9;

-- Kontrol et
SELECT MaintenanceTypeID, TypeName, BaseCost 
FROM app.MaintenanceTypes 
ORDER BY MaintenanceTypeID;

PRINT 'Türkçe karakterler düzeltildi!'; 