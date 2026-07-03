USE [VehicleMaintenance];
GO

-- Mevcut procedure'ü sil
IF EXISTS (SELECT 1 FROM sys.procedures WHERE name = 'sp_SimpleRegister' AND schema_id = SCHEMA_ID('app'))
    DROP PROCEDURE app.sp_SimpleRegister;
GO

-- Basit register procedure
CREATE PROCEDURE app.sp_SimpleRegister
    @Username NVARCHAR(50),
    @PasswordHash NVARCHAR(MAX),
    @RoleName NVARCHAR(50),
    @FullName NVARCHAR(100) = NULL,
    @Email NVARCHAR(150) = NULL,
    @Phone NVARCHAR(20) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    
    DECLARE @UserID INT;
    DECLARE @RoleID INT;
    DECLARE @CustomerID INT = NULL;
    DECLARE @MechanicID INT = NULL;
    
    BEGIN TRY
        BEGIN TRANSACTION;
        
        -- Role ID'sini al
        SELECT @RoleID = RoleID FROM app.Roles WHERE RoleName = @RoleName;
        
        IF @RoleID IS NULL
        BEGIN
            RAISERROR('Geçersiz rol adı', 16, 1);
            RETURN;
        END
        
        -- Rol türüne göre Customer veya Mechanic kaydı oluştur
        IF @RoleName = 'Customer' AND @FullName IS NOT NULL AND @Email IS NOT NULL
        BEGIN
            INSERT INTO app.Customers (FullName, Email, Phone, CreatedAt)
            VALUES (@FullName, @Email, @Phone, GETDATE());
            SET @CustomerID = SCOPE_IDENTITY();
        END
        ELSE IF @RoleName = 'Mechanic' AND @FullName IS NOT NULL AND @Email IS NOT NULL
        BEGIN
            INSERT INTO app.Mechanics (FullName, Email, Phone, HireDate, Active)
            VALUES (@FullName, @Email, @Phone, GETDATE(), 1);
            SET @MechanicID = SCOPE_IDENTITY();
        END
        
        -- User kaydı oluştur
        INSERT INTO app.Users (Username, PasswordHash, CustomerID, MechanicID)
        VALUES (@Username, CONVERT(VARBINARY(256), @PasswordHash), @CustomerID, @MechanicID);
        SET @UserID = SCOPE_IDENTITY();
        
        -- Rol ataması yap
        INSERT INTO app.UserRoles (UserID, RoleID)
        VALUES (@UserID, @RoleID);
        
        COMMIT TRANSACTION;
        
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO

PRINT 'sp_SimpleRegister oluşturuldu!'; 