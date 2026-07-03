// src/main/java/com/example/service/dto/RoleDTO.java
package com.example.service.dto;

import lombok.*;

@Data @NoArgsConstructor @AllArgsConstructor @Builder
public class RoleDTO {
    private Integer roleID;
    private String roleName;
}
