USE [VehicleMaintenance];
GO

-- =====================================================
-- STORED PROCEDURE TEST KODLARI
-- =====================================================

-- 1. Önce mevcut test kullanıcısını temizle
PRINT '1. Mevcut test kullanıcısını temizliyorum...';
DELETE FROM app.UserRoles WHERE UserID IN (SELECT UserID FROM app.Users WHERE Username = 'testsp');
DELETE FROM app.Users WHERE Username = 'testsp';
DELETE FROM app.Customers WHERE Email = 'testsp@example.com';

-- 2. BCrypt hash (Spring Security ile uyumlu)
DECLARE @TestHash NVARCHAR(MAX) = '$2a$10$N9qo8uLOickgx2ZMRZoMye7I6ZqO7lgGA8UU7OV0hZlip6/dMhpgi';
PRINT '2. BCrypt hash hazırlandı: ' + LEFT(@TestHash, 20) + '...';

-- 3. Stored procedure ile kullanıcı kaydet
PRINT '3. Stored procedure ile kullanıcı kaydediliyor...';
BEGIN TRY
    EXEC app.sp_SimpleRegister 
        @Username = 'testsp',
        @PasswordHash = @TestHash,
        @RoleName = 'Customer',
        @FullName = 'Test SP User',
        @Email = 'testsp@example.com',
        @Phone = '05551234567';
    
    PRINT '✓ Kullanıcı başarıyla kaydedildi!';
END TRY
BEGIN CATCH
    PRINT '✗ HATA: ' + ERROR_MESSAGE();
END CATCH

-- 4. Kaydedilen kullanıcıyı kontrol et
PRINT '4. Kaydedilen kullanıcı kontrol ediliyor...';
SELECT 
    u.UserID,
    u.Username,
    r.RoleName,
    c.FullName AS CustomerName,
    c.Email,
    c.Phone,
    LEN(u.PasswordHash) AS PasswordHashLength,
    CASE 
        WHEN u.PasswordHash IS NOT NULL THEN 'Hash mevcut'
        ELSE 'Hash YOK!'
    END AS HashStatus,
    -- Hash'in ilk 20 karakterini göster (debug için)
    LEFT(CONVERT(VARCHAR(MAX), u.PasswordHash), 20) AS HashStart
FROM app.Users u
LEFT JOIN app.UserRoles ur ON u.UserID = ur.UserID
LEFT JOIN app.Roles r ON ur.RoleID = r.RoleID
LEFT JOIN app.Customers c ON u.CustomerID = c.CustomerID
WHERE u.Username = 'testsp';

-- 5. Hash formatını kontrol et
PRINT '5. Hash formatı kontrol ediliyor...';
DECLARE @StoredHash VARBINARY(256);
DECLARE @StoredHashAsString NVARCHAR(MAX);

SELECT @StoredHash = PasswordHash FROM app.Users WHERE Username = 'testsp';

IF @StoredHash IS NOT NULL
BEGIN
    -- VARBINARY'yi String'e çevir
    SET @StoredHashAsString = CONVERT(NVARCHAR(MAX), @StoredHash);
    
    PRINT 'Stored Hash Length: ' + CAST(LEN(@StoredHashAsString) AS VARCHAR(10));
    PRINT 'Stored Hash Start: ' + LEFT(@StoredHashAsString, 30);
    PRINT 'Original Hash: ' + LEFT(@TestHash, 30);
    
    -- Hash'ler eşleşiyor mu?
    IF @StoredHashAsString = @TestHash
        PRINT '✓ Hash''ler EŞLEŞIYOR - Login çalışacak!';
    ELSE
        PRINT '✗ Hash''ler EŞLEŞMIYOR - Login çalışmayacak!';
END
ELSE
BEGIN
    PRINT '✗ Hash kaydedilmemiş!';
END

-- 6. Tüm kullanıcıları listele (debug için)
PRINT '6. Tüm kullanıcılar:';
SELECT 
    u.UserID,
    u.Username,
    r.RoleName,
    CASE 
        WHEN u.CustomerID IS NOT NULL THEN c.FullName
        WHEN u.MechanicID IS NOT NULL THEN m.FullName
        ELSE 'Admin'
    END AS FullName,
    CASE 
        WHEN u.PasswordHash IS NOT NULL THEN 'Hash var'
        ELSE 'Hash YOK'
    END AS HashStatus
FROM app.Users u
LEFT JOIN app.UserRoles ur ON u.UserID = ur.UserID
LEFT JOIN app.Roles r ON ur.RoleID = r.RoleID
LEFT JOIN app.Customers c ON u.CustomerID = c.CustomerID
LEFT JOIN app.Mechanics m ON u.MechanicID = m.MechanicID
ORDER BY u.UserID;

PRINT '=== TEST TAMAMLANDI ===';

-- =====================================================
-- BONUS: LOGIN TEST (Manuel)
-- =====================================================
PRINT '';
PRINT '=== LOGIN TEST İÇİN ===';
PRINT 'Username: testsp';
PRINT 'Password: test123';
PRINT 'Bu bilgilerle frontend''den login deneyin!'; 