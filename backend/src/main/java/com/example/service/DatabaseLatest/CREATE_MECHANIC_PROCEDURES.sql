USE VehicleMaintenance;
GO

SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;
GO

-- Drop existing procedures if they exist
IF OBJECT_ID('app.sp_AddMechanic', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_AddMechanic;
GO

IF OBJECT_ID('app.sp_GetMechanicById', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_GetMechanicById;
GO

IF OBJECT_ID('app.sp_ListMechanics', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_ListMechanics;
GO

-- Create sp_AddMechanic
CREATE PROCEDURE app.sp_AddMechanic
    @FullName NVARCHAR(100),
    @Email NVARCHAR(100),
    @Phone NVARCHAR(20),
    @HireDate DATE,
    @Active BIT
AS
BEGIN
    SET NOCOUNT ON;
    
    DECLARE @NewMechanicID INT;
    
    INSERT INTO app.Mechanics (FullName, Email, Phone, HireDate, Active)
    VALUES (@FullName, @Email, @Phone, @HireDate, @Active);
    
    SET @NewMechanicID = SCOPE_IDENTITY();
    
    -- Return the new ID as a result set
    SELECT @NewMechanicID as MechanicID;
END;
GO

-- Create sp_GetMechanicById
CREATE PROCEDURE app.sp_GetMechanicById
    @MechanicID INT
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        MechanicID,
        FullName,
        Email,
        Phone,
        HireDate,
        Active
    FROM app.Mechanics
    WHERE MechanicID = @MechanicID;
END;
GO

-- Create sp_ListMechanics
CREATE PROCEDURE app.sp_ListMechanics
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        MechanicID,
        FullName,
        Email,
        Phone,
        HireDate,
        Active
    FROM app.Mechanics
    ORDER BY FullName;
END;
GO

-- Test the procedures
PRINT 'Testing sp_GetMechanicById...';
EXEC app.sp_GetMechanicById @MechanicID = 1;

PRINT 'Testing sp_ListMechanics...';
EXEC app.sp_ListMechanics;

PRINT 'Mechanic stored procedures created successfully!'; 