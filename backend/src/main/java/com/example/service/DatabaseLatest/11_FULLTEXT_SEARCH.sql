USE [VehicleMaintenance];
GO

-- 0) Full‐Text Kataloğu
IF NOT EXISTS (
    SELECT 1 FROM sys.fulltext_catalogs WHERE name = N'FTC_Text'
)
    CREATE FULLTEXT CATALOG FTC_Text WITH ACCENT_SENSITIVITY = ON;
GO

----------------------------------------------------------------
-- 1) Customers
----------------------------------------------------------------
-- 1a) Unique nonclustered index on CustomerID
IF NOT EXISTS (
    SELECT 1 FROM sys.indexes 
    WHERE name = N'UX_Customers_CustomerID'
      AND object_id = OBJECT_ID(N'app.Customers')
)
    CREATE UNIQUE NONCLUSTERED INDEX UX_Customers_CustomerID
    ON app.Customers(CustomerID);
GO
-- 1b) Full‐Text index
IF NOT EXISTS (
    SELECT 1 FROM sys.fulltext_indexes 
    WHERE object_id = OBJECT_ID(N'app.Customers')
)
    CREATE FULLTEXT INDEX ON app.Customers(
        FullName LANGUAGE 1037,
        Email    LANGUAGE 1037
    )
    KEY INDEX UX_Customers_CustomerID
    ON FTC_Text
    WITH CHANGE_TRACKING AUTO;
GO

----------------------------------------------------------------
-- 2) Mechanics
----------------------------------------------------------------
IF NOT EXISTS (
    SELECT 1 FROM sys.indexes 
    WHERE name = N'UX_Mechanics_MechanicID'
      AND object_id = OBJECT_ID(N'app.Mechanics')
)
    CREATE UNIQUE NONCLUSTERED INDEX UX_Mechanics_MechanicID
    ON app.Mechanics(MechanicID);
GO
IF NOT EXISTS (
    SELECT 1 FROM sys.fulltext_indexes 
    WHERE object_id = OBJECT_ID(N'app.Mechanics')
)
    CREATE FULLTEXT INDEX ON app.Mechanics(
        FullName LANGUAGE 1037
    )
    KEY INDEX UX_Mechanics_MechanicID
    ON FTC_Text
    WITH CHANGE_TRACKING AUTO;
GO

----------------------------------------------------------------
-- 3) MaintenanceTypes
----------------------------------------------------------------
IF NOT EXISTS (
    SELECT 1 FROM sys.indexes 
    WHERE name = N'UX_MaintTypes_MaintenanceTypeID'
      AND object_id = OBJECT_ID(N'app.MaintenanceTypes')
)
    CREATE UNIQUE NONCLUSTERED INDEX UX_MaintTypes_MaintenanceTypeID
    ON app.MaintenanceTypes(MaintenanceTypeID);
GO
IF NOT EXISTS (
    SELECT 1 FROM sys.fulltext_indexes 
    WHERE object_id = OBJECT_ID(N'app.MaintenanceTypes')
)
    CREATE FULLTEXT INDEX ON app.MaintenanceTypes(
        TypeName LANGUAGE 1037
    )
    KEY INDEX UX_MaintTypes_MaintenanceTypeID
    ON FTC_Text
    WITH CHANGE_TRACKING AUTO;
GO

----------------------------------------------------------------
-- 4) ServiceRequests
----------------------------------------------------------------
IF NOT EXISTS (
    SELECT 1 FROM sys.indexes 
    WHERE name = N'UX_Requests_RequestID'
      AND object_id = OBJECT_ID(N'app.ServiceRequests')
)
    CREATE UNIQUE NONCLUSTERED INDEX UX_Requests_RequestID
    ON app.ServiceRequests(RequestID);
GO
IF NOT EXISTS (
    SELECT 1 FROM sys.fulltext_indexes 
    WHERE object_id = OBJECT_ID(N'app.ServiceRequests')
)
    CREATE FULLTEXT INDEX ON app.ServiceRequests(
        Notes LANGUAGE 1037
    )
    KEY INDEX UX_Requests_RequestID
    ON FTC_Text
    WITH CHANGE_TRACKING AUTO;
GO

----------------------------------------------------------------
-- 5) Appointments
----------------------------------------------------------------
IF NOT EXISTS (
    SELECT 1 FROM sys.indexes 
    WHERE name = N'UX_Appointments_AppointmentID'
      AND object_id = OBJECT_ID(N'app.Appointments')
)
    CREATE UNIQUE NONCLUSTERED INDEX UX_Appointments_AppointmentID
    ON app.Appointments(AppointmentID);
GO
IF NOT EXISTS (
    SELECT 1 FROM sys.fulltext_indexes 
    WHERE object_id = OBJECT_ID(N'app.Appointments')
)
    CREATE FULLTEXT INDEX ON app.Appointments(
        Notes LANGUAGE 1037
    )
    KEY INDEX UX_Appointments_AppointmentID
    ON FTC_Text
    WITH CHANGE_TRACKING AUTO;
GO

----------------------------------------------------------------
-- 6) Parts
----------------------------------------------------------------
IF NOT EXISTS (
    SELECT 1 FROM sys.indexes 
    WHERE name = N'UX_Parts_PartID'
      AND object_id = OBJECT_ID(N'app.Parts')
)
    CREATE UNIQUE NONCLUSTERED INDEX UX_Parts_PartID
    ON app.Parts(PartID);
GO
IF NOT EXISTS (
    SELECT 1 FROM sys.fulltext_indexes 
    WHERE object_id = OBJECT_ID(N'app.Parts')
)
    CREATE FULLTEXT INDEX ON app.Parts(
        PartName     LANGUAGE 1037,
        Manufacturer LANGUAGE 1037
    )
    KEY INDEX UX_Parts_PartID
    ON FTC_Text
    WITH CHANGE_TRACKING AUTO;
GO

----------------------------------------------------------------
-- 7) WorkNotes
----------------------------------------------------------------
IF NOT EXISTS (
    SELECT 1 FROM sys.indexes 
    WHERE name = N'UX_WorkNotes_NoteID'
      AND object_id = OBJECT_ID(N'app.WorkNotes')
)
    CREATE UNIQUE NONCLUSTERED INDEX UX_WorkNotes_NoteID
    ON app.WorkNotes(NoteID);
GO
IF NOT EXISTS (
    SELECT 1 FROM sys.fulltext_indexes 
    WHERE object_id = OBJECT_ID(N'app.WorkNotes')
)
    CREATE FULLTEXT INDEX ON app.WorkNotes(
        NoteText LANGUAGE 1037
    )
    KEY INDEX UX_WorkNotes_NoteID
    ON FTC_Text
    WITH CHANGE_TRACKING AUTO;
GO

----------------------------------------------------------------
-- 8) Logs
----------------------------------------------------------------
IF NOT EXISTS (
    SELECT 1 FROM sys.indexes 
    WHERE name = N'UX_Logs_LogID'
      AND object_id = OBJECT_ID(N'app.Logs')
)
    CREATE UNIQUE NONCLUSTERED INDEX UX_Logs_LogID
    ON app.Logs(LogID);
GO
IF NOT EXISTS (
    SELECT 1 FROM sys.fulltext_indexes 
    WHERE object_id = OBJECT_ID(N'app.Logs')
)
    CREATE FULLTEXT INDEX ON app.Logs(
        Details LANGUAGE 1037
    )
    KEY INDEX UX_Logs_LogID
    ON FTC_Text
    WITH CHANGE_TRACKING AUTO;
GO

----------------------------------------------------------------
-- 9) Users
----------------------------------------------------------------
IF NOT EXISTS (
    SELECT 1 FROM sys.indexes 
    WHERE name = N'UX_Users_UserID'
      AND object_id = OBJECT_ID(N'app.Users')
)
    CREATE UNIQUE NONCLUSTERED INDEX UX_Users_UserID
    ON app.Users(UserID);
GO
IF NOT EXISTS (
    SELECT 1 FROM sys.fulltext_indexes 
    WHERE object_id = OBJECT_ID(N'app.Users')
)
    CREATE FULLTEXT INDEX ON app.Users(
        Username LANGUAGE 1037
    )
    KEY INDEX UX_Users_UserID
    ON FTC_Text
    WITH CHANGE_TRACKING AUTO;
GO

----------------------------------------------------------------
-- 10) Invoices (index subtotal or no text? skip)
-- 11) ServiceOrderParts (no text)
----------------------------------------------------------------

-- Example CONTAINS/FREETEXT test
SELECT 'Customers' AS Src, CustomerID AS KeyID, FullName AS Txt
FROM app.Customers WHERE CONTAINS((FullName,Email), N'"yağ"');
GO

SELECT 'WorkNotes' AS Src, NoteID, NoteText AS Txt
FROM app.WorkNotes WHERE FREETEXT(NoteText, N'bakım fren');
GO


USE [VehicleMaintenance];
GO

----------------------------------------------------------------
-- 10) VehicleModels – Brand, ModelName
----------------------------------------------------------------
-- 10a) Unique nonclustered index (key index için)
IF NOT EXISTS (
    SELECT 1 FROM sys.indexes 
    WHERE name = N'UX_VehicleModels_ModelID'
      AND object_id = OBJECT_ID(N'app.VehicleModels')
)
    CREATE UNIQUE NONCLUSTERED INDEX UX_VehicleModels_ModelID
    ON app.VehicleModels(ModelID);
GO

-- 10b) Full-Text index
IF NOT EXISTS (
    SELECT 1 FROM sys.fulltext_indexes 
    WHERE object_id = OBJECT_ID(N'app.VehicleModels')
)
    CREATE FULLTEXT INDEX ON app.VehicleModels(
        Brand     LANGUAGE 1037,
        ModelName LANGUAGE 1037
    )
    KEY INDEX UX_VehicleModels_ModelID
    ON FTC_Text
    WITH CHANGE_TRACKING AUTO;
GO
