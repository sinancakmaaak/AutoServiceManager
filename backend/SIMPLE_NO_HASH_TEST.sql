USE [VehicleMaintenance];
GO

-- =====================================================
-- HASH'SİZ TEST STORED PROCEDURE
-- =====================================================

-- Mevcut procedure'ü sil
IF EXISTS (SELECT 1 FROM sys.procedures WHERE name = 'sp_NoHashRegister' AND schema_id = SCHEMA_ID('app'))
    DROP PROCEDURE app.sp_NoHashRegister;
GO

-- Hash'siz register procedure
CREATE PROCEDURE app.sp_NoHashRegister
    @Username NVARCHAR(50),
    @Password NVARCHAR(MAX),  -- Düz metin şifre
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
        
        -- User kaydı oluştur (düz metin şifre)
        INSERT INTO app.Users (Username, PasswordHash, CustomerID, MechanicID)
        VALUES (@Username, CONVERT(VARBINARY(256), @Password), @CustomerID, @MechanicID);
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

-- Test kullanıcısını temizle
DELETE FROM app.UserRoles WHERE UserID IN (SELECT UserID FROM app.Users WHERE Username = 'testplain');
DELETE FROM app.Users WHERE Username = 'testplain';
DELETE FROM app.Customers WHERE Email = 'testplain@example.com';

-- Hash'siz kullanıcı kaydet
EXEC app.sp_NoHashRegister 
    @Username = 'testplain',
    @Password = 'test123',  -- Düz metin
    @RoleName = 'Customer',
    @FullName = 'Test Plain User',
    @Email = 'testplain@example.com',
    @Phone = '05551234567';

-- Sonucu kontrol et
SELECT 
    u.UserID,
    u.Username,
    r.RoleName,
    c.FullName AS CustomerName,
    c.Email,
    CONVERT(VARCHAR(MAX), u.PasswordHash) AS PlainPassword
FROM app.Users u
LEFT JOIN app.UserRoles ur ON u.UserID = ur.UserID
LEFT JOIN app.Roles r ON ur.RoleID = r.RoleID
LEFT JOIN app.Customers c ON u.CustomerID = c.CustomerID
WHERE u.Username = 'testplain';

PRINT 'Hash''siz kullanıcı oluşturuldu!';
PRINT 'Username: testplain';
PRINT 'Password: test123'; 