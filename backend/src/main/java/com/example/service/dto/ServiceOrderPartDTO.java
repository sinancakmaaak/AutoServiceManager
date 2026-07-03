package com.example.service.dto;

import lombok.Builder;
import lombok.Data;

@Data
@Builder
public class ServiceOrderPartDTO {
    private Integer orderID;
    private Integer partMasterID;
    private Integer quantity;
}
