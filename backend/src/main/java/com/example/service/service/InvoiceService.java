// src/main/java/com/example/service/service/InvoiceService.java
package com.example.service.service;

import com.example.service.dto.InvoiceDTO;
import com.example.service.entity.Invoice;
import com.example.service.repository.InvoiceRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Transactional
public class InvoiceService {
    private final InvoiceRepository repo;

    private InvoiceDTO toDto(Invoice i) {
        return InvoiceDTO.builder()
            .invoiceID(i.getInvoiceID())
            .orderID(i.getOrder().getOrderID())
            .issuedAt(i.getIssuedAt())
            .subtotal(i.getSubtotal())
            .tax(i.getTax())
            .total(i.getTotal())
            .build();
    }

    public InvoiceDTO create(InvoiceDTO dto) {
        Integer id = repo.spCreateInvoice(dto.getOrderID());
        return toDto(repo.spGetInvoiceById(id));
    }

    @Transactional(readOnly = true)
    public List<InvoiceDTO> listAll() {
        return repo.spListInvoices().stream().map(this::toDto).collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public InvoiceDTO getById(Integer id) {
        return toDto(repo.spGetInvoiceById(id));
    }
}
