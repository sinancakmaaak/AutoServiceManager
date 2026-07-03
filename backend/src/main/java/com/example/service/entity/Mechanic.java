// src/main/java/com/example/service/entity/Mechanic.java
package com.example.service.entity;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDate;

@Entity
@Table(name = "Mechanics", schema = "app")
@Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class Mechanic {

    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer mechanicID;

    @Column(nullable = false, length = 100)
    private String fullName;

    @Column(nullable = false, unique = true, length = 150)
    private String email;

    @Column(length = 20)
    private String phone;

    @Column(nullable = false)
    private LocalDate hireDate;

    @Column(nullable = false)
    private Boolean active;
}
