USE [VehicleMaintenance];
GO

-- 1. Customers - CreatedAt NULL kabul eder
CREATE TABLE app.Customers (
    CustomerID    INT IDENTITY(1,1) PRIMARY KEY,
    FullName      NVARCHAR(100) NOT NULL,
    Email         NVARCHAR(150) NOT NULL UNIQUE,
    Phone         NVARCHAR(20),
    CreatedAt     DATETIME2 DEFAULT SYSUTCDATETIME()  -- NOT NULL kaldırıldı
);
GO

-- 2. VehicleModels
CREATE TABLE app.VehicleModels (
    ModelID       INT IDENTITY(1,1) PRIMARY KEY,
    Brand         NVARCHAR(50) NOT NULL,
    ModelName     NVARCHAR(50) NOT NULL,
    CONSTRAINT UQ_VehicleModels_Brand_Model UNIQUE(Brand, ModelName)
);
GO

-- 3. Vehicles
CREATE TABLE app.Vehicles (
    VehicleID     INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID    INT NOT NULL,
    VIN           CHAR(17) NOT NULL UNIQUE,
    PlateNumber   NVARCHAR(10) NOT NULL,
    ModelID       INT NOT NULL,
    Year          SMALLINT NOT NULL,
    Mileage       INT NOT NULL DEFAULT 0,
    CreatedAt     DATETIME2 DEFAULT SYSUTCDATETIME(),  -- NOT NULL kaldırıldı
    CONSTRAINT FK_Vehicles_Customers FOREIGN KEY(CustomerID)
        REFERENCES app.Customers(CustomerID),
    CONSTRAINT FK_Vehicles_Models    FOREIGN KEY(ModelID)
        REFERENCES app.VehicleModels(ModelID)
);
GO

-- 4. Mechanics
CREATE TABLE app.Mechanics (
    MechanicID    INT IDENTITY(1,1) PRIMARY KEY,
    FullName      NVARCHAR(100) NOT NULL,
    Email         NVARCHAR(150) NOT NULL UNIQUE,
    Phone         NVARCHAR(20),
    HireDate      DATE NOT NULL,
    Active        BIT NOT NULL DEFAULT 1
);
GO

-- 5. MaintenanceTypes
CREATE TABLE app.MaintenanceTypes (
    MaintenanceTypeID INT IDENTITY(1,1) PRIMARY KEY,
    TypeName          NVARCHAR(50) NOT NULL UNIQUE,
    BaseCost          DECIMAL(10,2) NOT NULL
);
GO

-- 6. ServiceRequests
CREATE TABLE app.ServiceRequests (
    RequestID        INT IDENTITY(1,1) PRIMARY KEY,
    VehicleID        INT NOT NULL,
    MaintenanceTypeID INT NOT NULL,
    RequestDate      DATETIME2 DEFAULT SYSUTCDATETIME(),  -- NOT NULL kaldırıldı
    Notes            NVARCHAR(500),
    Status           NVARCHAR(20) NOT NULL DEFAULT 'New',
    CONSTRAINT FK_Requests_Vehicles   FOREIGN KEY(VehicleID)
        REFERENCES app.Vehicles(VehicleID),
    CONSTRAINT FK_Requests_MaintTypes FOREIGN KEY(MaintenanceTypeID)
        REFERENCES app.MaintenanceTypes(MaintenanceTypeID)
);
GO

-- 7. ServiceOrders
CREATE TABLE app.ServiceOrders (
    OrderID      INT IDENTITY(1,1) PRIMARY KEY,
    RequestID    INT NOT NULL,
    MechanicID   INT NOT NULL,
    OrderDate    DATETIME2 DEFAULT SYSUTCDATETIME(),  -- NOT NULL kaldırıldı
    TotalCost    DECIMAL(10,2) NOT NULL DEFAULT 0,
    CONSTRAINT FK_Orders_Requests  FOREIGN KEY(RequestID)
        REFERENCES app.ServiceRequests(RequestID),
    CONSTRAINT FK_Orders_Mechanics FOREIGN KEY(MechanicID)
        REFERENCES app.Mechanics(MechanicID)
);
GO

-- 8. Parts
CREATE TABLE app.Parts (
    PartID       INT IDENTITY(1,1) PRIMARY KEY,
    PartName     NVARCHAR(100) NOT NULL,
    Manufacturer NVARCHAR(100),
    UnitCost     DECIMAL(10,2) NOT NULL,
    CreatedAt    DATETIME2 DEFAULT SYSUTCDATETIME()  -- NOT NULL kaldırıldı
);
GO

-- 9. ServiceOrderParts
CREATE TABLE app.ServiceOrderParts (
    SOPartID   INT IDENTITY(1,1) PRIMARY KEY,
    OrderID    INT NOT NULL,
    PartID     INT NOT NULL,
    Quantity   INT NOT NULL CHECK (Quantity > 0),
    UnitPrice  DECIMAL(10,2) NOT NULL,
    CONSTRAINT FK_SOP_Orders FOREIGN KEY(OrderID)
        REFERENCES app.ServiceOrders(OrderID),
    CONSTRAINT FK_SOP_Parts  FOREIGN KEY(PartID)
        REFERENCES app.Parts(PartID)
);
GO

-- 10. Inventory
CREATE TABLE app.Inventory (
    InventoryID    INT IDENTITY(1,1) PRIMARY KEY,
    PartID         INT NOT NULL,
    QuantityOnHand INT NOT NULL DEFAULT 0,
    ReorderLevel   INT NOT NULL DEFAULT 5,
    CONSTRAINT FK_Inventory_Parts FOREIGN KEY(PartID)
        REFERENCES app.Parts(PartID)
);
GO

-- 11. Appointments
CREATE TABLE app.Appointments (
    AppointmentID INT IDENTITY(1,1) PRIMARY KEY,
    RequestID     INT NOT NULL,
    MechanicID    INT NOT NULL,
    ScheduledFor  DATETIME2 NOT NULL,
    Notes         NVARCHAR(300),
    CONSTRAINT FK_Appointments_Requests  FOREIGN KEY(RequestID)
        REFERENCES app.ServiceRequests(RequestID),
    CONSTRAINT FK_Appointments_Mechanics FOREIGN KEY(MechanicID)
        REFERENCES app.Mechanics(MechanicID)
);
GO

-- 12. Invoices
CREATE TABLE app.Invoices (
    InvoiceID   INT IDENTITY(1,1) PRIMARY KEY,
    OrderID     INT NOT NULL,
    InvoiceDate DATETIME2 DEFAULT SYSUTCDATETIME(),  -- NOT NULL kaldırıldı
    Subtotal    DECIMAL(10,2) NOT NULL,
    Tax         DECIMAL(10,2) NOT NULL,
    Total       AS (Subtotal + Tax) PERSISTED,
    CONSTRAINT FK_Invoices_Orders FOREIGN KEY(OrderID)
        REFERENCES app.ServiceOrders(OrderID)
);
GO

-- 13. Payments
CREATE TABLE app.Payments (
    PaymentID   INT IDENTITY(1,1) PRIMARY KEY,
    InvoiceID   INT NOT NULL,
    PaidDate    DATETIME2 DEFAULT SYSUTCDATETIME(),  -- NOT NULL kaldırıldı
    Amount      DECIMAL(10,2) NOT NULL,
    Method      NVARCHAR(30) NOT NULL,
    EncryptedCC VARBINARY(MAX),
    CONSTRAINT FK_Payments_Invoices FOREIGN KEY(InvoiceID)
        REFERENCES app.Invoices(InvoiceID)
);
GO

-- 14. Roles
CREATE TABLE app.Roles (
    RoleID   INT IDENTITY(1,1) PRIMARY KEY,
    RoleName NVARCHAR(50) NOT NULL UNIQUE
);
GO

-- 15. Users
CREATE TABLE app.Users (
    UserID       INT IDENTITY(1,1) PRIMARY KEY,
    Username     NVARCHAR(50) NOT NULL UNIQUE,
    PasswordHash VARBINARY(256) NOT NULL,
    CustomerID   INT NULL,
    MechanicID   INT NULL,
    CONSTRAINT FK_Users_Customers FOREIGN KEY(CustomerID)
        REFERENCES app.Customers(CustomerID),
    CONSTRAINT FK_Users_Mechanics FOREIGN KEY(MechanicID)
        REFERENCES app.Mechanics(MechanicID)
);
GO

-- 16. UserRoles
CREATE TABLE app.UserRoles (
    UserID INT NOT NULL,
    RoleID INT NOT NULL,
    PRIMARY KEY(UserID, RoleID),
    CONSTRAINT FK_UR_Users FOREIGN KEY(UserID)
        REFERENCES app.Users(UserID),
    CONSTRAINT FK_UR_Roles FOREIGN KEY(RoleID)
        REFERENCES app.Roles(RoleID)
);
GO

-- 17. WorkNotes
CREATE TABLE app.WorkNotes (
    NoteID    INT IDENTITY(1,1) PRIMARY KEY,
    OrderID   INT NOT NULL,
    NoteText  NVARCHAR(MAX) NOT NULL,
    CreatedAt DATETIME2 DEFAULT SYSUTCDATETIME(),  -- NOT NULL kaldırıldı
    CONSTRAINT FK_WorkNotes_Orders FOREIGN KEY(OrderID)
        REFERENCES app.ServiceOrders(OrderID)
);
GO

-- 18. Logs
CREATE TABLE app.Logs (
    LogID       INT IDENTITY(1,1) PRIMARY KEY,
    TableName   NVARCHAR(100),
    ActionType  NVARCHAR(10),
    RecordID    INT,
    PerformedAt DATETIME2 DEFAULT SYSUTCDATETIME(),  -- NOT NULL kaldırıldı
    Details     NVARCHAR(400)
);
GO 