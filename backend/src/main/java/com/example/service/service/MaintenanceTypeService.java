// src/main/java/com/example/service/service/MaintenanceTypeService.java
package com.example.service.service;

import com.example.service.dto.MaintenanceTypeDTO;
import com.example.service.entity.MaintenanceType;
import com.example.service.repository.MaintenanceTypeRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class MaintenanceTypeService {
    private final MaintenanceTypeRepository repo;

    private MaintenanceTypeDTO toDto(MaintenanceType mt) {
        return MaintenanceTypeDTO.builder()
            .maintenanceTypeID(mt.getMaintenanceTypeID())
            .typeName(mt.getTypeName())
            .baseCost(mt.getBaseCost())
            .build();
    }

    @Transactional
    public MaintenanceTypeDTO create(MaintenanceTypeDTO dto) {
        Integer id = repo.spAddMaintenanceType(dto.getTypeName(), dto.getBaseCost());
        return toDto(repo.spGetMaintenanceTypeById(id));
    }

    @Transactional(readOnly = true)
    public List<MaintenanceTypeDTO> listAll() {
        return repo.spListMaintenanceTypes().stream().map(this::toDto).collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public MaintenanceTypeDTO getById(Integer id) {
        return toDto(repo.spGetMaintenanceTypeById(id));
    }
}
