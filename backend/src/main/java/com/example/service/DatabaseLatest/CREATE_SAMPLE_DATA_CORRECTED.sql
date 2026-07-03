USE VehicleMaintenance;
GO

-- Insert sample customers
INSERT INTO app.Customers (FirstName, LastName, Email, Phone, Address, tcNo)
VALUES 
    ('Ahmet', 'Yılmaz', 'ahmet.yilmaz@email.com', '05551234567', 'İstanbul, Kadıköy', CONVERT(varbinary(max), '12345678901')),
    ('Mehmet', 'Demir', 'mehmet.demir@email.com', '05552345678', 'Ankara, Çankaya', CONVERT(varbinary(max), '23456789012')),
    ('Ayşe', 'Kaya', 'ayse.kaya@email.com', '05553456789', 'İzmir, Konak', CONVERT(varbinary(max), '34567890123')),
    ('Fatma', 'Özkan', 'fatma.ozkan@email.com', '05554567890', 'Bursa, Osmangazi', CONVERT(varbinary(max), '45678901234')),
    ('Ali', 'Çelik', 'ali.celik@email.com', '05555678901', 'Antalya, Muratpaşa', CONVERT(varbinary(max), '56789012345'));

-- Insert vehicle models
INSERT INTO app.VehicleModels (Brand, Model, Year)
VALUES 
    ('Toyota', 'Corolla', 2020),
    ('Honda', 'Civic', 2019),
    ('BMW', '3 Series', 2021),
    ('Mercedes', 'C-Class', 2020),
    ('Volkswagen', 'Golf', 2018),
    ('Ford', 'Focus', 2019),
    ('Renault', 'Megane', 2020),
    ('Peugeot', '308', 2019),
    ('Hyundai', 'i30', 2021),
    ('Kia', 'Ceed', 2020);

-- Insert vehicles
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

-- Insert maintenance types
INSERT INTO app.MaintenanceTypes (TypeName, Description, EstimatedCost)
VALUES 
    ('Genel Bakım', 'Rutin genel bakım ve kontrol', 150.00),
    ('Yağ Değişimi', 'Motor yağı ve filtre değişimi', 80.00),
    ('Fren Bakımı', 'Fren sistemi kontrolü ve bakımı', 200.00),
    ('Lastik Değişimi', 'Lastik değişimi ve balans ayarı', 400.00),
    ('Akü Değişimi', 'Akü değişimi ve elektrik sistemi kontrolü', 300.00),
    ('Klima Bakımı', 'Klima sistemi temizliği ve bakımı', 120.00),
    ('Motor Arızası', 'Motor arızası teşhis ve onarımı', 500.00);

-- Insert mechanics
INSERT INTO app.Mechanics (FirstName, LastName, Specialization, HourlyRate)
VALUES 
    ('Osman', 'Mechanic', 'Genel Bakım', 75.00),
    ('Hasan', 'Usta', 'Motor Onarımı', 90.00),
    ('İbrahim', 'Tamirci', 'Fren Sistemi', 80.00),
    ('Mustafa', 'Teknisyen', 'Elektrik Sistemi', 85.00);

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

-- Insert appointments
INSERT INTO app.Appointments (RequestID, MechanicID, ScheduledFor, Notes)
VALUES 
    (1, 1, '2024-01-22 09:00:00', 'Genel bakım randevusu'),
    (2, 1, '2024-01-22 11:00:00', 'Yağ değişimi'),
    (3, 3, '2024-01-23 10:00:00', 'Fren bakımı tamamlandı'),
    (4, 1, '2024-01-24 14:00:00', 'Lastik değişimi'),
    (5, 4, '2024-01-25 09:30:00', 'Akü değişimi'),
    (6, 1, '2024-01-26 13:00:00', 'Klima bakımı'),
    (7, 2, '2024-01-27 08:00:00', 'Motor onarımı tamamlandı');

-- Insert service orders
INSERT INTO app.ServiceOrders (RequestID, MechanicID, StartDate, EndDate, TotalCost, Status)
VALUES 
    (3, 3, '2024-01-17 14:00:00', '2024-01-17 16:30:00', 250.00, 'Completed'),
    (7, 2, '2024-01-21 15:30:00', '2024-01-22 12:00:00', 650.00, 'Completed');

-- Insert service order parts
INSERT INTO app.ServiceOrderParts (ServiceOrderID, PartID, QuantityUsed, UnitCost)
VALUES 
    (1, 2, 1, 120.00),
    (1, 8, 2, 95.50),
    (2, 1, 1, 45.50),
    (2, 3, 1, 35.75),
    (2, 10, 1, 85.75);

-- Insert invoices
INSERT INTO app.Invoices (ServiceOrderID, InvoiceDate, TotalAmount, TaxAmount, Status)
VALUES 
    (1, '2024-01-17 17:00:00', 250.00, 45.00, 'Paid'),
    (2, '2024-01-22 13:00:00', 650.00, 117.00, 'Paid');

-- Insert payments
INSERT INTO app.Payments (InvoiceID, PaymentDate, Amount, PaymentMethod)
VALUES 
    (1, '2024-01-17 17:15:00', 295.00, 'Credit Card'),
    (2, '2024-01-22 13:30:00', 767.00, 'Cash');

PRINT 'Sample data inserted successfully!'; 