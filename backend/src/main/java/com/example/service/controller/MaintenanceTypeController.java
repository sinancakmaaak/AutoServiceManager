// src/main/java/com/example/service/controller/MaintenanceTypeController.java
package com.example.service.controller;

import com.example.service.dto.MaintenanceTypeDTO;
import com.example.service.service.MaintenanceTypeService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/maintenance-type")
@RequiredArgsConstructor
public class MaintenanceTypeController {
    private final MaintenanceTypeService service;

    @PostMapping
    public ResponseEntity<MaintenanceTypeDTO> create(@RequestBody MaintenanceTypeDTO dto) {
        return ResponseEntity.ok(service.create(dto));
    }

    @GetMapping
    public ResponseEntity<List<MaintenanceTypeDTO>> list() {
        return ResponseEntity.ok(service.listAll());
    }

    @GetMapping("/{id}")
    public ResponseEntity<MaintenanceTypeDTO> get(@PathVariable Integer id) {
        return ResponseEntity.ok(service.getById(id));
    }
}
