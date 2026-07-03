// src/main/java/com/example/service/service/MechanicService.java
package com.example.service.service;

import com.example.service.dto.MechanicDTO;
import com.example.service.entity.Mechanic;
import com.example.service.repository.MechanicRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Transactional
public class MechanicService {
    private final MechanicRepository repo;

    private MechanicDTO toDto(Mechanic m) {
        return MechanicDTO.builder()
            .mechanicID(m.getMechanicID())
            .fullName(m.getFullName())
            .email(m.getEmail())
            .phone(m.getPhone())
            .hireDate(m.getHireDate())
            .active(m.getActive())
            .build();
    }

    public MechanicDTO create(MechanicDTO dto) {
        Integer id = repo.spAddMechanic(
            dto.getFullName(), dto.getEmail(),
            dto.getPhone(), dto.getHireDate(),
            dto.getActive()
        );
        return toDto(repo.spGetMechanicById(id));
    }

    @Transactional(readOnly = true)
    public List<MechanicDTO> listAll() {
        return repo.spListMechanics().stream().map(this::toDto).collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public MechanicDTO getById(Integer id) {
        return toDto(repo.spGetMechanicById(id));
    }
}
