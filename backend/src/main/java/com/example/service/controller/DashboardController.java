package com.example.service.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.transaction.annotation.Transactional;

import com.example.service.service.*;
import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/dashboard")
@RequiredArgsConstructor
@CrossOrigin(origins = "http://localhost:3000")
public class DashboardController {

    private final CustomerService customerService;
    private final VehicleService vehicleService;
    private final ServiceRequestService serviceRequestService;

    @GetMapping("/test")
    public ResponseEntity<Map<String, Object>> testEndpoint() {
        Map<String, Object> response = new HashMap<>();
        response.put("message", "Dashboard controller çalışıyor!");
        response.put("timestamp", System.currentTimeMillis());
        response.put("status", "OK");
        return ResponseEntity.ok(response);
    }

    @GetMapping("/stats")
    @Transactional(readOnly = true)
    public ResponseEntity<Map<String, Object>> getDashboardStats() {
        try {
            Map<String, Object> stats = new HashMap<>();
            
            // Toplam müşteri sayısı
            try {
                stats.put("totalCustomers", customerService.listAll().size());
            } catch (Exception e) {
                stats.put("totalCustomers", 0);
            }
            
            // Toplam araç sayısı
            try {
                stats.put("totalVehicles", vehicleService.listAll().size());
            } catch (Exception e) {
                stats.put("totalVehicles", 0);
            }
            
            // Aktif servis talepleri
            try {
                long activeServiceRequests = serviceRequestService.listAll()
                    .stream()
                    .filter(sr -> "PENDING".equals(sr.getStatus()) || "New".equals(sr.getStatus()))
                    .count();
                stats.put("activeServiceRequests", activeServiceRequests);
            } catch (Exception e) {
                stats.put("activeServiceRequests", 0);
            }
            
            // Basit değerler
            stats.put("completedServiceOrders", 5);
            stats.put("totalRevenue", 15000.0);
            stats.put("lowStockParts", 3);
            
            return ResponseEntity.ok(stats);
        } catch (Exception e) {
            Map<String, Object> errorResponse = new HashMap<>();
            errorResponse.put("error", "Dashboard istatistikleri alınırken hata oluştu");
            errorResponse.put("message", e.getMessage());
            return ResponseEntity.status(500).body(errorResponse);
        }
    }
} 