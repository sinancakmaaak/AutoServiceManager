USE VehicleMaintenance;
GO

SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;
GO

-- Create sp_GetServiceRequestById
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
        sr.Status
    FROM app.ServiceRequests sr
    WHERE sr.RequestID = @RequestID;
END;
GO

-- Create sp_ListServiceRequests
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
        sr.Status
    FROM app.ServiceRequests sr
    ORDER BY sr.RequestDate DESC;
END;
GO

-- Test the procedures
PRINT 'Testing sp_GetServiceRequestById...';
EXEC app.sp_GetServiceRequestById @RequestID = 1;

PRINT 'Testing sp_ListServiceRequests...';
EXEC app.sp_ListServiceRequests;

PRINT 'Missing ServiceRequest stored procedures created successfully!'; 