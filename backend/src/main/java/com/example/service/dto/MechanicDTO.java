// src/main/java/com/example/service/dto/MechanicDTO.java
package com.example.service.dto;

import lombok.*;

import java.time.LocalDate;

@Data @NoArgsConstructor @AllArgsConstructor @Builder
public class MechanicDTO {
    private Integer mechanicID;
    private String fullName;
    private String email;
    private String phone;
    private LocalDate hireDate;
    private Boolean active;
}
