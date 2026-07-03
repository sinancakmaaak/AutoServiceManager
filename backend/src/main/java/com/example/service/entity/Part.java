// src/main/java/com/example/service/entity/Part.java
package com.example.service.entity;

import jakarta.persistence.*;
import lombok.*;

@Entity
@Table(name = "Parts", schema = "app")
@Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class Part {

    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer partID;

    @Column(nullable = false, length = 100)
    private String partName;

    @Column(length = 100)
    private String manufacturer;

    @Column(nullable = false)
    private Integer stockQuantity;

    @Column(nullable = false, precision = 12, scale = 2)
    private java.math.BigDecimal unitPrice;
}
