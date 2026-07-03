USE VehicleMaintenance;
GO

SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;
GO

-- Insert vehicles using existing CustomerIDs and ModelIDs
INSERT INTO app.Vehicles (CustomerID, VIN, PlateNumber, ModelID, Year, Mileage)
VALUES 
    (1, 'JT2BF28K0X0123456', '34ABC123', 1, 2020, 25000),  -- Ahmet Yılmaz, Toyota Corolla
    (4, 'JHMFC36457S123456', '06DEF456', 3, 2019, 35000),  -- Sinan Çakmak, Honda Civic
    (5, 'WBAFR1C50BC123456', '35GHI789', 4, 2021, 15000),  -- Test Müşteri Yeni, BMW 3 Series
    (6, 'WDD2050461A123456', '16JKL012', 5, 2020, 28000),  -- Yeni Müşteri, Mercedes C-Class
    (7, 'WVWZZZ1JZ8W123456', '07MNO345', 6, 2018, 45000);  -- İrem Cetin, Volkswagen Golf

-- Insert service requests using existing VehicleIDs and MaintenanceTypeIDs
INSERT INTO app.ServiceRequests (VehicleID, MaintenanceTypeID, RequestDate, Notes, Status)
VALUES 
    (1, 1, '2024-01-15 09:00:00', 'Rutin genel bakım talebi', 'Pending'),
    (2, 2, '2024-01-16 10:30:00', 'Yağ değişimi gerekli', 'In Progress'),
    (3, 3, '2024-01-17 14:00:00', 'Fren sesi geliyor', 'Completed');

-- Insert appointments using existing RequestIDs and MechanicIDs
INSERT INTO app.Appointments (RequestID, MechanicID, ScheduledFor, Notes)
VALUES 
    (1, 1, '2024-01-22 09:00:00', 'Genel bakım randevusu'),
    (2, 2, '2024-01-22 11:00:00', 'Yağ değişimi'),
    (3, 3, '2024-01-23 10:00:00', 'Fren bakımı tamamlandı');

PRINT 'Simple sample data added successfully!'; 