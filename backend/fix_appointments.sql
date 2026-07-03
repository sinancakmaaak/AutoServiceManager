USE VehicleMaintenance;
GO

-- Add missing Status column to Appointments table
IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID('app.Appointments') AND name = 'Status')
BEGIN
    ALTER TABLE app.Appointments 
    ADD Status NVARCHAR(50) NOT NULL DEFAULT 'PENDING';
    PRINT 'Status column added to Appointments table.';
END
ELSE
BEGIN
    PRINT 'Status column already exists in Appointments table.';
END
GO

-- Update existing appointments to have PENDING status if NULL
UPDATE app.Appointments 
SET Status = 'PENDING' 
WHERE Status IS NULL OR Status = '';
GO

-- Drop and recreate stored procedures with correct columns
IF OBJECT_ID('app.sp_ListAppointments', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_ListAppointments;
GO

IF OBJECT_ID('app.sp_GetAppointmentById', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_GetAppointmentById;
GO

IF OBJECT_ID('app.sp_AddAppointment', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_AddAppointment;
GO

IF OBJECT_ID('app.sp_UpdateAppointment', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_UpdateAppointment;
GO

IF OBJECT_ID('app.sp_DeleteAppointment', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_DeleteAppointment;
GO

-- Create sp_ListAppointments with Status column
CREATE PROCEDURE app.sp_ListAppointments
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        AppointmentID,
        RequestID,
        MechanicID,
        ScheduledFor,
        Notes,
        Status
    FROM app.Appointments
    ORDER BY ScheduledFor DESC;
END;
GO

-- Create sp_GetAppointmentById with Status column
CREATE PROCEDURE app.sp_GetAppointmentById
    @AppointmentID INT
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        AppointmentID,
        RequestID,
        MechanicID,
        ScheduledFor,
        Notes,
        Status
    FROM app.Appointments
    WHERE AppointmentID = @AppointmentID;
END;
GO

-- Create sp_AddAppointment
CREATE PROCEDURE app.sp_AddAppointment
    @RequestID INT,
    @MechanicID INT,
    @ScheduledFor DATETIME2,
    @Notes NVARCHAR(300),
    @Status NVARCHAR(50) = 'PENDING'
AS
BEGIN
    SET NOCOUNT ON;
    
    INSERT INTO app.Appointments (RequestID, MechanicID, ScheduledFor, Notes, Status)
    VALUES (@RequestID, @MechanicID, @ScheduledFor, @Notes, @Status);
    
    SELECT SCOPE_IDENTITY() AS AppointmentID;
END;
GO

-- Create sp_UpdateAppointment
CREATE PROCEDURE app.sp_UpdateAppointment
    @AppointmentID INT,
    @RequestID INT,
    @MechanicID INT,
    @ScheduledFor DATETIME2,
    @Notes NVARCHAR(300),
    @Status NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;
    
    UPDATE app.Appointments 
    SET RequestID = @RequestID,
        MechanicID = @MechanicID,
        ScheduledFor = @ScheduledFor,
        Notes = @Notes,
        Status = @Status
    WHERE AppointmentID = @AppointmentID;
    
    SELECT @@ROWCOUNT AS AffectedRows;
END;
GO

-- Create sp_DeleteAppointment
CREATE PROCEDURE app.sp_DeleteAppointment
    @AppointmentID INT
AS
BEGIN
    SET NOCOUNT ON;
    
    DELETE FROM app.Appointments 
    WHERE AppointmentID = @AppointmentID;
    
    SELECT @@ROWCOUNT AS AffectedRows;
END;
GO

PRINT 'All appointment procedures created successfully!'; 