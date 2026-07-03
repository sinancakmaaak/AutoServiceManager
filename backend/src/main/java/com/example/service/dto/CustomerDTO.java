// CustomerDTO.java
package com.example.service.dto;

import lombok.*;
import java.time.LocalDateTime;

@Data @NoArgsConstructor @AllArgsConstructor @Builder
public class CustomerDTO {
    private Integer customerID;
    private String fullName;
    private String email;
    private String phone;
    private LocalDateTime createdAt;
}
