// src/main/java/com/example/service/entity/MaintenanceType.java
package com.example.service.entity;

import jakarta.persistence.*;
import lombok.*;

import java.math.BigDecimal;

@Entity
@Table(name = "MaintenanceTypes", schema = "app")
@Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class MaintenanceType {

    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer maintenanceTypeID;

    @Column(nullable = false, length = 50, unique = true)
    private String typeName;

    @Column(nullable = false, precision = 10, scale = 2)
    private BigDecimal baseCost;
}
