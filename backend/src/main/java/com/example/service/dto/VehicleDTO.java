package com.example.service.dto;

import lombok.*;

import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class VehicleDTO {
    private Integer vehicleID;
    private String vin;
    private String plateNumber;
    private Short year;
    private Integer mileage;
    private LocalDateTime createdAt;

    private Integer customerID;
    private Integer modelID;
    
    // Nested objects for frontend display
    private VehicleModelDTO model;
}
