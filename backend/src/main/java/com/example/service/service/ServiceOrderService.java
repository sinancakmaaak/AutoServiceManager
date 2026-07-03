// src/main/java/com/example/service/service/ServiceOrderService.java
package com.example.service.service;

import com.example.service.dto.ServiceOrderDTO;
import com.example.service.entity.ServiceOrder;
import com.example.service.repository.ServiceOrderRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;
import java.util.HashSet;

@Service
@RequiredArgsConstructor
@Transactional
public class ServiceOrderService {

    private final ServiceOrderRepository repo;

    private ServiceOrderDTO toDto(ServiceOrder o) {
        return ServiceOrderDTO.builder()
            .orderID(o.getOrderID())
            .requestID(o.getRequest().getRequestID())
            .mechanicID(o.getMechanic().getMechanicID())
            .assignedAt(o.getAssignedAt())
            .completedAt(o.getCompletedAt())
            .totalCost(o.getTotalCost())
            .parts(new HashSet<>()) // Empty set for now
            .build();
    }

    public ServiceOrderDTO create(ServiceOrderDTO dto) {
        Integer id = repo.spCreateServiceOrder(dto.getRequestID(), dto.getMechanicID());
        return toDto(repo.spGetServiceOrderById(id));
    }

    @Transactional(readOnly = true)
    public List<ServiceOrderDTO> listAll() {
        return repo.spListServiceOrders()
                   .stream()
                   .map(this::toDto)
                   .collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public ServiceOrderDTO getById(Integer id) {
        return toDto(repo.spGetServiceOrderById(id));
    }
}
