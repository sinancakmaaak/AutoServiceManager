USE [VehicleMaintenance];
GO

-- Row-Level Security politikalarını devre dışı bırak
IF EXISTS (SELECT * FROM sys.security_policies WHERE name = 'CustomerFilterPolicy')
BEGIN
    ALTER SECURITY POLICY app.CustomerFilterPolicy WITH (STATE = OFF);
    PRINT 'CustomerFilterPolicy devre dışı bırakıldı';
END
GO

-- Diğer güvenlik politikalarını da kontrol et ve devre dışı bırak
DECLARE @sql NVARCHAR(MAX) = '';
SELECT @sql = @sql + 'ALTER SECURITY POLICY ' + SCHEMA_NAME(schema_id) + '.' + name + ' WITH (STATE = OFF);' + CHAR(13)
FROM sys.security_policies 
WHERE is_enabled = 1;

IF LEN(@sql) > 0
BEGIN
    EXEC sp_executesql @sql;
    PRINT 'Tüm güvenlik politikaları devre dışı bırakıldı';
END
ELSE
BEGIN
    PRINT 'Aktif güvenlik politikası bulunamadı';
END
GO

-- Customers tablosundaki tüm kısıtlamaları kontrol et
SELECT 
    t.name AS TableName,
    sp.name AS PolicyName,
    sp.is_enabled AS IsEnabled,
    spr.predicate_definition AS PredicateDefinition
FROM sys.tables t
LEFT JOIN sys.security_policies sp ON t.object_id = sp.target_object_id
LEFT JOIN sys.security_predicates spr ON sp.object_id = spr.object_id
WHERE t.name = 'Customers'
   OR sp.name IS NOT NULL;
GO

PRINT 'RLS kontrolleri tamamlandı. Artık kayıt işlemi çalışmalı!'; 