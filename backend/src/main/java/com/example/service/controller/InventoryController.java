// src/main/java/com/example/service/controller/InventoryController.java
package com.example.service.controller;

import com.example.service.dto.InventoryDTO;
import com.example.service.service.InventoryService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/inventory")
@RequiredArgsConstructor
public class InventoryController {
    private final InventoryService service;

    @PostMapping
    public ResponseEntity<InventoryDTO> createOrUpdate(@RequestBody InventoryDTO dto) {
        return ResponseEntity.ok(service.createOrUpdate(dto));
    }

    @GetMapping
    public ResponseEntity<List<InventoryDTO>> list() {
        return ResponseEntity.ok(service.listAll());
    }
}
