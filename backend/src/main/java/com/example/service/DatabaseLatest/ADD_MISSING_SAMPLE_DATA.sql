USE VehicleMaintenance;
GO

SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;
GO

-- Insert only missing vehicle models (Toyota Corolla already exists with ModelID=1)
INSERT INTO app.VehicleModels (Brand, ModelName)
VALUES 
    ('Honda', 'Civic'),
    ('BMW', '3 Series'),
    ('Mercedes', 'C-Class'),
    ('Volkswagen', 'Golf'),
    ('Ford', 'Focus'),
    ('Renault', 'Megane'),
    ('Peugeot', '308'),
    ('Hyundai', 'i30'),
    ('Kia', 'Ceed');

-- Insert vehicles using existing ModelIDs (1=Toyota Corolla, 2=Honda Civic, etc.)
INSERT INTO app.Vehicles (CustomerID, VIN, PlateNumber, ModelID, Year, Mileage)
VALUES 
    (1, 'JT2BF28K0X0123456', '34ABC123', 1, 2020, 25000),
    (1, 'JHMFC36457S123456', '06DEF456', 2, 2019, 35000),
    (2, 'WBAFR1C50BC123456', '35GHI789', 3, 2021, 15000),
    (3, 'WDD2050461A123456', '16JKL012', 4, 2020, 28000),
    (3, 'WVWZZZ1JZ8W123456', '07MNO345', 5, 2018, 45000),
    (4, 'WF0AXXGCDA123456', '42PQR678', 6, 2019, 32000),
    (5, 'VF1BA0K0555123456', '01STU901', 7, 2020, 22000);

-- Insert service requests using existing VehicleIDs and MaintenanceTypeIDs
INSERT INTO app.ServiceRequests (VehicleID, MaintenanceTypeID, RequestDate, Notes, Status)
VALUES 
    (1, 1, '2024-01-15 09:00:00', 'Rutin genel bakım talebi', 'Pending'),
    (2, 2, '2024-01-16 10:30:00', 'Yağ değişimi gerekli', 'In Progress'),
    (3, 3, '2024-01-17 14:00:00', 'Fren sesi geliyor', 'Completed'),
    (4, 4, '2024-01-18 11:00:00', 'Kış lastiği takılacak', 'Pending'),
    (5, 5, '2024-01-19 08:30:00', 'Akü bitik, değişim gerekli', 'In Progress'),
    (6, 6, '2024-01-20 13:00:00', 'Klima soğutmuyor', 'Pending'),
    (7, 7, '2024-01-21 15:30:00', 'Motor titreşimi var', 'Completed');

-- Insert appointments using existing RequestIDs and MechanicIDs
INSERT INTO app.Appointments (RequestID, MechanicID, ScheduledFor, Notes)
VALUES 
    (1, 1, '2024-01-22 09:00:00', 'Genel bakım randevusu'),
    (2, 1, '2024-01-22 11:00:00', 'Yağ değişimi'),
    (3, 3, '2024-01-23 10:00:00', 'Fren bakımı tamamlandı'),
    (4, 1, '2024-01-24 14:00:00', 'Lastik değişimi'),
    (5, 4, '2024-01-25 09:30:00', 'Akü değişimi'),
    (6, 1, '2024-01-26 13:00:00', 'Klima bakımı'),
    (7, 2, '2024-01-27 08:00:00', 'Motor onarımı tamamlandı');

-- Insert service orders using existing RequestIDs and MechanicIDs
INSERT INTO app.ServiceOrders (RequestID, MechanicID, OrderDate, TotalCost)
VALUES 
    (3, 3, '2024-01-17 14:00:00', 250.00),
    (7, 2, '2024-01-21 15:30:00', 650.00);

-- Insert service order parts using existing OrderIDs and PartIDs
INSERT INTO app.ServiceOrderParts (OrderID, PartID, Quantity, UnitPrice)
VALUES 
    (1, 2, 1, 120.00),
    (1, 8, 2, 95.50),
    (2, 1, 1, 45.50),
    (2, 3, 1, 35.75),
    (2, 10, 1, 85.75);

-- Insert invoices using existing OrderIDs
INSERT INTO app.Invoices (OrderID, InvoiceDate, Subtotal, Tax)
VALUES 
    (1, '2024-01-17 17:00:00', 250.00, 45.00),
    (2, '2024-01-22 13:00:00', 650.00, 117.00);

-- Insert payments using existing InvoiceIDs
INSERT INTO app.Payments (InvoiceID, PaidDate, Amount, Method)
VALUES 
    (1, '2024-01-17 17:15:00', 295.00, 'Credit Card'),
    (2, '2024-01-22 13:30:00', 767.00, 'Cash');

PRINT 'Missing sample data added successfully!'; 