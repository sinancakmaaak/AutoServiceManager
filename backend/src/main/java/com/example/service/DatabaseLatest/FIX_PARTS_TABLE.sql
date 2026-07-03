-- FIX_PARTS_TABLE.sql
-- Parts tablosundaki Türkçe karakterleri düzelt

USE VehicleMaintenance;
GO

-- Parts tablosundaki bozuk verileri düzelt
UPDATE app.Parts SET PartName = 'Fren Balata Takımı' WHERE PartID = 3;

-- Diğer parçaları da kontrol edip gerekirse düzelt
UPDATE app.Parts SET PartName = 'Amortisör Takımı' WHERE PartName LIKE '%AmortisÃ¶r%';
UPDATE app.Parts SET PartName = 'Egzoz Borusu' WHERE PartName LIKE '%Egzoz%' AND PartName LIKE '%Boru%';
UPDATE app.Parts SET PartName = 'Klima Filtresi' WHERE PartName LIKE '%Klima%' AND PartName LIKE '%Filtre%';
UPDATE app.Parts SET PartName = 'Yakıt Filtresi' WHERE PartName LIKE '%YakÄ±t%';
UPDATE app.Parts SET PartName = 'Fren Diski' WHERE PartName LIKE '%Fren%' AND PartName LIKE '%Disk%';

-- Kontrol et
SELECT PartID, PartName, Manufacturer, UnitCost 
FROM app.Parts 
ORDER BY PartID;

PRINT 'Parts tablosu düzeltildi!'; 