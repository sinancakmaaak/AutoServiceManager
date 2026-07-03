-- FIX_ALL_TURKISH_CHARS.sql
-- Tüm tablolardaki Türkçe karakter sorunlarını düzelt

USE VehicleMaintenance;
GO

-- Parts tablosunu düzelt
UPDATE app.Parts SET PartName = 'Fren Balata Takımı' WHERE PartID = 3;
UPDATE app.Parts SET PartName = 'Amortisör' WHERE PartID = 6;
UPDATE app.Parts SET PartName = 'Akü' WHERE PartID = 8;
UPDATE app.Parts SET PartName = 'Klima Filtresi' WHERE PartID = 13;

-- MaintenanceTypes tablosunu tekrar düzelt (emin olmak için)
UPDATE app.MaintenanceTypes SET TypeName = 'Yağ Değişimi' WHERE MaintenanceTypeID = 1;
UPDATE app.MaintenanceTypes SET TypeName = 'Fren Bakımı' WHERE MaintenanceTypeID = 2;
UPDATE app.MaintenanceTypes SET TypeName = 'Genel Bakım' WHERE MaintenanceTypeID = 3;
UPDATE app.MaintenanceTypes SET TypeName = 'Klima Bakımı' WHERE MaintenanceTypeID = 4;
UPDATE app.MaintenanceTypes SET TypeName = 'Lastik Değişimi' WHERE MaintenanceTypeID = 5;
UPDATE app.MaintenanceTypes SET TypeName = 'Akü Değişimi' WHERE MaintenanceTypeID = 6;
UPDATE app.MaintenanceTypes SET TypeName = 'Motor Arızası' WHERE MaintenanceTypeID = 7;
UPDATE app.MaintenanceTypes SET TypeName = 'Amortisör Bakımı' WHERE MaintenanceTypeID = 8;
UPDATE app.MaintenanceTypes SET TypeName = 'Egzoz Sistemi' WHERE MaintenanceTypeID = 9;

-- Kontrol et
PRINT '=== MAINTENANCE TYPES ===';
SELECT MaintenanceTypeID, TypeName, BaseCost FROM app.MaintenanceTypes ORDER BY MaintenanceTypeID;

PRINT '=== PARTS ===';
SELECT PartID, PartName, Manufacturer FROM app.Parts ORDER BY PartID;

PRINT 'Tüm Türkçe karakterler düzeltildi!'; 