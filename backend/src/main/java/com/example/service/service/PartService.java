// src/main/java/com/example/service/service/PartService.java
package com.example.service.service;

import com.example.service.dto.PartDTO;
import com.example.service.entity.Part;
import com.example.service.repository.PartRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Transactional
public class PartService {
    private final PartRepository repo;

    private PartDTO toDto(Part p) {
        return PartDTO.builder()
            .partID(p.getPartID())
            .partName(p.getPartName())
            .manufacturer(p.getManufacturer())
            .stockQuantity(p.getStockQuantity())
            .unitPrice(p.getUnitPrice())
            .build();
    }

    public PartDTO create(PartDTO dto) {
        Integer id = repo.spAddPart(
            dto.getPartName(), dto.getManufacturer(),
            dto.getStockQuantity(), dto.getUnitPrice()
        );
        return toDto(repo.spGetPartById(id));
    }

    @Transactional(readOnly = true)
    public List<PartDTO> listAll() {
        return repo.spListParts().stream().map(this::toDto).collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public PartDTO getById(Integer id) {
        return toDto(repo.spGetPartById(id));
    }
}
