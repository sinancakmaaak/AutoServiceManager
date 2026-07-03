USE VehicleMaintenance;
GO

PRINT '=== STORED PROCEDURE TEST ===';
PRINT '';

-- 1. sp_ListVehicles test
PRINT '1. Testing sp_ListVehicles:';
BEGIN TRY
    EXEC app.sp_ListVehicles;
    PRINT '✓ sp_ListVehicles - SUCCESS';
END TRY
BEGIN CATCH
    PRINT '✗ sp_ListVehicles - ERROR: ' + ERROR_MESSAGE();
END CATCH
PRINT '';

-- 2. sp_ListMaintenanceTypes test
PRINT '2. Testing sp_ListMaintenanceTypes:';
BEGIN TRY
    EXEC app.sp_ListMaintenanceTypes;
    PRINT '✓ sp_ListMaintenanceTypes - SUCCESS';
END TRY
BEGIN CATCH
    PRINT '✗ sp_ListMaintenanceTypes - ERROR: ' + ERROR_MESSAGE();
END CATCH
PRINT '';

-- 3. sp_GetVehicleById test (with existing ID)
PRINT '3. Testing sp_GetVehicleById with ID=1:';
BEGIN TRY
    EXEC app.sp_GetVehicleById @VehicleID = 1;
    PRINT '✓ sp_GetVehicleById - SUCCESS';
END TRY
BEGIN CATCH
    PRINT '✗ sp_GetVehicleById - ERROR: ' + ERROR_MESSAGE();
END CATCH
PRINT '';

-- 4. sp_GetMaintenanceTypeById test (with existing ID)
PRINT '4. Testing sp_GetMaintenanceTypeById with ID=1:';
BEGIN TRY
    EXEC app.sp_GetMaintenanceTypeById @MaintenanceTypeID = 1;
    PRINT '✓ sp_GetMaintenanceTypeById - SUCCESS';
END TRY
BEGIN CATCH
    PRINT '✗ sp_GetMaintenanceTypeById - ERROR: ' + ERROR_MESSAGE();
END CATCH
PRINT '';

-- 5. Test data counts
PRINT '5. Data Counts:';
SELECT 'Vehicles' as TableName, COUNT(*) as RecordCount FROM app.Vehicles
UNION ALL
SELECT 'MaintenanceTypes', COUNT(*) FROM app.MaintenanceTypes
UNION ALL
SELECT 'Customers', COUNT(*) FROM app.Customers;

PRINT '';
PRINT '=== TEST COMPLETED ==='; 