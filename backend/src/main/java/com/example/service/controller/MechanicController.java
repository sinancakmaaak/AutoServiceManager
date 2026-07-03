// src/main/java/com/example/service/controller/MechanicController.java
package com.example.service.controller;

import com.example.service.dto.MechanicDTO;
import com.example.service.service.MechanicService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/mechanic")
@RequiredArgsConstructor
public class MechanicController {
    private final MechanicService service;

    @PostMapping
    public ResponseEntity<MechanicDTO> create(@RequestBody MechanicDTO dto) {
        return ResponseEntity.ok(service.create(dto));
    }

    @GetMapping
    public ResponseEntity<List<MechanicDTO>> list() {
        return ResponseEntity.ok(service.listAll());
    }

    @GetMapping("/{id}")
    public ResponseEntity<MechanicDTO> get(@PathVariable Integer id) {
        return ResponseEntity.ok(service.getById(id));
    }
}
