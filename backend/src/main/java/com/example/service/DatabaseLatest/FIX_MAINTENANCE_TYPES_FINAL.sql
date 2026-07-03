-- FIX_MAINTENANCE_TYPES_FINAL.sql
-- Bakım türlerini doğru Türkçe karakterlerle düzelt

USE VehicleMaintenance;
GO

-- Önce mevcut verileri temizle
DELETE FROM app.MaintenanceTypes;

-- Doğru Türkçe karakterlerle yeniden ekle
INSERT INTO app.MaintenanceTypes (TypeName, BaseCost) VALUES
('Yağ Değişimi', 200.00),
('Fren Bakımı', 350.00),
('Genel Bakım', 150.00),
('Klima Bakımı', 120.00),
('Lastik Değişimi', 400.00),
('Akü Değişimi', 300.00),
('Motor Arızası', 500.00),
('Amortisör Bakımı', 250.00),
('Egzoz Sistemi', 180.00);

-- Kontrol et
SELECT MaintenanceTypeID, TypeName, BaseCost 
FROM app.MaintenanceTypes 
ORDER BY MaintenanceTypeID;

PRINT 'Bakım türleri doğru karakterlerle güncellendi!'; 