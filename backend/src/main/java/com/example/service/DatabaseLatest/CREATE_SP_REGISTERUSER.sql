USE [VehicleMaintenance];
GO

-- =====================================================
-- SP_REGISTERUSER STORED PROCEDURE OLUŞTURMA
-- =====================================================

-- Önce mevcut procedure'ü sil (varsa)
IF EXISTS (SELECT 1 FROM sys.procedures WHERE name = 'sp_RegisterUser' AND schema_id = SCHEMA_ID('app'))
    DROP PROCEDURE app.sp_RegisterUser;
GO

-- Yeni stored procedure oluştur
CREATE PROCEDURE app.sp_RegisterUser
    @Username NVARCHAR(50),
    @PasswordHash VARBINARY(256),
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
    DECLARE @ErrorMessage NVARCHAR(500);
    
    BEGIN TRY
        BEGIN TRANSACTION;
        
        -- Username benzersizlik kontrolü
        IF EXISTS (SELECT 1 FROM app.Users WHERE Username = @Username)
        BEGIN
            SET @ErrorMessage = 'Bu kullanıcı adı zaten kullanılıyor: ' + @Username;
            RAISERROR(@ErrorMessage, 16, 1);
            RETURN;
        END
        
        -- Email benzersizlik kontrolü (Customer ve Mechanic için)
        IF @Email IS NOT NULL
        BEGIN
            IF EXISTS (SELECT 1 FROM app.Customers WHERE Email = @Email)
            BEGIN
                SET @ErrorMessage = 'Bu email adresi zaten kullanılıyor (Customer): ' + @Email;
                RAISERROR(@ErrorMessage, 16, 1);
                RETURN;
            END
            
            IF EXISTS (SELECT 1 FROM app.Mechanics WHERE Email = @Email)
            BEGIN
                SET @ErrorMessage = 'Bu email adresi zaten kullanılıyor (Mechanic): ' + @Email;
                RAISERROR(@ErrorMessage, 16, 1);
                RETURN;
            END
        END
        
        -- Role ID'sini al
        SELECT @RoleID = RoleID FROM app.Roles WHERE RoleName = @RoleName;
        
        IF @RoleID IS NULL
        BEGIN
            SET @ErrorMessage = 'Geçersiz rol adı: ' + @RoleName;
            RAISERROR(@ErrorMessage, 16, 1);
            RETURN;
        END
        
        -- Rol türüne göre Customer veya Mechanic kaydı oluştur
        IF @RoleName = 'Customer'
        BEGIN
            -- Customer için FullName ve Email zorunlu
            IF @FullName IS NULL OR @Email IS NULL
            BEGIN
                RAISERROR('Customer rolü için FullName ve Email zorunludur.', 16, 1);
                RETURN;
            END
            
            INSERT INTO app.Customers (FullName, Email, Phone, CreatedAt)
            VALUES (@FullName, @Email, @Phone, GETDATE());
            SET @CustomerID = SCOPE_IDENTITY();
        END
        ELSE IF @RoleName = 'Mechanic'
        BEGIN
            -- Mechanic için FullName ve Email zorunlu
            IF @FullName IS NULL OR @Email IS NULL
            BEGIN
                RAISERROR('Mechanic rolü için FullName ve Email zorunludur.', 16, 1);
                RETURN;
            END
            
            INSERT INTO app.Mechanics (FullName, Email, Phone, HireDate, Active)
            VALUES (@FullName, @Email, @Phone, GETDATE(), 1);
            SET @MechanicID = SCOPE_IDENTITY();
        END
        -- ServiceManager için Customer/Mechanic kaydı gerekmez
        
        -- User kaydı oluştur
        INSERT INTO app.Users (Username, PasswordHash, CustomerID, MechanicID)
        VALUES (@Username, @PasswordHash, @CustomerID, @MechanicID);
        SET @UserID = SCOPE_IDENTITY();
        
        -- Rol ataması yap
        INSERT INTO app.UserRoles (UserID, RoleID)
        VALUES (@UserID, @RoleID);
        
        COMMIT TRANSACTION;
        
        -- Başarılı sonucu döndür
        SELECT 
            @UserID AS NewUserID, 
            @CustomerID AS CustomerID, 
            @MechanicID AS MechanicID,
            @RoleName AS AssignedRole,
            'SUCCESS' AS Status,
            'Kullanıcı başarıyla oluşturuldu.' AS Message;
        
        PRINT 'Kullanıcı başarıyla oluşturuldu. UserID: ' + CAST(@UserID AS VARCHAR(10)) + ', Role: ' + @RoleName;
        
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;
        
        -- Hata bilgilerini döndür
        SELECT 
            NULL AS NewUserID,
            NULL AS CustomerID,
            NULL AS MechanicID,
            @RoleName AS AssignedRole,
            'ERROR' AS Status,
            ERROR_MESSAGE() AS Message;
        
        PRINT 'HATA: ' + ERROR_MESSAGE();
        THROW;
    END CATCH
END;
GO

-- =====================================================
-- ROLLER TABLOSUNA VERİ EKLEME (Eğer yoksa)
-- =====================================================

-- Rolleri kontrol et ve ekle
IF NOT EXISTS (SELECT 1 FROM app.Roles WHERE RoleName = 'ServiceManager')
    INSERT INTO app.Roles (RoleName) VALUES ('ServiceManager');

IF NOT EXISTS (SELECT 1 FROM app.Roles WHERE RoleName = 'Mechanic')
    INSERT INTO app.Roles (RoleName) VALUES ('Mechanic');

IF NOT EXISTS (SELECT 1 FROM app.Roles WHERE RoleName = 'Customer')
    INSERT INTO app.Roles (RoleName) VALUES ('Customer');

PRINT 'Roller kontrol edildi ve gerekli olanlar eklendi.';
GO

-- =====================================================
-- TEST KOMUTLARI
-- =====================================================

-- Stored procedure'ün oluşturulduğunu kontrol et
IF EXISTS (SELECT 1 FROM sys.procedures WHERE name = 'sp_RegisterUser' AND schema_id = SCHEMA_ID('app'))
    PRINT 'sp_RegisterUser stored procedure başarıyla oluşturuldu!'
ELSE
    PRINT 'HATA: sp_RegisterUser stored procedure oluşturulamadı!';

-- Rollerin varlığını kontrol et
SELECT 
    RoleID, 
    RoleName,
    'Mevcut' AS Status
FROM app.Roles 
ORDER BY RoleID;

-- =====================================================
-- ÖRNEK KULLANIM
-- =====================================================

-- Test müşteri kaydı
DECLARE @TestHash VARBINARY(256) = HASHBYTES('SHA2_256', '123456' + 'AracServisTakip2024');

PRINT 'Test müşteri kaydı yapılıyor...';
EXEC app.sp_RegisterUser 
    @Username = 'test_customer_new',
    @PasswordHash = @TestHash,
    @RoleName = 'Customer',
    @FullName = 'Test Müşteri Yeni',
    @Email = 'testnew@example.com',
    @Phone = '05551234567';

-- Kayıtları kontrol et
SELECT 
    u.UserID,
    u.Username,
    r.RoleName,
    c.FullName AS CustomerName,
    c.Email AS CustomerEmail,
    m.FullName AS MechanicName,
    m.Email AS MechanicEmail
FROM app.Users u
LEFT JOIN app.UserRoles ur ON u.UserID = ur.UserID
LEFT JOIN app.Roles r ON ur.RoleID = r.RoleID
LEFT JOIN app.Customers c ON u.CustomerID = c.CustomerID
LEFT JOIN app.Mechanics m ON u.MechanicID = m.MechanicID
WHERE u.Username = 'test_customer_new';

PRINT 'sp_RegisterUser stored procedure hazır ve test edildi!'; 