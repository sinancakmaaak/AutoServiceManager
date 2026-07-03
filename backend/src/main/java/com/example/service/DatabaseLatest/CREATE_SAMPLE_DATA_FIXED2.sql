-- Sample data for testing the application (FIXED for correct column names)

USE VehicleMaintenance;
GO

-- Insert sample customers (tcNo as varbinary)
INSERT INTO app.Customers (fullName, email, phone, tcNo) VALUES
('Ahmet Yılmaz', 'ahmet.yilmaz@email.com', '0532-123-4567', CONVERT(varbinary(max), '12345678901')),
('Fatma Demir', 'fatma.demir@email.com', '0533-234-5678', CONVERT(varbinary(max), '23456789012')),
('Mehmet Kaya', 'mehmet.kaya@email.com', '0534-345-6789', CONVERT(varbinary(max), '34567890123')),
('Ayşe Özkan', 'ayse.ozkan@email.com', '0535-456-7890', CONVERT(varbinary(max), '45678901234')),
('Ali Çelik', 'ali.celik@email.com', '0536-567-8901', CONVERT(varbinary(max), '56789012345'));

-- Insert sample vehicle models
INSERT INTO app.VehicleModels (brand, modelName) VALUES
('Toyota', 'Corolla'),
('Honda', 'Civic'),
('Volkswagen', 'Golf'),
('BMW', '3 Serisi'),
('Mercedes-Benz', 'C-Class'),
('Audi', 'A4'),
('Ford', 'Focus'),
('Renault', 'Megane'),
('Peugeot', '308'),
('Hyundai', 'i30');

-- Insert sample vehicles (using correct column names: VIN, PlateNumber, Year, Mileage, CustomerID, ModelID)
INSERT INTO app.Vehicles (VIN, PlateNumber, Year, Mileage, CustomerID, ModelID) VALUES
('1HGBH41JXMN109186', '34 ABC 123', 2020, 45000, 1, 1),
('2HGBH41JXMN109187', '06 XYZ 456', 2019, 62000, 2, 2),
('3HGBH41JXMN109188', '35 DEF 789', 2021, 28000, 3, 3),
('4HGBH41JXMN109189', '07 GHI 012', 2018, 78000, 4, 4),
('5HGBH41JXMN109190', '16 JKL 345', 2022, 15000, 5, 5),
('6HGBH41JXMN109191', '34 MNO 678', 2020, 52000, 1, 6),
('7HGBH41JXMN109192', '06 PQR 901', 2019, 68000, 2, 7);

-- Insert sample maintenance types
INSERT INTO app.MaintenanceTypes (typeName, baseCost) VALUES
('Motor Yağı Değişimi', 250.00),
('Fren Balata Değişimi', 450.00),
('Lastik Değişimi', 800.00),
('Amortisör Değişimi', 600.00),
('Fren Diski Değişimi', 350.00),
('Triger Kayışı Değişimi', 750.00),
('Klima Servisi', 200.00),
('Genel Bakım', 400.00),
('Motor Revizyonu', 2500.00),
('Şanzıman Bakımı', 300.00),
('Egzoz Sistemi Onarımı', 500.00),
('Elektrik Sistemi Kontrolü', 150.00);

-- Insert sample mechanics
INSERT INTO app.Mechanics (fullName, email, phone, hireDate, active) VALUES
('Mustafa Tekniker', 'mustafa.tekniker@servis.com', '0532-111-2222', '2020-01-15', 1),
('Hasan Usta', 'hasan.usta@servis.com', '0533-222-3333', '2019-03-20', 1),
('Osman Mekanik', 'osman.mekanik@servis.com', '0534-333-4444', '2021-06-10', 1),
('İbrahim Tamirci', 'ibrahim.tamirci@servis.com', '0535-444-5555', '2018-09-05', 1);

-- Insert sample parts
INSERT INTO app.Parts (partName, manufacturer, stockQuantity, unitPrice) VALUES
('Motor Yağı 5W-30', 'Castrol', 50, 45.00),
('Fren Balata Takımı', 'Bosch', 25, 120.00),
('Lastik 205/55R16', 'Michelin', 20, 350.00),
('Amortisör Ön', 'Sachs', 15, 180.00),
('Fren Diski Ön', 'Brembo', 12, 95.00),
('Triger Kayışı', 'Gates', 8, 85.00),
('Klima Filtresi', 'Mann', 30, 25.00),
('Hava Filtresi', 'Mahle', 35, 35.00),
('Yakıt Filtresi', 'Bosch', 40, 28.00),
('Buji Takımı', 'NGK', 25, 15.00);

-- Insert sample inventory
INSERT INTO app.Inventory (partID, quantityOnHand, reorderLevel) VALUES
(1, 50, 10),
(2, 25, 5),
(3, 20, 3),
(4, 15, 3),
(5, 12, 2),
(6, 8, 2),
(7, 30, 5),
(8, 35, 5),
(9, 40, 8),
(10, 25, 5);

-- Insert sample appointments
INSERT INTO app.Appointments (customerID, appointmentDate, notes, status) VALUES
(1, '2024-12-20 09:00:00', 'Motor yağı değişimi için randevu', 'Scheduled'),
(2, '2024-12-21 10:30:00', 'Fren sesi problemi kontrol', 'Confirmed'),
(3, '2024-12-22 14:00:00', 'Genel bakım kontrolü', 'Scheduled'),
(4, '2024-12-23 11:00:00', 'Lastik değişimi', 'Confirmed'),
(5, '2024-12-24 15:30:00', 'Klima servisi', 'Scheduled');

-- Insert sample service requests
INSERT INTO app.ServiceRequests (vehicleID, maintenanceTypeID, requestDate, notes, status) VALUES
(1, 1, '2024-12-15 10:00:00', 'Motor yağı değişim zamanı geldi', 'Pending'),
(2, 2, '2024-12-16 11:30:00', 'Fren pedalında titreme var', 'In Progress'),
(3, 8, '2024-12-17 14:15:00', 'Genel bakım kontrolü istiyorum', 'Pending'),
(4, 3, '2024-12-18 09:45:00', 'Kış lastiği takılması gerekiyor', 'Completed'),
(5, 7, '2024-12-19 16:20:00', 'Klima soğutmuyor', 'Pending'),
(6, 4, '2024-12-20 13:10:00', 'Amortisör sesi geliyor', 'In Progress');

PRINT 'Sample data inserted successfully!';
GO 