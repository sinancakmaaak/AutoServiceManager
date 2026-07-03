USE [VehicleMaintenance];
GO

-- Create missing vehicle procedures
-- 1. Update Vehicle Procedure
CREATE OR ALTER PROCEDURE app.sp_UpdateVehicle
    @VehicleID   INT,
    @CustomerID  INT,
    @ModelID     INT,
    @PlateNumber NVARCHAR(10),
    @VIN         CHAR(17),
    @Year        SMALLINT,
    @Mileage     INT
AS
BEGIN
    SET NOCOUNT ON;
    
    UPDATE app.Vehicles 
    SET 
        CustomerID = @CustomerID,
        ModelID = @ModelID,
        PlateNumber = @PlateNumber,
        VIN = @VIN,
        Year = @Year,
        Mileage = @Mileage,
        UpdatedAt = SYSUTCDATETIME()
    WHERE VehicleID = @VehicleID;
    
    -- Return the updated vehicle count
    SELECT @@ROWCOUNT AS AffectedRows;
END;
GO

-- 2. Delete Vehicle Procedure
CREATE OR ALTER PROCEDURE app.sp_DeleteVehicle
    @VehicleID INT
AS
BEGIN
    SET NOCOUNT ON;
    
    -- Check if vehicle has any associated service requests
    IF EXISTS (SELECT 1 FROM app.ServiceRequests WHERE VehicleID = @VehicleID)
    BEGIN
        RAISERROR('Cannot delete vehicle: Vehicle has associated service requests', 16, 1);
        RETURN;
    END
    
    DELETE FROM app.Vehicles 
    WHERE VehicleID = @VehicleID;
    
    -- Return the deleted vehicle count  
    SELECT @@ROWCOUNT AS AffectedRows;
END;
GO

-- 3. Update Customer Procedure
CREATE OR ALTER PROCEDURE app.sp_UpdateCustomer
    @CustomerID INT,
    @FullName   NVARCHAR(100),
    @Email      NVARCHAR(150),
    @Phone      NVARCHAR(20),
    @TCNo       NVARCHAR(11)
AS
BEGIN
    SET NOCOUNT ON;
    
    UPDATE app.Customers 
    SET 
        FullName = @FullName,
        Email = @Email,
        Phone = @Phone,
        UpdatedAt = SYSUTCDATETIME()
    WHERE CustomerID = @CustomerID;
    
    -- Return the updated customer count
    SELECT @@ROWCOUNT AS AffectedRows;
END;
GO

-- 4. Delete Customer Procedure  
CREATE OR ALTER PROCEDURE app.sp_DeleteCustomer
    @CustomerID INT
AS
BEGIN
    SET NOCOUNT ON;
    
    -- Check if customer has any vehicles
    IF EXISTS (SELECT 1 FROM app.Vehicles WHERE CustomerID = @CustomerID)
    BEGIN
        RAISERROR('Cannot delete customer: Customer has associated vehicles', 16, 1);
        RETURN;
    END
    
    DELETE FROM app.Customers 
    WHERE CustomerID = @CustomerID;
    
    -- Return the deleted customer count
    SELECT @@ROWCOUNT AS AffectedRows;
END;
GO

PRINT 'Missing vehicle and customer procedures created successfully!'; 