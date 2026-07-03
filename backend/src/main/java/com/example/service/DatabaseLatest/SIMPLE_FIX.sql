USE [VehicleMaintenance];
GO

-- Basit çözüm: Tüm güvenlik politikalarını kapat
ALTER SECURITY POLICY app.CustomerFilterPolicy WITH (STATE = OFF);
GO

-- Kontrol et
SELECT name, is_enabled FROM sys.security_policies;
GO 