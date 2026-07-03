USE [VehicleMaintenance];
GO

/* 1. Master Key */
IF NOT EXISTS (SELECT 1 FROM sys.symmetric_keys WHERE name = N'##MS_DatabaseMasterKey##')
    CREATE MASTER KEY ENCRYPTION BY PASSWORD = 'Strong!Pass123';
GO

/* 2. Certificate */
IF NOT EXISTS (SELECT 1 FROM sys.certificates WHERE name = N'CM_VTMgr')
    CREATE CERTIFICATE CM_VTMgr WITH SUBJECT = 'VM Data Encryption';
GO

/* 3. Symmetric Key */
IF NOT EXISTS (SELECT 1 FROM sys.symmetric_keys WHERE name = N'SK_TCNo')
    CREATE SYMMETRIC KEY SK_TCNo
        WITH ALGORITHM = AES_256
        ENCRYPTION BY CERTIFICATE CM_VTMgr;
GO

/* 4. Add encrypted column if missing */
IF COL_LENGTH('app.Customers','TCNo_Encrypted') IS NULL
    ALTER TABLE app.Customers ADD TCNo_Encrypted VARBINARY(MAX);
GO

/* 5. Encrypt & drop plain TCNo only when it exists */
IF COL_LENGTH('app.Customers','TCNo') IS NOT NULL
BEGIN
    OPEN SYMMETRIC KEY SK_TCNo DECRYPTION BY CERTIFICATE CM_VTMgr;

    UPDATE app.Customers
    SET TCNo_Encrypted = ENCRYPTBYKEY(
        KEY_GUID('SK_TCNo'),
        CAST(TCNo AS NVARCHAR(11))
    )
    WHERE TCNo IS NOT NULL;

    CLOSE SYMMETRIC KEY SK_TCNo;

    ALTER TABLE app.Customers DROP COLUMN TCNo;
END;
GO

/* 6. Rename encrypted column to TCNo if not already renamed */
IF COL_LENGTH('app.Customers','TCNo_Encrypted') IS NOT NULL
   AND COL_LENGTH('app.Customers','TCNo') IS NULL
BEGIN
    EXEC sp_rename 
        N'app.Customers.TCNo_Encrypted', 
        N'TCNo', 
        N'COLUMN';
END;
GO

/* 7. Create RBAC roles if not exist */
IF NOT EXISTS (SELECT 1 FROM sys.database_principals WHERE name = N'ServiceManager')
    CREATE ROLE ServiceManager;
IF NOT EXISTS (SELECT 1 FROM sys.database_principals WHERE name = N'Mechanic')
    CREATE ROLE Mechanic;
IF NOT EXISTS (SELECT 1 FROM sys.database_principals WHERE name = N'Customer')
    CREATE ROLE Customer;
GO

/* 8. Drop security policy if exists (so function can be dropped) */
IF EXISTS (SELECT 1 FROM sys.security_policies WHERE name = N'CustomerFilterPolicy')
    DROP SECURITY POLICY app.CustomerFilterPolicy;
GO

/* 9. Drop function if exists */
DROP FUNCTION IF EXISTS app.fn_sec_CustFilter;
GO

/* 10. Create RLS function */
CREATE FUNCTION app.fn_sec_CustFilter(@CustomerID INT)
RETURNS TABLE
WITH SCHEMABINDING
AS
    RETURN
        SELECT 1 AS accessResult
        WHERE @CustomerID = CAST(SESSION_CONTEXT(N'CustomerID') AS INT);
GO

/* 11. Recreate security policy */
CREATE SECURITY POLICY app.CustomerFilterPolicy
    ADD FILTER PREDICATE app.fn_sec_CustFilter(CustomerID) ON app.Customers,
    ADD BLOCK   PREDICATE app.fn_sec_CustFilter(CustomerID) ON app.Customers
WITH (STATE = ON);
GO

/* 12. Grant permissions */
GRANT EXECUTE ON SCHEMA::app                   TO ServiceManager;
GRANT EXECUTE ON OBJECT::app.sp_CreateServiceOrder TO Mechanic;
GRANT EXECUTE ON OBJECT::app.sp_AddServiceOrderPart TO Mechanic;
GRANT SELECT  ON SCHEMA::app                   TO Customer;
GO
