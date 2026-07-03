package com.example.service.entity;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "VehicleModels", schema = "app")
@Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class VehicleModel {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer modelID;

    @Column(nullable = false, length = 50)
    private String brand;

    @Column(nullable = false, length = 50)
    private String modelName;
}
