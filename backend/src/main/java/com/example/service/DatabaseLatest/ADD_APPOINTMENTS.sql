USE VehicleMaintenance;
GO

SET QUOTED_IDENTIFIER ON;
SET ANSI_NULLS ON;
GO

-- Insert appointments using existing RequestIDs (8,9,10,11,12) and MechanicIDs (1,2,3,4)
INSERT INTO app.Appointments (RequestID, MechanicID, ScheduledFor, Notes)
VALUES 
    (8, 1, '2024-01-22 09:00:00', 'Genel bakım randevusu - Toyota Corolla'),
    (9, 2, '2024-01-22 11:00:00', 'Yağ değişimi - Honda Civic'),
    (10, 3, '2024-01-23 10:00:00', 'Fren bakımı tamamlandı - BMW 3 Series'),
    (11, 1, '2024-01-24 14:00:00', 'Lastik değişimi - Mercedes C-Class'),
    (12, 4, '2024-01-25 09:30:00', 'Akü değişimi - VW Golf');

-- Show all appointments
SELECT a.AppointmentID, a.RequestID, a.MechanicID, a.ScheduledFor, a.Notes 
FROM app.Appointments a 
ORDER BY a.AppointmentID;

PRINT 'Appointments added successfully!'; 