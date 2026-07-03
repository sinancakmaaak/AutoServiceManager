USE VehicleMaintenance;
GO

SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;
GO

-- Basit sp_GetServiceRequestById - sadece ServiceRequest tablosundan veri döndürür
DROP PROCEDURE IF EXISTS app.sp_GetServiceRequestById;
GO

CREATE PROCEDURE app.sp_GetServiceRequestById
    @RequestID INT
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        RequestID,
        VehicleID,
        MaintenanceTypeID,
        RequestDate,
        Notes,
        Status
    FROM app.ServiceRequests
    WHERE RequestID = @RequestID;
END;
GO

-- Basit sp_ListServiceRequests - sadece ServiceRequest tablosundan veri döndürür
DROP PROCEDURE IF EXISTS app.sp_ListServiceRequests;
GO

CREATE PROCEDURE app.sp_ListServiceRequests
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        RequestID,
        VehicleID,
        MaintenanceTypeID,
        RequestDate,
        Notes,
        Status
    FROM app.ServiceRequests
    ORDER BY RequestDate DESC;
END;
GO

-- Test the procedures
PRINT 'Testing simple sp_GetServiceRequestById...';
EXEC app.sp_GetServiceRequestById @RequestID = 1;

PRINT 'Testing simple sp_ListServiceRequests...';
SELECT TOP 3 * FROM (
    EXEC app.sp_ListServiceRequests
) AS temp;

PRINT 'Simple ServiceRequest stored procedures created successfully!'; 