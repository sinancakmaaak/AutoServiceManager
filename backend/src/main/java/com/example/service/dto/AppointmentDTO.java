// src/main/java/com/example/service/dto/AppointmentDTO.java
package com.example.service.dto;

import lombok.*;

import java.time.LocalDateTime;

@Data @NoArgsConstructor @AllArgsConstructor @Builder
public class AppointmentDTO {
    private Integer appointmentID;
    private Integer requestID;
    private Integer mechanicID;
    private LocalDateTime scheduledFor;
    private String notes;
    private String status;
}
