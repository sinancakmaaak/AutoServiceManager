// src/main/java/com/example/service/dto/ServiceRequestDTO.java
package com.example.service.dto;

import lombok.*;

import java.time.LocalDateTime;

@Data @NoArgsConstructor @AllArgsConstructor @Builder
public class ServiceRequestDTO {
    private Integer requestID;
    private Integer vehicleID;
    private Integer maintenanceTypeID;
    private LocalDateTime requestDate;
    private String notes;
    private String status;
    
    // Nested objects for frontend display
    private VehicleDTO vehicle;
    private MaintenanceTypeDTO maintenanceType;
}
