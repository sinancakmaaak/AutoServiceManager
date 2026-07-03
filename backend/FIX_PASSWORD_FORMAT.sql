USE [VehicleMaintenance];
GO

-- =====================================================
-- ŞİFRE FORMATI DÜZELTME
-- =====================================================

-- 1. Mevcut şifreyi kontrol et
PRINT '1. Mevcut şifre kontrol ediliyor...';
SELECT 
    Username,
    CONVERT(VARCHAR(MAX), PasswordHash) AS CurrentPassword,
    LEN(PasswordHash) AS PasswordLength,
    DATALENGTH(PasswordHash) AS PasswordBytes
FROM app.Users 
WHERE Username = 'testplain';

-- 2. Şifreyi düzelt - tam olarak "test123" string'i olarak kaydet
PRINT '2. Şifre düzeltiliyor...';
UPDATE app.Users 
SET PasswordHash = CONVERT(VARBINARY(256), 'test123')
WHERE Username = 'testplain';

-- 3. Düzeltilmiş şifreyi kontrol et
PRINT '3. Düzeltilmiş şifre kontrol ediliyor...';
SELECT 
    Username,
    CONVERT(VARCHAR(MAX), PasswordHash) AS FixedPassword,
    LEN(PasswordHash) AS PasswordLength,
    CASE 
        WHEN CONVERT(VARCHAR(MAX), PasswordHash) = 'test123' THEN 'DOĞRU'
        ELSE 'YANLIŞ'
    END AS PasswordCheck
FROM app.Users 
WHERE Username = 'testplain';

-- 4. Test için başka bir kullanıcı oluştur
PRINT '4. Test kullanıcısı oluşturuluyor...';

-- Temizlik
DELETE FROM app.UserRoles WHERE UserID IN (SELECT UserID FROM app.Users WHERE Username = 'simpletest');
DELETE FROM app.Users WHERE Username = 'simpletest';

-- Basit kullanıcı oluştur
INSERT INTO app.Users (Username, PasswordHash)
VALUES ('simpletest', CONVERT(VARBINARY(256), '123'));

-- Role ata
DECLARE @UserID INT = (SELECT UserID FROM app.Users WHERE Username = 'simpletest');
DECLARE @RoleID INT = (SELECT RoleID FROM app.Roles WHERE RoleName = 'Customer');

INSERT INTO app.UserRoles (UserID, RoleID)
VALUES (@UserID, @RoleID);

-- Kontrol et
SELECT 
    u.Username,
    CONVERT(VARCHAR(MAX), u.PasswordHash) AS Password,
    r.RoleName
FROM app.Users u
LEFT JOIN app.UserRoles ur ON u.UserID = ur.UserID
LEFT JOIN app.Roles r ON ur.RoleID = r.RoleID
WHERE u.Username IN ('testplain', 'simpletest');

PRINT '=== ŞİFRE DÜZELTME TAMAMLANDI ===';
PRINT 'Test kullanıcıları:';
PRINT '1. Username: testplain, Password: test123';
PRINT '2. Username: simpletest, Password: 123'; 