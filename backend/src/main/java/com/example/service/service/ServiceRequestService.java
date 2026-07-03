// src/main/java/com/example/service/service/ServiceRequestService.java
package com.example.service.service;

import com.example.service.dto.ServiceRequestDTO;
import com.example.service.dto.VehicleDTO;
import com.example.service.dto.VehicleModelDTO;
import com.example.service.dto.MaintenanceTypeDTO;
import com.example.service.entity.ServiceRequest;
import com.example.service.repository.ServiceRequestRepository;
import com.example.service.repository.VehicleRepository;
import com.example.service.repository.MaintenanceTypeRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Transactional
public class ServiceRequestService {
    private final ServiceRequestRepository repo;
    private final VehicleRepository vehicleRepo;
    private final MaintenanceTypeRepository maintenanceTypeRepo;

    private ServiceRequestDTO toDto(ServiceRequest r) {
        ServiceRequestDTO dto = ServiceRequestDTO.builder()
            .requestID(r.getRequestID())
            .vehicleID(r.getVehicleID())
            .maintenanceTypeID(r.getMaintenanceTypeID())
            .notes(r.getNotes())
            .status(r.getStatus())
            .requestDate(r.getRequestDate())
            .build();

        // Load related entities
        try {
            // Load vehicle information
            if (r.getVehicleID() != null) {
                var vehicle = vehicleRepo.spGetVehicleById(r.getVehicleID());
                if (vehicle != null) {
                    VehicleDTO vehicleDTO = VehicleDTO.builder()
                        .vehicleID(vehicle.getVehicleID())
                        .customerID(vehicle.getCustomerID())
                        .plateNumber(vehicle.getPlateNumber())
                        .vin(vehicle.getVin())
                        .year(vehicle.getYear())
                        .mileage(vehicle.getMileage())
                        .modelID(vehicle.getModelID())
                        .build();
                    
                    dto.setVehicle(vehicleDTO);
                }
            }

            // Load maintenance type information
            if (r.getMaintenanceTypeID() != null) {
                var maintenanceType = maintenanceTypeRepo.spGetMaintenanceTypeById(r.getMaintenanceTypeID());
                if (maintenanceType != null) {
                    dto.setMaintenanceType(MaintenanceTypeDTO.builder()
                        .maintenanceTypeID(maintenanceType.getMaintenanceTypeID())
                        .typeName(maintenanceType.getTypeName())
                        .baseCost(maintenanceType.getBaseCost())
                        .build());
                }
            }
        } catch (Exception e) {
            // If related entities fail to load, just continue with base data
            System.err.println("Error loading related entities for ServiceRequest " + r.getRequestID() + ": " + e.getMessage());
        }

        return dto;
    }

    public ServiceRequestDTO create(ServiceRequestDTO dto) {
        Integer id = repo.spCreateServiceRequest(
            dto.getVehicleID(), dto.getMaintenanceTypeID(), dto.getNotes()
        );
        return toDto(repo.spGetServiceRequestById(id));
    }

    @Transactional(readOnly = true)
    public List<ServiceRequestDTO> listAll() {
        return repo.spListServiceRequests().stream().map(this::toDto).collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public ServiceRequestDTO getById(Integer id) {
        return toDto(repo.spGetServiceRequestById(id));
    }

    public ServiceRequestDTO update(Integer id, ServiceRequestDTO dto) {
        repo.updateServiceRequest(
            id,
            dto.getVehicleID(),
            dto.getMaintenanceTypeID(),
            dto.getNotes(),
            dto.getStatus()
        );
        return toDto(repo.spGetServiceRequestById(id));
    }
    
    public void delete(Integer id) {
        repo.spDeleteServiceRequest(id);
    }
}
