// src/main/java/com/example/service/controller/ServiceRequestController.java
package com.example.service.controller;

import com.example.service.dto.ServiceRequestDTO;
import com.example.service.service.ServiceRequestService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/request")
@RequiredArgsConstructor
public class ServiceRequestController {
    private final ServiceRequestService service;

    @PostMapping
    public ResponseEntity<ServiceRequestDTO> create(@RequestBody ServiceRequestDTO dto) {
        return ResponseEntity.ok(service.create(dto));
    }

    @GetMapping
    public ResponseEntity<List<ServiceRequestDTO>> list() {
        return ResponseEntity.ok(service.listAll());
    }

    @GetMapping("/{id}")
    public ResponseEntity<ServiceRequestDTO> get(@PathVariable Integer id) {
        return ResponseEntity.ok(service.getById(id));
    }
    
    @PutMapping("/{id}")
    public ResponseEntity<ServiceRequestDTO> update(@PathVariable Integer id, @RequestBody ServiceRequestDTO dto) {
        return ResponseEntity.ok(service.update(id, dto));
    }
    
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> delete(@PathVariable Integer id) {
        service.delete(id);
        return ResponseEntity.ok().build();
    }
}
