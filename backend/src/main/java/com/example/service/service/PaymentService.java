// src/main/java/com/example/service/service/PaymentService.java
package com.example.service.service;

import com.example.service.dto.PaymentDTO;
import com.example.service.entity.Payment;
import com.example.service.repository.PaymentRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Transactional
public class PaymentService {
    private final PaymentRepository repo;

    private PaymentDTO toDto(Payment p) {
        return PaymentDTO.builder()
            .paymentID(p.getPaymentID())
            .invoiceID(p.getInvoice().getInvoiceID())
            .paidAt(p.getPaidAt())
            .amount(p.getAmount())
            .method(p.getMethod())
            .build();
    }

    public PaymentDTO create(PaymentDTO dto) {
        Integer id = repo.spRecordPayment(dto.getInvoiceID(), dto.getAmount(), dto.getMethod());
        return toDto(repo.spGetPaymentById(id));
    }

    @Transactional(readOnly = true)
    public List<PaymentDTO> listAll() {
        return repo.spListPayments().stream().map(this::toDto).collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public PaymentDTO getById(Integer id) {
        return toDto(repo.spGetPaymentById(id));
    }
}
