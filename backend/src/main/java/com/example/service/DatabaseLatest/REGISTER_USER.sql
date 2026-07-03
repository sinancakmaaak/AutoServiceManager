USE [VehicleMaintenance];
GO

-- =====================================================
-- KULLANICI KAYIT İŞLEMLERİ İÇİN SQL KOMUTLARI
-- =====================================================

-- 1. ROLLER TABLOSUNA VERİ EKLEME (Eğer yoksa)
-- Önce mevcut rolleri kontrol et
IF NOT EXISTS (SELECT 1 FROM app.Roles WHERE RoleName = 'ServiceManager')
    INSERT INTO app.Roles (RoleName) VALUES ('ServiceManager');

IF NOT EXISTS (SELECT 1 FROM app.Roles WHERE RoleName = 'Mechanic')
    INSERT INTO app.Roles (RoleName) VALUES ('Mechanic');

IF NOT EXISTS (SELECT 1 FROM app.Roles WHERE RoleName = 'Customer')
    INSERT INTO app.Roles (RoleName) VALUES ('Customer');
GO

-- =====================================================
-- 2. MÜŞTERİ KAYDI (Customer Role için)
-- =====================================================

-- Örnek müşteri kaydı
DECLARE @CustomerID INT;
DECLARE @UserID INT;
DECLARE @CustomerRoleID INT;

-- Müşteri bilgilerini ekle
INSERT INTO app.Customers (FullName, Email, Phone, CreatedAt)
VALUES ('Ahmet Yılmaz', 'ahmet@example.com', '05551234567', GETDATE());

SET @CustomerID = SCOPE_IDENTITY();

-- Kullanıcı hesabı oluştur (şifre: "123456" için örnek hash)
-- NOT: Gerçek uygulamada şifre BCrypt ile hash'lenmelidir
INSERT INTO app.Users (Username, PasswordHash, CustomerID, MechanicID)
VALUES ('ahmet_yilmaz', CONVERT(VARBINARY(256), 'hashed_password_here'), @CustomerID, NULL);

SET @UserID = SCOPE_IDENTITY();

-- Customer rolünü al
SELECT @CustomerRoleID = RoleID FROM app.Roles WHERE RoleName = 'Customer';

-- Kullanıcıya Customer rolü ata
INSERT INTO app.UserRoles (UserID, RoleID)
VALUES (@UserID, @CustomerRoleID);

PRINT 'Müşteri kaydı tamamlandı. CustomerID: ' + CAST(@CustomerID AS VARCHAR(10)) + ', UserID: ' + CAST(@UserID AS VARCHAR(10));
GO

-- =====================================================
-- 3. MEKANİK KAYDI (Mechanic Role için)
-- =====================================================

DECLARE @MechanicID INT;
DECLARE @UserID2 INT;
DECLARE @MechanicRoleID INT;

-- Mekanik bilgilerini ekle
INSERT INTO app.Mechanics (FullName, Email, Phone, HireDate, Active)
VALUES ('Mehmet Demir', 'mehmet@example.com', '05559876543', GETDATE(), 1);

SET @MechanicID = SCOPE_IDENTITY();

-- Kullanıcı hesabı oluştur
INSERT INTO app.Users (Username, PasswordHash, CustomerID, MechanicID)
VALUES ('mehmet_demir', CONVERT(VARBINARY(256), 'hashed_password_here'), NULL, @MechanicID);

SET @UserID2 = SCOPE_IDENTITY();

-- Mechanic rolünü al
SELECT @MechanicRoleID = RoleID FROM app.Roles WHERE RoleName = 'Mechanic';

-- Kullanıcıya Mechanic rolü ata
INSERT INTO app.UserRoles (UserID, RoleID)
VALUES (@UserID2, @MechanicRoleID);

PRINT 'Mekanik kaydı tamamlandı. MechanicID: ' + CAST(@MechanicID AS VARCHAR(10)) + ', UserID: ' + CAST(@UserID2 AS VARCHAR(10));
GO

-- =====================================================
-- 4. SERVİS YÖNETİCİSİ KAYDI (ServiceManager Role için)
-- =====================================================

DECLARE @UserID3 INT;
DECLARE @ServiceManagerRoleID INT;

-- Servis yöneticisi hesabı oluştur (Customer veya Mechanic tablosuna bağlı değil)
INSERT INTO app.Users (Username, PasswordHash, CustomerID, MechanicID)
VALUES ('admin', CONVERT(VARBINARY(256), 'hashed_password_here'), NULL, NULL);

SET @UserID3 = SCOPE_IDENTITY();

-- ServiceManager rolünü al
SELECT @ServiceManagerRoleID = RoleID FROM app.Roles WHERE RoleName = 'ServiceManager';

-- Kullanıcıya ServiceManager rolü ata
INSERT INTO app.UserRoles (UserID, RoleID)
VALUES (@UserID3, @ServiceManagerRoleID);

PRINT 'Servis yöneticisi kaydı tamamlandı. UserID: ' + CAST(@UserID3 AS VARCHAR(10));
GO

-- =====================================================
-- 5. TOPLU KAYIT İÇİN STORED PROCEDURE
-- =====================================================

CREATE OR ALTER PROCEDURE app.sp_RegisterUser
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
    
    BEGIN TRY
        BEGIN TRANSACTION;
        
        -- Role ID'sini al
        SELECT @RoleID = RoleID FROM app.Roles WHERE RoleName = @RoleName;
        
        IF @RoleID IS NULL
        BEGIN
            RAISERROR('Geçersiz rol adı: %s', 16, 1, @RoleName);
            RETURN;
        END
        
        -- Rol türüne göre Customer veya Mechanic kaydı oluştur
        IF @RoleName = 'Customer'
        BEGIN
            INSERT INTO app.Customers (FullName, Email, Phone, CreatedAt)
            VALUES (@FullName, @Email, @Phone, GETDATE());
            SET @CustomerID = SCOPE_IDENTITY();
        END
        ELSE IF @RoleName = 'Mechanic'
        BEGIN
            INSERT INTO app.Mechanics (FullName, Email, Phone, HireDate, Active)
            VALUES (@FullName, @Email, @Phone, GETDATE(), 1);
            SET @MechanicID = SCOPE_IDENTITY();
        END
        
        -- User kaydı oluştur
        INSERT INTO app.Users (Username, PasswordHash, CustomerID, MechanicID)
        VALUES (@Username, @PasswordHash, @CustomerID, @MechanicID);
        SET @UserID = SCOPE_IDENTITY();
        
        -- Rol ataması yap
        INSERT INTO app.UserRoles (UserID, RoleID)
        VALUES (@UserID, @RoleID);
        
        COMMIT TRANSACTION;
        
        SELECT @UserID AS NewUserID, @CustomerID AS CustomerID, @MechanicID AS MechanicID;
        
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO

-- =====================================================
-- 6. ÖRNEK KULLANIM KOMUTLARI
-- =====================================================

-- Müşteri kaydı örneği:
/*
EXEC app.sp_RegisterUser 
    @Username = 'yeni_musteri',
    @PasswordHash = CONVERT(VARBINARY(256), 'hashed_password'),
    @RoleName = 'Customer',
    @FullName = 'Yeni Müşteri',
    @Email = 'yeni@example.com',
    @Phone = '05551112233';
*/

-- Mekanik kaydı örneği:
/*
EXEC app.sp_RegisterUser 
    @Username = 'yeni_mekanik',
    @PasswordHash = CONVERT(VARBINARY(256), 'hashed_password'),
    @RoleName = 'Mechanic',
    @FullName = 'Yeni Mekanik',
    @Email = 'mekanik@example.com',
    @Phone = '05554445566';
*/

-- Servis yöneticisi kaydı örneği:
/*
EXEC app.sp_RegisterUser 
    @Username = 'yeni_admin',
    @PasswordHash = CONVERT(VARBINARY(256), 'hashed_password'),
    @RoleName = 'ServiceManager';
*/

-- =====================================================
-- 7. KAYITLARI KONTROL ETME KOMUTLARI
-- =====================================================

-- Tüm kullanıcıları ve rollerini görüntüle
SELECT 
    u.UserID,
    u.Username,
    r.RoleName,
    c.FullName AS CustomerName,
    m.FullName AS MechanicName
FROM app.Users u
LEFT JOIN app.UserRoles ur ON u.UserID = ur.UserID
LEFT JOIN app.Roles r ON ur.RoleID = r.RoleID
LEFT JOIN app.Customers c ON u.CustomerID = c.CustomerID
LEFT JOIN app.Mechanics m ON u.MechanicID = m.MechanicID
ORDER BY u.UserID;

-- Müşterileri listele
SELECT * FROM app.Customers ORDER BY CustomerID;

-- Mekanikleri listele
SELECT * FROM app.Mechanics ORDER BY MechanicID;

-- Rolleri listele
SELECT * FROM app.Roles ORDER BY RoleID; 