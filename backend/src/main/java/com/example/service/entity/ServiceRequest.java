// src/main/java/com/example/service/entity/ServiceRequest.java
package com.example.service.entity;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;

@Entity
@Table(name = "ServiceRequests", schema = "app")
@Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class ServiceRequest {

    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer requestID;

    @Column(name = "VehicleID", nullable = false)
    private Integer vehicleID;

    @Column(name = "MaintenanceTypeID", nullable = false)
    private Integer maintenanceTypeID;

    @Column(nullable = false)
    private LocalDateTime requestDate;

    @Column(length = 500)
    private String notes;

    @Column(nullable = false, length = 20)
    private String status;
}
