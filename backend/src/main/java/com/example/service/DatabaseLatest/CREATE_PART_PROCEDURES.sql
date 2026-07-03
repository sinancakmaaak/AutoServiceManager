USE VehicleMaintenance;
GO

SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;
GO

-- Drop existing procedures if they exist
IF OBJECT_ID('app.sp_AddPart', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_AddPart;
GO

IF OBJECT_ID('app.sp_GetPartById', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_GetPartById;
GO

IF OBJECT_ID('app.sp_ListParts', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_ListParts;
GO

-- Create sp_AddPart
CREATE PROCEDURE app.sp_AddPart
    @PartName NVARCHAR(100),
    @Manufacturer NVARCHAR(100),
    @StockQuantity INT,
    @UnitPrice DECIMAL(10,2)
AS
BEGIN
    SET NOCOUNT ON;
    
    DECLARE @NewPartID INT;
    
    INSERT INTO app.Parts (PartName, Manufacturer, UnitCost, CreatedAt)
    VALUES (@PartName, @Manufacturer, @UnitPrice, SYSUTCDATETIME());
    
    SET @NewPartID = SCOPE_IDENTITY();
    
    -- Add to inventory
    INSERT INTO app.Inventory (PartID, QuantityOnHand, ReorderLevel)
    VALUES (@NewPartID, @StockQuantity, 5);
    
    SELECT @NewPartID as PartID;
END;
GO

-- Create sp_GetPartById
CREATE PROCEDURE app.sp_GetPartById
    @PartID INT
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        p.PartID,
        p.PartName,
        p.Manufacturer,
        ISNULL(i.QuantityOnHand, 0) as StockQuantity,
        p.UnitCost as UnitPrice
    FROM app.Parts p
    LEFT JOIN app.Inventory i ON p.PartID = i.PartID
    WHERE p.PartID = @PartID;
END;
GO

-- Create sp_ListParts
CREATE PROCEDURE app.sp_ListParts
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        p.PartID,
        p.PartName,
        p.Manufacturer,
        ISNULL(i.QuantityOnHand, 0) as StockQuantity,
        p.UnitCost as UnitPrice
    FROM app.Parts p
    LEFT JOIN app.Inventory i ON p.PartID = i.PartID
    ORDER BY p.PartName;
END;
GO

-- Create inventory procedures
IF OBJECT_ID('app.sp_UpsertInventory', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_UpsertInventory;
GO

IF OBJECT_ID('app.sp_GetInventoryByPartId', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_GetInventoryByPartId;
GO

IF OBJECT_ID('app.sp_ListInventory', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_ListInventory;
GO

CREATE PROCEDURE app.sp_UpsertInventory
    @PartID INT,
    @QuantityOnHand INT,
    @ReorderLevel INT
AS
BEGIN
    SET NOCOUNT ON;
    
    IF EXISTS (SELECT 1 FROM app.Inventory WHERE PartID = @PartID)
    BEGIN
        UPDATE app.Inventory 
        SET QuantityOnHand = @QuantityOnHand, 
            ReorderLevel = @ReorderLevel
        WHERE PartID = @PartID;
    END
    ELSE
    BEGIN
        INSERT INTO app.Inventory (PartID, QuantityOnHand, ReorderLevel)
        VALUES (@PartID, @QuantityOnHand, @ReorderLevel);
    END
END;
GO

CREATE PROCEDURE app.sp_GetInventoryByPartId
    @PartID INT
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        i.InventoryID,
        i.PartID,
        i.QuantityOnHand,
        i.ReorderLevel
    FROM app.Inventory i
    WHERE i.PartID = @PartID;
END;
GO

CREATE PROCEDURE app.sp_ListInventory
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        i.InventoryID,
        i.PartID,
        i.QuantityOnHand,
        i.ReorderLevel
    FROM app.Inventory i
    ORDER BY i.PartID;
END;
GO

-- Create ServiceOrderPart procedures
IF OBJECT_ID('app.sp_AddServiceOrderPart', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_AddServiceOrderPart;
GO

IF OBJECT_ID('app.sp_ListOrderParts', 'P') IS NOT NULL
    DROP PROCEDURE app.sp_ListOrderParts;
GO

CREATE PROCEDURE app.sp_AddServiceOrderPart
    @OrderID INT,
    @PartID INT,
    @Quantity INT
AS
BEGIN
    SET NOCOUNT ON;
    
    DECLARE @UnitPrice DECIMAL(10,2);
    
    SELECT @UnitPrice = UnitCost FROM app.Parts WHERE PartID = @PartID;
    
    INSERT INTO app.ServiceOrderParts (OrderID, PartID, Quantity, UnitPrice)
    VALUES (@OrderID, @PartID, @Quantity, @UnitPrice);
END;
GO

CREATE PROCEDURE app.sp_ListOrderParts
    @OrderID INT
AS
BEGIN
    SET NOCOUNT ON;
    
    SELECT 
        sop.OrderID,
        sop.PartID,
        sop.Quantity,
        sop.UnitPrice
    FROM app.ServiceOrderParts sop
    WHERE sop.OrderID = @OrderID;
END;
GO

PRINT 'Part and Inventory stored procedures created successfully!'; 