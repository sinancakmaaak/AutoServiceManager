USE VehicleMaintenance;
GO

SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;
GO

-- Insert sample customers (using actual column names: CustomerID, FullName, Email, Phone, CreatedAt, TCNo)
INSERT INTO app.Customers (FullName, Email, Phone, TCNo)
VALUES 
    ('Ahmet Yılmaz', 'ahmet.yilmaz@email.com', '05551234567', CONVERT(varbinary(max), '12345678901')),
    ('Mehmet Demir', 'mehmet.demir@email.com', '05552345678', CONVERT(varbinary(max), '23456789012')),
    ('Ayşe Kaya', 'ayse.kaya@email.com', '05553456789', CONVERT(varbinary(max), '34567890123')),
    ('Fatma Özkan', 'fatma.ozkan@email.com', '05554567890', CONVERT(varbinary(max), '45678901234')),
    ('Ali Çelik', 'ali.celik@email.com', '05555678901', CONVERT(varbinary(max), '56789012345'));

-- Insert vehicle models (using actual column names: ModelID, Brand, ModelName - no Year column)
INSERT INTO app.VehicleModels (Brand, ModelName)
VALUES 
    ('Toyota', 'Corolla'),
    ('Honda', 'Civic'),
    ('BMW', '3 Series'),
    ('Mercedes', 'C-Class'),
    ('Volkswagen', 'Golf'),
    ('Ford', 'Focus'),
    ('Renault', 'Megane'),
    ('Peugeot', '308'),
    ('Hyundai', 'i30'),
    ('Kia', 'Ceed');

-- Insert vehicles (Year column is in Vehicles table)
INSERT INTO app.Vehicles (CustomerID, VIN, PlateNumber, ModelID, Year, Mileage)
VALUES 
    (1, 'JT2BF28K0X0123456', '34ABC123', 1, 2020, 25000),
    (1, 'JHMFC36457S123456', '06DEF456', 2, 2019, 35000),
    (2, 'WBAFR1C50BC123456', '35GHI789', 3, 2021, 15000),
    (3, 'WDD2050461A123456', '16JKL012', 4, 2020, 28000),
    (3, 'WVWZZZ1JZ8W123456', '07MNO345', 5, 2018, 45000),
    (4, 'WF0AXXGCDA123456', '42PQR678', 6, 2019, 32000),
    (5, 'VF1BA0K0555123456', '01STU901', 7, 2020, 22000);

-- Insert parts
INSERT INTO app.Parts (PartName, Manufacturer, UnitCost)
VALUES 
    ('Motor Yağı 5W-30', 'Castrol', 45.50),
    ('Fren Balata Takımı', 'Bosch', 120.00),
    ('Hava Filtresi', 'Mann Filter', 35.75),
    ('Yakıt Filtresi', 'Mahle', 28.90),
    ('Amortisör', 'Sachs', 180.00),
    ('Lastik 205/55R16', 'Michelin', 350.00),
    ('Akü 12V 60Ah', 'Varta', 280.00),
    ('Fren Diski', 'Brembo', 95.50),
    ('Buji Takımı', 'NGK', 65.00),
    ('Timing Belt', 'Gates', 85.75),
    ('Radyatör', 'Valeo', 220.00),
    ('Klima Filtresi', 'Fram', 42.30);

-- Insert inventory
INSERT INTO app.Inventory (PartID, QuantityOnHand, ReorderLevel)
VALUES 
    (1, 50, 10),
    (2, 25, 5),
    (3, 30, 8),
    (4, 20, 5),
    (5, 15, 3),
    (6, 40, 8),
    (7, 12, 3),
    (8, 20, 4),
    (9, 35, 7),
    (10, 18, 4),
    (11, 8, 2),
    (12, 25, 6);

-- Insert maintenance types (using actual column names: MaintenanceTypeID, TypeName, BaseCost - no Description column)
INSERT INTO app.MaintenanceTypes (TypeName, BaseCost)
VALUES 
    ('Genel Bakım', 150.00),
    ('Yağ Değişimi', 80.00),
    ('Fren Bakımı', 200.00),
    ('Lastik Değişimi', 400.00),
    ('Akü Değişimi', 300.00),
    ('Klima Bakımı', 120.00),
    ('Motor Arızası', 500.00);

-- Insert mechanics (using actual column names: MechanicID, FullName, Email, Phone, HireDate, Active)
INSERT INTO app.Mechanics (FullName, Email, Phone, HireDate, Active)
VALUES 
    ('Osman Mechanic', 'osman.mechanic@service.com', '05321234567', '2020-01-15', 1),
    ('Hasan Usta', 'hasan.usta@service.com', '05322345678', '2019-03-20', 1),
    ('İbrahim Tamirci', 'ibrahim.tamirci@service.com', '05323456789', '2021-06-10', 1),
    ('Mustafa Teknisyen', 'mustafa.teknisyen@service.com', '05324567890', '2020-09-05', 1);

-- Insert service requests
INSERT INTO app.ServiceRequests (VehicleID, MaintenanceTypeID, RequestDate, Notes, Status)
VALUES 
    (1, 1, '2024-01-15 09:00:00', 'Rutin genel bakım talebi', 'Pending'),
    (2, 2, '2024-01-16 10:30:00', 'Yağ değişimi gerekli', 'In Progress'),
    (3, 3, '2024-01-17 14:00:00', 'Fren sesi geliyor', 'Completed'),
    (4, 4, '2024-01-18 11:00:00', 'Kış lastiği takılacak', 'Pending'),
    (5, 5, '2024-01-19 08:30:00', 'Akü bitik, değişim gerekli', 'In Progress'),
    (6, 6, '2024-01-20 13:00:00', 'Klima soğutmuyor', 'Pending'),
    (7, 7, '2024-01-21 15:30:00', 'Motor titreşimi var', 'Completed');

-- Insert appointments (using actual column names: AppointmentID, RequestID, MechanicID, ScheduledFor, Notes)
INSERT INTO app.Appointments (RequestID, MechanicID, ScheduledFor, Notes)
VALUES 
    (1, 1, '2024-01-22 09:00:00', 'Genel bakım randevusu'),
    (2, 1, '2024-01-22 11:00:00', 'Yağ değişimi'),
    (3, 3, '2024-01-23 10:00:00', 'Fren bakımı tamamlandı'),
    (4, 1, '2024-01-24 14:00:00', 'Lastik değişimi'),
    (5, 4, '2024-01-25 09:30:00', 'Akü değişimi'),
    (6, 1, '2024-01-26 13:00:00', 'Klima bakımı'),
    (7, 2, '2024-01-27 08:00:00', 'Motor onarımı tamamlandı');

-- Insert service orders (using actual column names: OrderID, RequestID, MechanicID, OrderDate, TotalCost - no StartDate, EndDate, Status)
INSERT INTO app.ServiceOrders (RequestID, MechanicID, OrderDate, TotalCost)
VALUES 
    (3, 3, '2024-01-17 14:00:00', 250.00),
    (7, 2, '2024-01-21 15:30:00', 650.00);

-- Insert service order parts (using actual column names: SOPartID, OrderID, PartID, Quantity, UnitPrice)
INSERT INTO app.ServiceOrderParts (OrderID, PartID, Quantity, UnitPrice)
VALUES 
    (1, 2, 1, 120.00),
    (1, 8, 2, 95.50),
    (2, 1, 1, 45.50),
    (2, 3, 1, 35.75),
    (2, 10, 1, 85.75);

-- Insert invoices (using actual column names: InvoiceID, OrderID, InvoiceDate, Subtotal, Tax, Total - no Status, Total is computed)
INSERT INTO app.Invoices (OrderID, InvoiceDate, Subtotal, Tax)
VALUES 
    (1, '2024-01-17 17:00:00', 250.00, 45.00),
    (2, '2024-01-22 13:00:00', 650.00, 117.00);

-- Insert payments (using actual column names: PaymentID, InvoiceID, PaidDate, Amount, Method, EncryptedCC)
INSERT INTO app.Payments (InvoiceID, PaidDate, Amount, Method)
VALUES 
    (1, '2024-01-17 17:15:00', 295.00, 'Credit Card'),
    (2, '2024-01-22 13:30:00', 767.00, 'Cash');

PRINT 'Sample data inserted successfully!'; 