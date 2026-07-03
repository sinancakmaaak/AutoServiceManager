// src/main/java/com/example/service/entity/Inventory.java
package com.example.service.entity;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "Inventory", schema = "app")
@Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class Inventory {

    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer inventoryID;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "PartID", nullable = false)
    private Part part;

    @Column(nullable = false)
    private Integer quantityOnHand;

    @Column(nullable = false)
    private Integer reorderLevel;
}
