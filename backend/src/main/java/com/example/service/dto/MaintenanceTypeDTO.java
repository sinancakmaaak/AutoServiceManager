// src/main/java/com/example/service/dto/MaintenanceTypeDTO.java
package com.example.service.dto;

import lombok.*;

import java.math.BigDecimal;

@Data @NoArgsConstructor @AllArgsConstructor @Builder
public class MaintenanceTypeDTO {
    private Integer maintenanceTypeID;
    private String typeName;
    private BigDecimal baseCost;
}
