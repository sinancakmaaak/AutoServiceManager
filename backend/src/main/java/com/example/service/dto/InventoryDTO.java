// src/main/java/com/example/service/dto/InventoryDTO.java
package com.example.service.dto;

import lombok.*;

@Data @NoArgsConstructor @AllArgsConstructor @Builder
public class InventoryDTO {
    private Integer inventoryID;
    private Integer partID;
    private Integer quantityOnHand;
    private Integer reorderLevel;
}
