USE [VehicleMaintenance];
GO

-- =====================================================
-- LOGIN KULLANICISI KONTROL
-- =====================================================

-- 1. testplain kullanıcısını kontrol et
PRINT '1. testplain kullanıcısı kontrol ediliyor...';
SELECT 
    u.UserID,
    u.Username,
    r.RoleName,
    c.FullName AS CustomerName,
    c.Email,
    CONVERT(VARCHAR(MAX), u.PasswordHash) AS PlainPassword,
    LEN(u.PasswordHash) AS PasswordLength
FROM app.Users u
LEFT JOIN app.UserRoles ur ON u.UserID = ur.UserID
LEFT JOIN app.Roles r ON ur.RoleID = r.RoleID
LEFT JOIN app.Customers c ON u.CustomerID = c.CustomerID
WHERE u.Username = 'testplain';

-- 2. Eğer kullanıcı yoksa yeniden oluştur
IF NOT EXISTS (SELECT 1 FROM app.Users WHERE Username = 'testplain')
BEGIN
    PRINT '2. testplain kullanıcısı bulunamadı, yeniden oluşturuluyor...';
    
    -- Temizlik
    DELETE FROM app.UserRoles WHERE UserID IN (SELECT UserID FROM app.Users WHERE Username = 'testplain');
    DELETE FROM app.Users WHERE Username = 'testplain';
    DELETE FROM app.Customers WHERE Email = 'testplain@example.com';
    
    -- Yeniden oluştur
    EXEC app.sp_NoHashRegister 
        @Username = 'testplain',
        @Password = 'test123',
        @RoleName = 'Customer',
        @FullName = 'Test Plain User',
        @Email = 'testplain@example.com',
        @Phone = '05551234567';
        
    PRINT 'testplain kullanıcısı yeniden oluşturuldu!';
END
ELSE
BEGIN
    PRINT '2. testplain kullanıcısı mevcut.';
END

-- 3. Son kontrol
PRINT '3. Final kontrol:';
SELECT 
    u.UserID,
    u.Username,
    r.RoleName,
    CONVERT(VARCHAR(MAX), u.PasswordHash) AS PlainPassword
FROM app.Users u
LEFT JOIN app.UserRoles ur ON u.UserID = ur.UserID
LEFT JOIN app.Roles r ON ur.RoleID = r.RoleID
WHERE u.Username = 'testplain';

-- 4. Tüm kullanıcıları listele
PRINT '4. Tüm kullanıcılar:';
SELECT 
    u.UserID,
    u.Username,
    r.RoleName,
    CASE 
        WHEN u.PasswordHash IS NOT NULL THEN 'Password var'
        ELSE 'Password YOK'
    END AS PasswordStatus
FROM app.Users u
LEFT JOIN app.UserRoles ur ON u.UserID = ur.UserID
LEFT JOIN app.Roles r ON ur.RoleID = r.RoleID
ORDER BY u.UserID;

PRINT '=== KONTROL TAMAMLANDI ===';
PRINT 'Login bilgileri:';
PRINT 'Username: testplain';
PRINT 'Password: test123'; 