USE VehicleMaintenance;
GO

SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;
GO

-- Fix sp_CreateServiceRequest to work with Spring Boot @Procedure
-- Remove SELECT statement and let Spring Boot handle the return value

DROP PROCEDURE IF EXISTS app.sp_CreateServiceRequest;
GO

CREATE PROCEDURE app.sp_CreateServiceRequest
    @VehicleID         INT,
    @MaintenanceTypeID INT,
    @Notes             NVARCHAR(500)
AS
BEGIN
    SET NOCOUNT ON;
    
    DECLARE @NewRequestID INT;
    
    INSERT INTO app.ServiceRequests(VehicleID, MaintenanceTypeID, RequestDate, Notes, Status)
    VALUES(@VehicleID, @MaintenanceTypeID, SYSUTCDATETIME(), @Notes, 'Pending');
    
    SET @NewRequestID = SCOPE_IDENTITY();
    
    -- Return the ID as a simple return value (not SELECT)
    RETURN @NewRequestID;
END;
GO

-- Test the procedure
DECLARE @Result INT;
EXEC @Result = app.sp_CreateServiceRequest 
    @VehicleID = 1, 
    @MaintenanceTypeID = 1, 
    @Notes = 'Test service request';

PRINT 'New Request ID: ' + CAST(@Result AS VARCHAR(10));

-- Verify the record was created
SELECT TOP 1 * FROM app.ServiceRequests ORDER BY RequestID DESC;

PRINT 'sp_CreateServiceRequest fixed successfully!'; 