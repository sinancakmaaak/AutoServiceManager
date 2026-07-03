-- FIX_NVARCHAR_PROPERLY.sql
-- NVARCHAR sütunlarına doğru şekilde Türkçe karakter kaydet

USE VehicleMaintenance;
GO

-- MaintenanceTypes tablosunu N prefix ile düzelt
UPDATE app.MaintenanceTypes SET TypeName = N'Yağ Değişimi' WHERE MaintenanceTypeID = 1;
UPDATE app.MaintenanceTypes SET TypeName = N'Fren Bakımı' WHERE MaintenanceTypeID = 2;
UPDATE app.MaintenanceTypes SET TypeName = N'Genel Bakım' WHERE MaintenanceTypeID = 3;
UPDATE app.MaintenanceTypes SET TypeName = N'Klima Bakımı' WHERE MaintenanceTypeID = 4;
UPDATE app.MaintenanceTypes SET TypeName = N'Lastik Değişimi' WHERE MaintenanceTypeID = 5;
UPDATE app.MaintenanceTypes SET TypeName = N'Akü Değişimi' WHERE MaintenanceTypeID = 6;
UPDATE app.MaintenanceTypes SET TypeName = N'Motor Arızası' WHERE MaintenanceTypeID = 7;
UPDATE app.MaintenanceTypes SET TypeName = N'Amortisör Bakımı' WHERE MaintenanceTypeID = 8;
UPDATE app.MaintenanceTypes SET TypeName = N'Egzoz Sistemi' WHERE MaintenanceTypeID = 9;

-- Parts tablosunu N prefix ile düzelt
UPDATE app.Parts SET PartName = N'Motor Yağı' WHERE PartID = 1;
UPDATE app.Parts SET PartName = N'Motor Yağı' WHERE PartID = 2;
UPDATE app.Parts SET PartName = N'Fren Balata Takımı' WHERE PartID = 3;
UPDATE app.Parts SET PartName = N'Hava Filtresi' WHERE PartID = 4;
UPDATE app.Parts SET PartName = N'Yağ Filtresi' WHERE PartID = 5;
UPDATE app.Parts SET PartName = N'Amortisör' WHERE PartID = 6;
UPDATE app.Parts SET PartName = N'Lastik 205/55R16' WHERE PartID = 7;
UPDATE app.Parts SET PartName = N'Akü' WHERE PartID = 8;
UPDATE app.Parts SET PartName = N'Fren Diski' WHERE PartID = 9;
UPDATE app.Parts SET PartName = N'Buji Takımı' WHERE PartID = 10;
UPDATE app.Parts SET PartName = N'Triger Kayışı' WHERE PartID = 11;
UPDATE app.Parts SET PartName = N'Radyatör' WHERE PartID = 12;
UPDATE app.Parts SET PartName = N'Klima Filtresi' WHERE PartID = 13;
UPDATE app.Parts SET PartName = N'Klima Gazı' WHERE PartID = 14;

-- Customers tablosunu N prefix ile düzelt
UPDATE app.Customers SET FullName = N'Ahmet Yılmaz' WHERE CustomerID = 1;
UPDATE app.Customers SET FullName = N'Sinan Çakmak' WHERE CustomerID = 4;
UPDATE app.Customers SET FullName = N'Test Müşteri Yeni' WHERE CustomerID = 5;

-- Mechanics tablosunu N prefix ile düzelt  
UPDATE app.Mechanics SET FullName = N'Mehmet Usta' WHERE MechanicID = 1;
UPDATE app.Mechanics SET FullName = N'Osman Mekanik' WHERE MechanicID = 2;
UPDATE app.Mechanics SET FullName = N'Hasan Usta' WHERE MechanicID = 3;

-- Kontrol et
SELECT MaintenanceTypeID, TypeName, BaseCost 
FROM app.MaintenanceTypes 
ORDER BY MaintenanceTypeID;

PRINT N'Türkçe karakterler N prefix ile düzeltildi!'; 