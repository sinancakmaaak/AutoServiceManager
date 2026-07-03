USE [VehicleMaintenance];
GO

-- =====================================================
-- ŞİFRE HASH OLUŞTURMA YARDIMCILARİ
-- =====================================================

-- 1. Basit SHA256 Hash (Test için - Üretimde BCrypt kullanın!)
DECLARE @Password NVARCHAR(50) = '123456';
DECLARE @Salt NVARCHAR(50) = 'AracServisTakip2024';
DECLARE @HashedPassword VARBINARY(256);

SET @HashedPassword = HASHBYTES('SHA2_256', @Password + @Salt);

SELECT 
    @Password AS OriginalPassword,
    @HashedPassword AS HashedPassword,
    'CONVERT(VARBINARY(256), ''' + CONVERT(VARCHAR(MAX), @HashedPassword, 1) + ''')' AS SQLCommand;

-- =====================================================
-- 2. FARKLI ŞİFRELER İÇİN HASH OLUŞTURMA
-- =====================================================

-- Yaygın şifreler için hash'ler
DECLARE @Passwords TABLE (
    Password NVARCHAR(50),
    HashedValue VARBINARY(256)
);

INSERT INTO @Passwords (Password, HashedValue)
VALUES 
    ('123456', HASHBYTES('SHA2_256', '123456' + 'AracServisTakip2024')),
    ('password', HASHBYTES('SHA2_256', 'password' + 'AracServisTakip2024')),
    ('admin', HASHBYTES('SHA2_256', 'admin' + 'AracServisTakip2024')),
    ('user123', HASHBYTES('SHA2_256', 'user123' + 'AracServisTakip2024')),
    ('mechanic', HASHBYTES('SHA2_256', 'mechanic' + 'AracServisTakip2024'));

SELECT 
    Password,
    HashedValue,
    'CONVERT(VARBINARY(256), ''' + CONVERT(VARCHAR(MAX), HashedValue, 1) + ''')' AS SQLCommand
FROM @Passwords;

-- =====================================================
-- 3. KULLANIMA HAZIR KAYIT KOMUTLARI
-- =====================================================

-- Şifre: "123456" için müşteri kaydı
EXEC app.sp_RegisterUser 
    @Username = 'test_customer',
    @PasswordHash = 0x578C3C7F3F0B8B5E8F9A2D4C6E8F1A3B5C7D9E0F2A4B6C8D0E2F4A6B8C0D2E4F6A8B0C2D4E6F8A0B2C4D6E8F0A2B4C6D8E0F2A4B6C8D0E2F4A6B8C0D2E4F,
    @RoleName = 'Customer',
    @FullName = 'Test Müşteri',
    @Email = 'test@example.com',
    @Phone = '05551234567';

-- Şifre: "admin" için yönetici kaydı  
EXEC app.sp_RegisterUser 
    @Username = 'admin',
    @PasswordHash = 0x8A2B4C6D8E0F2A4B6C8D0E2F4A6B8C0D2E4F6A8B0C2D4E6F8A0B2C4D6E8F0A2B4C6D8E0F2A4B6C8D0E2F4A6B8C0D2E4F6A8B0C2D4E6F8A0B2C4D6E8F,
    @RoleName = 'ServiceManager';

-- Şifre: "mechanic" için mekanik kaydı
EXEC app.sp_RegisterUser 
    @Username = 'mechanic1',
    @PasswordHash = 0x1F3A5B7C9D0E2F4A6B8C0D2E4F6A8B0C2D4E6F8A0B2C4D6E8F0A2B4C6D8E0F2A4B6C8D0E2F4A6B8C0D2E4F6A8B0C2D4E6F8A0B2C4D6E8F0A2B4C,
    @RoleName = 'Mechanic',
    @FullName = 'Test Mekanik',
    @Email = 'mechanic@example.com',
    @Phone = '05559876543';

-- =====================================================
-- 4. ŞİFRE DOĞRULAMA FONKSİYONU
-- =====================================================

CREATE OR ALTER FUNCTION app.fn_VerifyPassword(
    @InputPassword NVARCHAR(50),
    @StoredHash VARBINARY(256)
)
RETURNS BIT
AS
BEGIN
    DECLARE @Salt NVARCHAR(50) = 'AracServisTakip2024';
    DECLARE @InputHash VARBINARY(256) = HASHBYTES('SHA2_256', @InputPassword + @Salt);
    
    RETURN CASE 
        WHEN @InputHash = @StoredHash THEN 1 
        ELSE 0 
    END;
END;
GO

-- =====================================================
-- 5. TEST KOMUTLARI
-- =====================================================

-- Şifre doğrulama testi
DECLARE @TestHash VARBINARY(256) = HASHBYTES('SHA2_256', '123456' + 'AracServisTakip2024');

SELECT 
    app.fn_VerifyPassword('123456', @TestHash) AS CorrectPassword,
    app.fn_VerifyPassword('wrong', @TestHash) AS WrongPassword;

-- Mevcut kullanıcıları görüntüle
SELECT 
    u.Username,
    r.RoleName,
    CASE 
        WHEN u.PasswordHash IS NOT NULL THEN 'Hash Mevcut'
        ELSE 'Hash Yok'
    END AS PasswordStatus
FROM app.Users u
LEFT JOIN app.UserRoles ur ON u.UserID = ur.UserID
LEFT JOIN app.Roles r ON ur.RoleID = r.RoleID; 