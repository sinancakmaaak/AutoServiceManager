// src/main/java/com/example/service/service/VehicleService.java
package com.example.service.service;

import com.example.service.dto.VehicleDTO;
import com.example.service.entity.Vehicle;
import com.example.service.repository.VehicleRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Transactional
public class VehicleService {
    private final VehicleRepository repo;

    private VehicleDTO toDto(Vehicle v) {
        return VehicleDTO.builder()
            .vehicleID(v.getVehicleID())
            .customerID(v.getCustomerID())
            .modelID(v.getModelID())
            .plateNumber(v.getPlateNumber())
            .vin(v.getVin())
            .year(v.getYear())
            .mileage(v.getMileage())
            .createdAt(v.getCreatedAt())
            .build();
    }

    public VehicleDTO create(VehicleDTO dto) {
        Integer id = repo.spAddVehicle(
            dto.getCustomerID(), dto.getModelID(),
            dto.getPlateNumber(), dto.getVin(), dto.getYear(), dto.getMileage()
        );
        return toDto(repo.spGetVehicleById(id));
    }

    @Transactional(readOnly = true)
    public List<VehicleDTO> listAll() {
        return repo.spListVehicles().stream().map(this::toDto).collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public VehicleDTO getById(Integer id) {
        return toDto(repo.spGetVehicleById(id));
    }

    public VehicleDTO update(Integer id, VehicleDTO dto) {
        repo.spUpdateVehicle(
            id,
            dto.getCustomerID(),
            dto.getModelID(),
            dto.getPlateNumber(),
            dto.getVin(),
            dto.getYear(),
            dto.getMileage()
        );
        return toDto(repo.spGetVehicleById(id));
    }

    public void delete(Integer id) {
        repo.spDeleteVehicle(id);
    }
}
