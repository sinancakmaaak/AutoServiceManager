USE VehicleMaintenance;
GO

SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;
GO

-- Drop existing procedures if they exist
IF OBJECT_ID('app.sp_AddVehicleModel', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_AddVehicleModel;
GO

IF OBJECT_ID('app.sp_GetVehicleModelById', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_GetVehicleModelById;
GO

IF OBJECT_ID('app.sp_ListVehicleModels', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_ListVehicleModels;
GO

-- Create sp_AddVehicleModel
CREATE PROCEDURE app.sp_AddVehicleModel
    @Brand NVARCHAR(50),
    @ModelName NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;
    
    DECLARE @NewModelID INT;
    
    INSERT INTO app.VehicleModels (Brand, ModelName)
    VALUES (@Brand, @ModelName);
    
    SET @NewModelID = SCOPE_IDENTITY();
    
    SELECT @NewModelID as ModelID;
END;
GO

-- Create sp_GetVehicleModelById
CREATE PROCEDURE app.sp_GetVehicleModelById
    @ModelID INT
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        ModelID,
        Brand,
        ModelName
    FROM app.VehicleModels
    WHERE ModelID = @ModelID;
END;
GO

-- Create sp_ListVehicleModels
CREATE PROCEDURE app.sp_ListVehicleModels
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        ModelID,
        Brand,
        ModelName
    FROM app.VehicleModels
    ORDER BY Brand, ModelName;
END;
GO

PRINT 'VehicleModel stored procedures created successfully!'; 