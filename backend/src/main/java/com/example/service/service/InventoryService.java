// src/main/java/com/example/service/service/InventoryService.java
package com.example.service.service;

import com.example.service.dto.InventoryDTO;
import com.example.service.entity.Inventory;
import com.example.service.repository.InventoryRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Transactional
public class InventoryService {
    private final InventoryRepository repo;

    private InventoryDTO toDto(Inventory inv) {
        return InventoryDTO.builder()
            .inventoryID(inv.getInventoryID())
            .partID(inv.getPart().getPartID())
            .quantityOnHand(inv.getQuantityOnHand())
            .reorderLevel(inv.getReorderLevel())
            .build();
    }

    public InventoryDTO createOrUpdate(InventoryDTO dto) {
        repo.spUpsertInventory(dto.getPartID(), dto.getQuantityOnHand(), dto.getReorderLevel());
        return toDto(repo.spGetInventoryByPartId(dto.getPartID()));
    }

    @Transactional(readOnly = true)
    public List<InventoryDTO> listAll() {
        return repo.spListInventory().stream().map(this::toDto).collect(Collectors.toList());
    }
}
