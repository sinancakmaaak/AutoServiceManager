USE VehicleMaintenance;
GO

SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;
GO

-- Update sp_GetServiceRequestById to include related entities
DROP PROCEDURE IF EXISTS app.sp_GetServiceRequestById;
GO

CREATE PROCEDURE app.sp_GetServiceRequestById
    @RequestID INT
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        sr.RequestID,
        sr.VehicleID,
        sr.MaintenanceTypeID,
        sr.RequestDate,
        sr.Notes,
        sr.Status,
        -- Vehicle information
        v.CustomerID,
        v.VIN,
        v.PlateNumber,
        v.ModelID,
        v.Year,
        v.Mileage,
        v.CreatedAt as VehicleCreatedAt,
        -- MaintenanceType information
        mt.TypeName,
        mt.BaseCost
    FROM app.ServiceRequests sr
    LEFT JOIN app.Vehicles v ON sr.VehicleID = v.VehicleID
    LEFT JOIN app.MaintenanceTypes mt ON sr.MaintenanceTypeID = mt.MaintenanceTypeID
    WHERE sr.RequestID = @RequestID;
END;
GO

-- Update sp_ListServiceRequests to include related entities
DROP PROCEDURE IF EXISTS app.sp_ListServiceRequests;
GO

CREATE PROCEDURE app.sp_ListServiceRequests
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        sr.RequestID,
        sr.VehicleID,
        sr.MaintenanceTypeID,
        sr.RequestDate,
        sr.Notes,
        sr.Status,
        -- Vehicle information
        v.CustomerID,
        v.VIN,
        v.PlateNumber,
        v.ModelID,
        v.Year,
        v.Mileage,
        v.CreatedAt as VehicleCreatedAt,
        -- MaintenanceType information
        mt.TypeName,
        mt.BaseCost
    FROM app.ServiceRequests sr
    LEFT JOIN app.Vehicles v ON sr.VehicleID = v.VehicleID
    LEFT JOIN app.MaintenanceTypes mt ON sr.MaintenanceTypeID = mt.MaintenanceTypeID
    ORDER BY sr.RequestDate DESC;
END;
GO

-- Test the updated procedures
PRINT 'Testing updated sp_GetServiceRequestById...';
EXEC app.sp_GetServiceRequestById @RequestID = 1;

PRINT 'Testing updated sp_ListServiceRequests...';
EXEC app.sp_ListServiceRequests;

PRINT 'ServiceRequest stored procedures updated successfully!'; 