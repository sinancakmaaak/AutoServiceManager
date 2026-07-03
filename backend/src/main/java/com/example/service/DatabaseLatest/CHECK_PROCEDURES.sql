USE VehicleMaintenance;
GO

PRINT '=== STORED PROCEDURE KONTROL RAPORU ===';
PRINT '';

-- 1. Tüm schema'ları listele
PRINT '1. Mevcut Schema''lar:';
SELECT name as SchemaName FROM sys.schemas WHERE name IN ('dbo', 'app') ORDER BY name;
PRINT '';

-- 2. Tüm stored procedure'ları listele
PRINT '2. Tüm Stored Procedure''lar:';
SELECT 
    SCHEMA_NAME(schema_id) as SchemaName,
    name as ProcedureName,
    create_date as CreatedDate,
    modify_date as ModifiedDate
FROM sys.procedures 
ORDER BY SCHEMA_NAME(schema_id), name;
PRINT '';

-- 3. app schema'sındaki procedure'ları listele
PRINT '3. app Schema''sındaki Procedure''lar:';
SELECT 
    name as ProcedureName,
    create_date as CreatedDate
FROM sys.procedures 
WHERE schema_id = SCHEMA_ID('app')
ORDER BY name;
PRINT '';

-- 4. İhtiyaç duyduğumuz specific procedure'ları kontrol et
PRINT '4. İhtiyaç Duyulan Procedure''ların Varlık Kontrolü:';

-- Vehicle procedures
IF EXISTS (SELECT 1 FROM sys.procedures WHERE schema_id = SCHEMA_ID('app') AND name = 'sp_AddVehicle')
    PRINT '✓ app.sp_AddVehicle - MEVCUT'
ELSE
    PRINT '✗ app.sp_AddVehicle - EKSİK';

IF EXISTS (SELECT 1 FROM sys.procedures WHERE schema_id = SCHEMA_ID('app') AND name = 'sp_GetVehicleById')
    PRINT '✓ app.sp_GetVehicleById - MEVCUT'
ELSE
    PRINT '✗ app.sp_GetVehicleById - EKSİK';

IF EXISTS (SELECT 1 FROM sys.procedures WHERE schema_id = SCHEMA_ID('app') AND name = 'sp_ListVehicles')
    PRINT '✓ app.sp_ListVehicles - MEVCUT'
ELSE
    PRINT '✗ app.sp_ListVehicles - EKSİK';

-- MaintenanceType procedures
IF EXISTS (SELECT 1 FROM sys.procedures WHERE schema_id = SCHEMA_ID('app') AND name = 'sp_AddMaintenanceType')
    PRINT '✓ app.sp_AddMaintenanceType - MEVCUT'
ELSE
    PRINT '✗ app.sp_AddMaintenanceType - EKSİK';

IF EXISTS (SELECT 1 FROM sys.procedures WHERE schema_id = SCHEMA_ID('app') AND name = 'sp_GetMaintenanceTypeById')
    PRINT '✓ app.sp_GetMaintenanceTypeById - MEVCUT'
ELSE
    PRINT '✗ app.sp_GetMaintenanceTypeById - EKSİK';

IF EXISTS (SELECT 1 FROM sys.procedures WHERE schema_id = SCHEMA_ID('app') AND name = 'sp_ListMaintenanceTypes')
    PRINT '✓ app.sp_ListMaintenanceTypes - MEVCUT'
ELSE
    PRINT '✗ app.sp_ListMaintenanceTypes - EKSİK';

PRINT '';

-- 5. Procedure'ların detaylarını göster (varsa)
PRINT '5. Mevcut Procedure''ların Detayları:';
SELECT 
    SCHEMA_NAME(p.schema_id) + '.' + p.name as FullProcedureName,
    p.create_date,
    p.modify_date,
    CASE 
        WHEN p.name LIKE '%Vehicle%' THEN 'Vehicle İşlemleri'
        WHEN p.name LIKE '%Maintenance%' THEN 'Bakım Türü İşlemleri'
        WHEN p.name LIKE '%Register%' THEN 'Kullanıcı Kayıt İşlemleri'
        ELSE 'Diğer'
    END as Category
FROM sys.procedures p
WHERE p.schema_id = SCHEMA_ID('app') OR p.name LIKE '%sp_%'
ORDER BY Category, p.name;

PRINT '';
PRINT '=== KONTROL RAPORU TAMAMLANDI ===';

-- 6. Test için basit bir procedure çağırma (varsa)
PRINT '';
PRINT '6. Test Çağrıları:';
BEGIN TRY
    PRINT 'MaintenanceTypes tablosundaki kayıt sayısı:';
    SELECT COUNT(*) as MaintenanceTypeCount FROM app.MaintenanceTypes;
    
    PRINT 'Vehicles tablosundaki kayıt sayısı:';
    SELECT COUNT(*) as VehicleCount FROM app.Vehicles;
END TRY
BEGIN CATCH
    PRINT 'Tablo erişiminde hata: ' + ERROR_MESSAGE();
END CATCH 