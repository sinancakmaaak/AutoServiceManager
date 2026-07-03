// src/main/java/com/example/service/entity/Appointment.java
package com.example.service.entity;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;

@Entity
@Table(name = "Appointments", schema = "app")
@Getter @Setter @NoArgsConstructor @AllArgsConstructor @Builder
public class Appointment {

    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer appointmentID;

    @Column(name = "RequestID", nullable = false)
    private Integer requestID;

    @Column(name = "MechanicID", nullable = false)
    private Integer mechanicID;

    @Column(name = "ScheduledFor", nullable = false)
    private LocalDateTime scheduledFor;

    @Column(length = 500)
    private String notes;

    @Column(length = 50)
    @Builder.Default
    private String status = "PENDING";
}
    