USE VehicleMaintenance;
GO

SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;
GO

-- =============================================
-- Vehicle Stored Procedures
-- =============================================

-- sp_AddVehicle: Yeni araç ekler
CREATE PROCEDURE app.sp_AddVehicle
    @CustomerID INT,
    @ModelID INT,
    @PlateNumber NVARCHAR(20),
    @Vin CHAR(17)
AS
BEGIN
    SET NOCOUNT ON;
    
    DECLARE @VehicleID INT;
    
    INSERT INTO app.Vehicles (CustomerID, ModelID, PlateNumber, VIN, Year, Mileage)
    VALUES (@CustomerID, @ModelID, @PlateNumber, @Vin, YEAR(GETDATE()), 0);
    
    SET @VehicleID = SCOPE_IDENTITY();
    
    SELECT @VehicleID AS VehicleID;
END
GO

-- sp_GetVehicleById: ID'ye göre araç getirir
CREATE PROCEDURE app.sp_GetVehicleById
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
END
GO

-- sp_ListVehicles: Tüm araçları listeler
CREATE PROCEDURE app.sp_ListVehicles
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
END
GO

-- =============================================
-- MaintenanceType Stored Procedures
-- =============================================

-- sp_AddMaintenanceType: Yeni bakım türü ekler
CREATE PROCEDURE app.sp_AddMaintenanceType
    @TypeName NVARCHAR(100),
    @BaseCost DECIMAL(10,2)
AS
BEGIN
    SET NOCOUNT ON;
    
    DECLARE @MaintenanceTypeID INT;
    
    INSERT INTO app.MaintenanceTypes (TypeName, BaseCost)
    VALUES (@TypeName, @BaseCost);
    
    SET @MaintenanceTypeID = SCOPE_IDENTITY();
    
    SELECT @MaintenanceTypeID AS MaintenanceTypeID;
END
GO

-- sp_GetMaintenanceTypeById: ID'ye göre bakım türü getirir
CREATE PROCEDURE app.sp_GetMaintenanceTypeById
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
END
GO

-- sp_ListMaintenanceTypes: Tüm bakım türlerini listeler
CREATE PROCEDURE app.sp_ListMaintenanceTypes
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        MaintenanceTypeID,
        TypeName,
        BaseCost
    FROM app.MaintenanceTypes
    ORDER BY TypeName;
END
GO

PRINT 'Missing stored procedures created successfully!'; 