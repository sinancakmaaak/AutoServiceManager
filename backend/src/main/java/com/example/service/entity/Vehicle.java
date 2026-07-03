package com.example.service.entity;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;

@Entity
@Table(name = "Vehicles", schema = "app")
@Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class Vehicle {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer vehicleID;

    @Column(nullable = false, length = 17, unique = true)
    private String vin;

    @Column(nullable = false, length = 10)
    private String plateNumber;

    @Column(nullable = false)
    private Short year;

    @Column(nullable = false)
    private Integer mileage;

    @Column(nullable = false)
    private LocalDateTime createdAt;

    // Foreign key fields for stored procedures
    @Column(name = "CustomerID", nullable = false)
    private Integer customerID;

    @Column(name = "ModelID", nullable = false)
    private Integer modelID;

    // İlişki: Many Vehicles → One Customer
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "CustomerID", insertable = false, updatable = false)
    private Customer customer;

    // İlişki: Many Vehicles → One VehicleModel
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "ModelID", insertable = false, updatable = false)
    private VehicleModel model;
}
