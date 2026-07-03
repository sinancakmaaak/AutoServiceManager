USE [VehicleMaintenance];
GO

-- =====================================================
-- TEST KULLANICISI OLUŞTURMA (LOGIN TEST İÇİN)
-- =====================================================

-- Önce test kullanıcısını sil (varsa)
DELETE FROM app.UserRoles WHERE UserID IN (SELECT UserID FROM app.Users WHERE Username = 'testuser');
DELETE FROM app.Users WHERE Username = 'testuser';
DELETE FROM app.Customers WHERE Email = 'testuser@example.com';

-- Test müşteri oluştur
INSERT INTO app.Customers (FullName, Email, Phone, CreatedAt)
VALUES ('Test User', 'testuser@example.com', '05551234567', GETDATE());

DECLARE @CustomerID INT = SCOPE_IDENTITY();

-- Test kullanıcı oluştur (BCrypt hash: $2a$10$... formatında)
-- Şifre: "123456" için BCrypt hash
INSERT INTO app.Users (Username, PasswordHash, CustomerID, MechanicID)
VALUES ('testuser', CONVERT(VARBINARY(256), '$2a$10$N9qo8uLOickgx2ZMRZoMye7I6ZqO7lgGA8UU7OV0hZlip6/dMhpgi'), @CustomerID, NULL);

DECLARE @UserID INT = SCOPE_IDENTITY();

-- Customer rolü ata
DECLARE @RoleID INT = (SELECT RoleID FROM app.Roles WHERE RoleName = 'Customer');
INSERT INTO app.UserRoles (UserID, RoleID)
VALUES (@UserID, @RoleID);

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
WHERE u.Username = 'testuser';

PRINT 'Test kullanıcısı oluşturuldu:';
PRINT 'Username: testuser';
PRINT 'Password: 123456';
PRINT 'Role: Customer'; 