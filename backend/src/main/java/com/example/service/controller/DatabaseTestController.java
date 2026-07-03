package com.example.service.controller;

import com.example.service.service.VehicleService;
import com.example.service.repository.VehicleRepository;
import com.example.service.dto.VehicleDTO;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;
import java.util.HashMap;
import java.util.ArrayList;

@RestController
@RequestMapping("/test")
@RequiredArgsConstructor
public class DatabaseTestController {

    private final VehicleService vehicleService;
    private final VehicleRepository vehicleRepository;

    @GetMapping("/db")
    public ResponseEntity<Map<String, Object>> testDatabaseConnection() {
        Map<String, Object> response = new HashMap<>();
        
        try {
            // Try direct database query first
            List<Object[]> rawData = vehicleRepository.testDatabaseConnection();
            List<Map<String, Object>> vehicleData = new ArrayList<>();
            
            for (Object[] row : rawData) {
                Map<String, Object> vehicle = new HashMap<>();
                vehicle.put("vehicleID", row[0]);
                vehicle.put("vin", row[1]);
                vehicle.put("plateNumber", row[2]);
                vehicle.put("modelID", row[3]);
                vehicle.put("year", row[4]);
                vehicle.put("mileage", row[5]);
                vehicle.put("createdAt", row[6]);
                vehicleData.add(vehicle);
            }
            
            response.put("status", "SUCCESS");
            response.put("message", "Database connection successful - Direct query");
            response.put("vehicleCount", rawData.size());
            response.put("vehicles", vehicleData);
            response.put("query", "SELECT TOP 10 VehicleID, VIN, PlateNumber, ModelID, Year, Mileage, CreatedAt FROM app.Vehicles");
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            response.put("status", "ERROR");
            response.put("message", "Database connection failed");
            response.put("error", e.getMessage());
            response.put("stackTrace", e.getStackTrace());
            return ResponseEntity.status(500).body(response);
        }
    }

    @GetMapping("/ping")
    public ResponseEntity<Map<String, String>> ping() {
        Map<String, String> response = new HashMap<>();
        response.put("status", "OK");
        response.put("message", "Application is running");
        return ResponseEntity.ok(response);
    }
} 