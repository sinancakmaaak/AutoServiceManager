package com.example.service;

import com.example.service.repository.VehicleRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import java.util.List;

@Component
@RequiredArgsConstructor
public class DatabaseConnectionTest implements CommandLineRunner {

    private final VehicleRepository vehicleRepository;

    @Override
    public void run(String... args) throws Exception {
        System.out.println("=".repeat(50));
        System.out.println("DATABASE CONNECTION TEST");
        System.out.println("=".repeat(50));
        
        try {
            System.out.println("Testing database connection...");
            List<Object[]> results = vehicleRepository.testDatabaseConnection();
            
            System.out.println("✅ Database connection successful!");
            System.out.println("Query: SELECT TOP 10 VehicleID, VIN, PlateNumber, ModelID, Year, Mileage, CreatedAt FROM app.Vehicles");
            System.out.println("Results found: " + results.size() + " vehicles");
            
            if (!results.isEmpty()) {
                System.out.println("\nFirst few records:");
                System.out.println("VehicleID | VIN | PlateNumber | ModelID | Year | Mileage | CreatedAt");
                System.out.println("-".repeat(80));
                
                for (int i = 0; i < Math.min(3, results.size()); i++) {
                    Object[] row = results.get(i);
                    System.out.printf("%s | %s | %s | %s | %s | %s | %s%n", 
                        row[0], row[1], row[2], row[3], row[4], row[5], row[6]);
                }
                
                if (results.size() > 3) {
                    System.out.println("... and " + (results.size() - 3) + " more records");
                }
            } else {
                System.out.println("⚠️  No data found in Vehicles table, but connection is working!");
            }
            
        } catch (Exception e) {
            System.out.println("❌ Database connection failed!");
            System.out.println("Error: " + e.getMessage());
            e.printStackTrace();
        }
        
        System.out.println("=".repeat(50));
    }
} 