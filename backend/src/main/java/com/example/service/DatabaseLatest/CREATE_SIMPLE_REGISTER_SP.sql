USE [VehicleMaintenance];
GO

-- =====================================================
-- BASİT REGISTER STORED PROCEDURE
-- =====================================================

-- Mevcut procedure'ü sil
IF EXISTS (SELECT 1 FROM sys.procedures WHERE name = 'sp_SimpleRegister' AND schema_id = SCHEMA_ID('app'))
    DROP PROCEDURE app.sp_SimpleRegister;
GO

-- Basit register procedure (sadece işlem yapar, hiçbir şey döndürmez)
CREATE PROCEDURE app.sp_SimpleRegister
    @Username NVARCHAR(50),
    @PasswordHash NVARCHAR(MAX),  -- String olarak al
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
        
        -- User kaydı oluştur (String hash'i VARBINARY'ye çevir)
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

-- =====================================================
-- TEST
-- =====================================================

-- Test için BCrypt hash
DECLARE @TestHash NVARCHAR(MAX) = '$2a$10$N9qo8uLOickgx2ZMRZoMye7I6ZqO7lgGA8UU7OV0hZlip6/dMhpgi';

-- Test kullanıcısını sil (varsa)
DELETE FROM app.UserRoles WHERE UserID IN (SELECT UserID FROM app.Users WHERE Username = 'testsp');
DELETE FROM app.Users WHERE Username = 'testsp';
DELETE FROM app.Customers WHERE Email = 'testsp@example.com';

-- Test kayıt
EXEC app.sp_SimpleRegister 
    @Username = 'testsp',
    @PasswordHash = @TestHash,
    @RoleName = 'Customer',
    @FullName = 'Test SP User',
    @Email = 'testsp@example.com',
    @Phone = '05551234567';

-- Sonucu kontrol et
SELECT 
    u.UserID,
    u.Username,
    r.RoleName,
    c.FullName AS CustomerName,
    c.Email,
    LEN(u.PasswordHash) AS PasswordHashLength,
    LEFT(CONVERT(VARCHAR(MAX), u.PasswordHash), 10) AS PasswordHashStart
FROM app.Users u
LEFT JOIN app.UserRoles ur ON u.UserID = ur.UserID
LEFT JOIN app.Roles r ON ur.RoleID = r.RoleID
LEFT JOIN app.Customers c ON u.CustomerID = c.CustomerID
WHERE u.Username = 'testsp';

PRINT 'sp_SimpleRegister test tamamlandı!'; 