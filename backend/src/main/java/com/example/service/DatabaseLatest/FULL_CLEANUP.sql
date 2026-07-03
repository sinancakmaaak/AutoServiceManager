USE [VehicleMaintenance];
GO

-- 1. Tüm güvenlik politikalarını kapat
DECLARE @sql NVARCHAR(MAX) = '';
SELECT @sql = @sql + 'ALTER SECURITY POLICY ' + SCHEMA_NAME(schema_id) + '.' + name + ' WITH (STATE = OFF); DROP SECURITY POLICY ' + SCHEMA_NAME(schema_id) + '.' + name + ';' + CHAR(13)
FROM sys.security_policies;

IF LEN(@sql) > 0
BEGIN
    EXEC sp_executesql @sql;
    PRINT 'Tüm güvenlik politikaları kaldırıldı';
END
GO

-- 2. Tüm fonksiyonları kaldır (güvenlik fonksiyonları)
DECLARE @dropFunctions NVARCHAR(MAX) = '';
SELECT @dropFunctions = @dropFunctions + 'DROP FUNCTION ' + SCHEMA_NAME(schema_id) + '.' + name + ';' + CHAR(13)
FROM sys.objects 
WHERE type = 'FN' AND schema_id = SCHEMA_ID('app')
  AND name LIKE '%Filter%' OR name LIKE '%Security%' OR name LIKE '%RLS%';

IF LEN(@dropFunctions) > 0
BEGIN
    EXEC sp_executesql @dropFunctions;
    PRINT 'Güvenlik fonksiyonları kaldırıldı';
END
GO

-- 3. Kontrol
SELECT 'Security Policies' as Type, name, is_enabled FROM sys.security_policies
UNION ALL
SELECT 'Functions' as Type, name, 1 FROM sys.objects WHERE type = 'FN' AND schema_id = SCHEMA_ID('app');
GO

PRINT 'Temizlik tamamlandı! Artık kayıt işlemi çalışmalı!'; 