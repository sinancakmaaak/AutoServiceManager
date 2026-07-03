USE VehicleMaintenance;
GO

-- Backend'in ihtiyaç duyduğu eksik procedure'ları ekle

-- 1. sp_ListVehicles - Tüm araçları listele
CREATE OR ALTER PROCEDURE app.sp_ListVehicles
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        v.VehicleID,
        v.CustomerID,
        v.VIN,
        v.PlateNumber,
        v.ModelID,
        v.Year,
        v.Mileage,
        v.CreatedAt
    FROM app.Vehicles v
    ORDER BY v.CreatedAt DESC;
END;
GO

-- 2. sp_GetVehicleById - ID'ye göre araç getir
CREATE OR ALTER PROCEDURE app.sp_GetVehicleById
    @VehicleID INT
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        v.VehicleID,
        v.CustomerID,
        v.VIN,
        v.PlateNumber,
        v.ModelID,
        v.Year,
        v.Mileage,
        v.CreatedAt
    FROM app.Vehicles v
    WHERE v.VehicleID = @VehicleID;
END;
GO

-- 3. sp_ListMaintenanceTypes - Tüm bakım türlerini listele
CREATE OR ALTER PROCEDURE app.sp_ListMaintenanceTypes
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        MaintenanceTypeID,
        TypeName,
        BaseCost
    FROM app.MaintenanceTypes
    ORDER BY TypeName;
END;
GO

-- 4. sp_GetMaintenanceTypeById - ID'ye göre bakım türü getir
CREATE OR ALTER PROCEDURE app.sp_GetMaintenanceTypeById
    @MaintenanceTypeID INT
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        MaintenanceTypeID,
        TypeName,
        BaseCost
    FROM app.MaintenanceTypes
    WHERE MaintenanceTypeID = @MaintenanceTypeID;
END;
GO

-- 5. sp_AddMaintenanceType - Yeni bakım türü ekle
CREATE OR ALTER PROCEDURE app.sp_AddMaintenanceType
    @TypeName NVARCHAR(100),
    @BaseCost DECIMAL(10,2)
AS
BEGIN
    SET NOCOUNT ON;
    
    INSERT INTO app.MaintenanceTypes (TypeName, BaseCost)
    VALUES (@TypeName, @BaseCost);
    
    SELECT SCOPE_IDENTITY() AS NewMaintenanceTypeID;
END;
GO

PRINT 'Eksik list ve get procedure''ları başarıyla oluşturuldu!'; 