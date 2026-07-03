// src/main/java/com/example/service/dto/ServiceOrderDTO.java
package com.example.service.dto;

import lombok.*;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.Set;

@Data @NoArgsConstructor @AllArgsConstructor @Builder
public class ServiceOrderDTO {
    private Integer orderID;
    private Integer requestID;
    private Integer mechanicID;
    private LocalDateTime assignedAt;
    private LocalDateTime completedAt;
    private BigDecimal totalCost;
    private Set<ServiceOrderPartDTO> parts;
}
