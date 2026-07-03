// VehicleModelDTO.java
package com.example.service.dto;

import lombok.*;

@Data @NoArgsConstructor @AllArgsConstructor @Builder
public class VehicleModelDTO {
    private Integer modelID;
    private String brand;
    private String modelName;
}
