USE [VehicleMaintenance];
GO

-- =====================================================
-- KULLANICI ŞİFRELERİNİ KONTROL ETME
-- =====================================================

-- Son kayıt olan kullanıcıları göster
SELECT TOP 5
    u.UserID,
    u.Username,
    r.RoleName,
    c.FullName AS CustomerName,
    c.Email AS CustomerEmail,
    LEN(u.PasswordHash) AS PasswordHashLength,
    CASE 
        WHEN u.PasswordHash IS NOT NULL THEN 'Hash Mevcut'
        ELSE 'Hash Yok'
    END AS PasswordStatus
FROM app.Users u
LEFT JOIN app.UserRoles ur ON u.UserID = ur.UserID
LEFT JOIN app.Roles r ON ur.RoleID = r.RoleID
LEFT JOIN app.Customers c ON u.CustomerID = c.CustomerID
ORDER BY u.UserID DESC;

-- Şifre hash'lerinin ilk birkaç karakterini göster (debug için)
SELECT TOP 5
    u.Username,
    LEFT(CONVERT(VARCHAR(MAX), u.PasswordHash), 20) AS PasswordHashStart,
    LEN(u.PasswordHash) AS HashLength
FROM app.Users u
ORDER BY u.UserID DESC;

-- BCrypt hash pattern kontrolü (BCrypt $2a$ ile başlar)
SELECT 
    u.Username,
    CASE 
        WHEN CONVERT(VARCHAR(MAX), u.PasswordHash) LIKE '$2a$%' THEN 'BCrypt Hash'
        WHEN CONVERT(VARCHAR(MAX), u.PasswordHash) LIKE '$2b$%' THEN 'BCrypt Hash'
        WHEN LEN(u.PasswordHash) = 60 THEN 'Possible BCrypt'
        ELSE 'Other Hash Type'
    END AS HashType,
    LEN(u.PasswordHash) AS HashLength
FROM app.Users u
ORDER BY u.UserID DESC; 