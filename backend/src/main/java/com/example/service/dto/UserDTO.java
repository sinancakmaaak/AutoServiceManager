// src/main/java/com/example/service/dto/UserDTO.java
package com.example.service.dto;

import lombok.*;

import java.util.Set;

@Data @NoArgsConstructor @AllArgsConstructor @Builder
public class UserDTO {
    private Integer userID;
    private String username;
    private String password;        // only for create/update requests
    private Set<String> roles;      // e.g. ["ServiceManager","Mechanic"]
}
