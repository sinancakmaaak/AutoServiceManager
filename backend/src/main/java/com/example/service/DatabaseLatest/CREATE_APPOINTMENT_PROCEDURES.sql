USE VehicleMaintenance;
GO

SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;
GO

-- Drop existing procedures if they exist
IF OBJECT_ID('app.sp_AddAppointment', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_AddAppointment;
GO

IF OBJECT_ID('app.sp_GetAppointmentById', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_GetAppointmentById;
GO

IF OBJECT_ID('app.sp_ListAppointments', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_ListAppointments;
GO

IF OBJECT_ID('app.sp_CreateAppointment', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_CreateAppointment;
GO

-- Create sp_CreateAppointment with OUT parameter for Spring Data JPA compatibility
CREATE PROCEDURE app.sp_CreateAppointment
    @RequestID INT,
    @MechanicID INT,
    @ScheduledFor DATETIME2,
    @Notes NVARCHAR(300),
    @NewAppointmentID INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    
    INSERT INTO app.Appointments (RequestID, MechanicID, ScheduledFor, Notes)
    VALUES (@RequestID, @MechanicID, @ScheduledFor, @Notes);
    
    SET @NewAppointmentID = SCOPE_IDENTITY();
END;
GO

-- Create sp_GetAppointmentById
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
        Notes
    FROM app.Appointments
    WHERE AppointmentID = @AppointmentID;
END;
GO

-- Create sp_ListAppointments
CREATE PROCEDURE app.sp_ListAppointments
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        AppointmentID,
        RequestID,
        MechanicID,
        ScheduledFor,
        Notes
    FROM app.Appointments
    ORDER BY ScheduledFor DESC;
END;
GO

-- Test the procedures
PRINT 'Testing sp_GetAppointmentById...';
EXEC app.sp_GetAppointmentById @AppointmentID = 1;

PRINT 'Testing sp_ListAppointments...';
EXEC app.sp_ListAppointments;

PRINT 'Appointment stored procedures created successfully!'; 