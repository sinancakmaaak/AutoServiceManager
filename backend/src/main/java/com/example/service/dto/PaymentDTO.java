// src/main/java/com/example/service/dto/PaymentDTO.java
package com.example.service.dto;

import lombok.*;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data @NoArgsConstructor @AllArgsConstructor @Builder
public class PaymentDTO {
    private Integer paymentID;
    private Integer invoiceID;
    private LocalDateTime paidAt;
    private BigDecimal amount;
    private String method;
}
