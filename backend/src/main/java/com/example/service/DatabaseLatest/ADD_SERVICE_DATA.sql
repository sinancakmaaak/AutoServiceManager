USE VehicleMaintenance;
GO

SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;
GO

-- Insert service requests using existing VehicleIDs (6,7,8,9,10) and MaintenanceTypeIDs (1-7)
INSERT INTO app.ServiceRequests (VehicleID, MaintenanceTypeID, RequestDate, Notes, Status)
VALUES 
    (6, 1, '2024-01-15 09:00:00', 'Rutin genel bakım talebi - Toyota Corolla', 'Pending'),
    (7, 2, '2024-01-16 10:30:00', 'Yağ değişimi gerekli - Honda Civic', 'In Progress'),
    (8, 3, '2024-01-17 14:00:00', 'Fren sesi geliyor - BMW 3 Series', 'Completed'),
    (9, 4, '2024-01-18 11:00:00', 'Kış lastiği takılacak - Mercedes C-Class', 'Pending'),
    (10, 5, '2024-01-19 08:30:00', 'Akü bitik, değişim gerekli - VW Golf', 'In Progress');

-- Check what RequestIDs were created
SELECT RequestID, VehicleID, Status FROM app.ServiceRequests WHERE RequestID >= 1 ORDER BY RequestID;

PRINT 'Service requests added successfully!'; 