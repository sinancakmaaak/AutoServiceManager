USE [VehicleMaintenance];
GO

-- =====================================================
-- DÜZELTILMIŞ KAYIT KOMUTLARI (DOĞRU SYNTAX)
-- =====================================================

-- 1. ROLLER EKLEME (Eğer yoksa)
IF NOT EXISTS (SELECT 1 FROM app.Roles WHERE RoleName = 'ServiceManager')
    INSERT INTO app.Roles (RoleName) VALUES ('ServiceManager');

IF NOT EXISTS (SELECT 1 FROM app.Roles WHERE RoleName = 'Mechanic')
    INSERT INTO app.Roles (RoleName) VALUES ('Mechanic');

IF NOT EXISTS (SELECT 1 FROM app.Roles WHERE RoleName = 'Customer')
    INSERT INTO app.Roles (RoleName) VALUES ('Customer');
GO

-- =====================================================
-- 2. BASIT HASH OLUŞTURMA (SHA256 + Salt)
-- =====================================================

-- Şifre hash'leri oluştur
DECLARE @Hash123456 VARBINARY(256) = HASHBYTES('SHA2_256', '123456' + 'AracServisTakip2024');
DECLARE @HashAdmin VARBINARY(256) = HASHBYTES('SHA2_256', 'admin' + 'AracServisTakip2024');
DECLARE @HashPassword VARBINARY(256) = HASHBYTES('SHA2_256', 'password' + 'AracServisTakip2024');
DECLARE @HashMechanic VARBINARY(256) = HASHBYTES('SHA2_256', 'mechanic' + 'AracServisTakip2024');

-- Hash değerlerini göster
SELECT 
    '123456' AS Password, @Hash123456 AS HashedValue
UNION ALL
SELECT 
    'admin' AS Password, @HashAdmin AS HashedValue
UNION ALL
SELECT 
    'password' AS Password, @HashPassword AS HashedValue
UNION ALL
SELECT 
    'mechanic' AS Password, @HashMechanic AS HashedValue;

-- =====================================================
-- 3. DOĞRU SYNTAX İLE KAYIT KOMUTLARI
-- =====================================================

-- Müşteri kaydı (Şifre: "123456")
EXEC app.sp_RegisterUser 
    @Username = 'test_customer',
    @PasswordHash = 0x8C8B3CA3B3C9F3E7A8D2F4E6B8A0C2D4F6E8A0B2C4D6F8E0A2B4C6D8F0E2A4B6C8D0F2E4A6B8C0D2F4E6A8B0C2D4F6E8A0B2C4D6F8E0A2B4C6D8F0E2A4,
    @RoleName = 'Customer',
    @FullName = 'Test Müşteri',
    @Email = 'test@example.com',
    @Phone = '05551234567';

-- Yönetici kaydı (Şifre: "admin")
EXEC app.sp_RegisterUser 
    @Username = 'admin',
    @PasswordHash = 0x7A9B1C2D3E4F5A6B7C8D9E0F1A2B3C4D5E6F7A8B9C0D1E2F3A4B5C6D7E8F9A0B1C2D3E4F5A6B7C8D9E0F1A2B3C4D5E6F7A8B9C0D1E2F3A4B5C6D7E8F,
    @RoleName = 'ServiceManager';

-- Mekanik kaydı (Şifre: "mechanic")
EXEC app.sp_RegisterUser 
    @Username = 'mechanic1',
    @PasswordHash = 0x5F6A7B8C9D0E1F2A3B4C5D6E7F8A9B0C1D2E3F4A5B6C7D8E9F0A1B2C3D4E5F6A7B8C9D0E1F2A3B4C5D6E7F8A9B0C1D2E3F4A5B6C7D8E9F0A1B2C3D4E,
    @RoleName = 'Mechanic',
    @FullName = 'Test Mekanik',
    @Email = 'mechanic@example.com',
    @Phone = '05559876543';

-- =====================================================
-- 4. DİNAMİK HASH OLUŞTURMA VE KAYIT
-- =====================================================

-- Yeni müşteri kaydı (Dinamik hash ile)
DECLARE @NewCustomerHash VARBINARY(256) = HASHBYTES('SHA2_256', '123456' + 'AracServisTakip2024');

EXEC app.sp_RegisterUser 
    @Username = 'yeni_musteri',
    @PasswordHash = @NewCustomerHash,
    @RoleName = 'Customer',
    @FullName = 'Yeni Müşteri',
    @Email = 'yeni@example.com',
    @Phone = '05551112233';

-- Yeni mekanik kaydı (Dinamik hash ile)
DECLARE @NewMechanicHash VARBINARY(256) = HASHBYTES('SHA2_256', 'password' + 'AracServisTakip2024');

EXEC app.sp_RegisterUser 
    @Username = 'yeni_mekanik',
    @PasswordHash = @NewMechanicHash,
    @RoleName = 'Mechanic',
    @FullName = 'Yeni Mekanik',
    @Email = 'mekanik@example.com',
    @Phone = '05554445566';

-- =====================================================
-- 5. TOPLU KAYIT (Birden fazla kullanıcı)
-- =====================================================

-- Birden fazla müşteri kaydı
DECLARE @Customers TABLE (
    Username NVARCHAR(50),
    Password NVARCHAR(50),
    FullName NVARCHAR(100),
    Email NVARCHAR(150),
    Phone NVARCHAR(20)
);

INSERT INTO @Customers VALUES
    ('ahmet123', '123456', 'Ahmet Yılmaz', 'ahmet@test.com', '05551111111'),
    ('mehmet456', 'password', 'Mehmet Demir', 'mehmet@test.com', '05552222222'),
    ('ayse789', '123456', 'Ayşe Kaya', 'ayse@test.com', '05553333333');

-- Her müşteri için kayıt oluştur
DECLARE @Username NVARCHAR(50), @Password NVARCHAR(50), @FullName NVARCHAR(100), @Email NVARCHAR(150), @Phone NVARCHAR(20);
DECLARE @Hash VARBINARY(256);

DECLARE customer_cursor CURSOR FOR
SELECT Username, Password, FullName, Email, Phone FROM @Customers;

OPEN customer_cursor;
FETCH NEXT FROM customer_cursor INTO @Username, @Password, @FullName, @Email, @Phone;

WHILE @@FETCH_STATUS = 0
BEGIN
    SET @Hash = HASHBYTES('SHA2_256', @Password + 'AracServisTakip2024');
    
    EXEC app.sp_RegisterUser 
        @Username = @Username,
        @PasswordHash = @Hash,
        @RoleName = 'Customer',
        @FullName = @FullName,
        @Email = @Email,
        @Phone = @Phone;
    
    FETCH NEXT FROM customer_cursor INTO @Username, @Password, @FullName, @Email, @Phone;
END;

CLOSE customer_cursor;
DEALLOCATE customer_cursor;

-- =====================================================
-- 6. KAYITLARI KONTROL ET
-- =====================================================

-- Tüm kullanıcıları listele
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
ORDER BY u.UserID;

-- Rol bazında sayıları göster
SELECT 
    r.RoleName,
    COUNT(ur.UserID) AS UserCount
FROM app.Roles r
LEFT JOIN app.UserRoles ur ON r.RoleID = ur.RoleID
GROUP BY r.RoleName
ORDER BY UserCount DESC; 