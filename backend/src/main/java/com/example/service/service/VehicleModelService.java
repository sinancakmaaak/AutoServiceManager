// src/main/java/com/example/service/service/VehicleModelService.java
package com.example.service.service;

import com.example.service.dto.VehicleModelDTO;
import com.example.service.entity.VehicleModel;
import com.example.service.repository.VehicleModelRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Transactional
public class VehicleModelService {
    private final VehicleModelRepository repo;

    private VehicleModelDTO toDto(VehicleModel m) {
        return VehicleModelDTO.builder()
            .modelID(m.getModelID())
            .brand(m.getBrand())
            .modelName(m.getModelName())
            .build();
    }

    public VehicleModelDTO create(VehicleModelDTO dto) {
        Integer id = repo.spAddVehicleModel(dto.getBrand(), dto.getModelName());
        return toDto(repo.spGetVehicleModelById(id));
    }

    @Transactional(readOnly = true)
    public List<VehicleModelDTO> listAll() {
        return repo.spListVehicleModels().stream().map(this::toDto).collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public VehicleModelDTO getById(Integer id) {
        return toDto(repo.spGetVehicleModelById(id));
    }
}
