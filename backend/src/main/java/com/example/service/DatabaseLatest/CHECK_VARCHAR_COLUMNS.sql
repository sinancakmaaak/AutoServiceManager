-- CHECK_VARCHAR_COLUMNS.sql
-- VARCHAR sütunlarını kontrol et

USE VehicleMaintenance;
GO

-- VARCHAR sütunlarını listele
SELECT 
    TABLE_NAME, 
    COLUMN_NAME, 
    DATA_TYPE, 
    CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS 
WHERE DATA_TYPE IN ('varchar', 'char', 'text') 
    AND TABLE_SCHEMA = 'app' 
ORDER BY TABLE_NAME, COLUMN_NAME;

PRINT 'VARCHAR sütunları listelendi!'; 