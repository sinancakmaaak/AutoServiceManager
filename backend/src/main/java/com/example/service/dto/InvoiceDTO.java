// src/main/java/com/example/service/dto/InvoiceDTO.java
package com.example.service.dto;

import lombok.*;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data @NoArgsConstructor @AllArgsConstructor @Builder
public class InvoiceDTO {
    private Integer invoiceID;
    private Integer orderID;
    private LocalDateTime issuedAt;
    private BigDecimal subtotal;
    private BigDecimal tax;
    private BigDecimal total;
}
