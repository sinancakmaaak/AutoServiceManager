// src/main/java/com/example/service/controller/PartController.java
package com.example.service.controller;

import com.example.service.dto.PartDTO;
import com.example.service.service.PartService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/api/part")
@RequiredArgsConstructor
public class PartController {

    private final PartService service;

    @PostMapping
    public ResponseEntity<PartDTO> create(@RequestBody PartDTO dto) {
        return ResponseEntity.ok(service.create(dto));
    }

    @GetMapping
    public ResponseEntity<List<PartDTO>> list() {
        return ResponseEntity.ok(service.listAll());
    }

    @GetMapping("/{id}")
    public ResponseEntity<PartDTO> get(@PathVariable Integer id) {
        return ResponseEntity.ok(service.getById(id));
    }
}
