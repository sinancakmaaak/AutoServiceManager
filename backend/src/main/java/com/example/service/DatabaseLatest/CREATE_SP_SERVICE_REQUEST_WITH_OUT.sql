USE VehicleMaintenance;
GO

SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;
GO

-- Create a new stored procedure that uses OUT parameter for the return value
-- This is what Spring Boot @Procedure annotation expects

DROP PROCEDURE IF EXISTS app.sp_CreateServiceRequestWithOut;
GO

CREATE PROCEDURE app.sp_CreateServiceRequestWithOut
    @VehicleID         INT,
    @MaintenanceTypeID INT,
    @Notes             NVARCHAR(500),
    @NewRequestID      INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    
    INSERT INTO app.ServiceRequests(VehicleID, MaintenanceTypeID, RequestDate, Notes, Status)
    VALUES(@VehicleID, @MaintenanceTypeID, SYSUTCDATETIME(), @Notes, 'Pending');
    
    SET @NewRequestID = SCOPE_IDENTITY();
END;
GO

-- Test the procedure
DECLARE @Result INT;
EXEC app.sp_CreateServiceRequestWithOut 
    @VehicleID = 1, 
    @MaintenanceTypeID = 2, 
    @Notes = 'Test service request with OUT parameter',
    @NewRequestID = @Result OUTPUT;

PRINT 'New Request ID: ' + CAST(@Result AS VARCHAR(10));

-- Verify the record was created
SELECT TOP 1 * FROM app.ServiceRequests ORDER BY RequestID DESC;

PRINT 'sp_CreateServiceRequestWithOut created successfully!'; 