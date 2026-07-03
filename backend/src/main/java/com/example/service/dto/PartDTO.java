// src/main/java/com/example/service/dto/PartDTO.java
package com.example.service.dto;

import lombok.*;
import java.math.BigDecimal;

@Data @NoArgsConstructor @AllArgsConstructor @Builder
public class PartDTO {
    private Integer partID;
    private String partName;
    private String manufacturer;
    private Integer stockQuantity;
    private BigDecimal unitPrice;
}
