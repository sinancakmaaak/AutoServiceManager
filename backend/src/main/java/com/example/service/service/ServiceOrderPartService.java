// src/main/java/com/example/service/service/ServiceOrderPartService.java
package com.example.service.service;

import com.example.service.dto.ServiceOrderPartDTO;
import com.example.service.entity.ServiceOrderPart;
import com.example.service.repository.ServiceOrderPartRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.Set;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class ServiceOrderPartService {
    private final ServiceOrderPartRepository repo;

    private ServiceOrderPartDTO toDto(ServiceOrderPart sop) {
        return ServiceOrderPartDTO.builder()
            .orderID(sop.getServiceOrder().getOrderID())
            .partMasterID(sop.getPart().getPartID())
            .quantity(sop.getQuantity())
            .build();
    }

    @Transactional
    public void assignParts(Integer orderID, Set<ServiceOrderPartDTO> parts) {
        parts.forEach(dto ->
            repo.spAddServiceOrderPart(orderID, dto.getPartMasterID(), dto.getQuantity())
        );
    }

    public Set<ServiceOrderPartDTO> listByOrder(Integer orderID) {
        return repo.spListOrderParts(orderID)
                   .stream()
                   .map(this::toDto)
                   .collect(Collectors.toSet());
    }
}
