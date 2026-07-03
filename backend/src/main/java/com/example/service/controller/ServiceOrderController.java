// src/main/java/com/example/service/controller/ServiceOrderController.java
package com.example.service.controller;

import com.example.service.dto.ServiceOrderDTO;
import com.example.service.service.ServiceOrderService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/order")
@RequiredArgsConstructor
public class ServiceOrderController {

    private final ServiceOrderService service;

    @PostMapping
    public ResponseEntity<ServiceOrderDTO> create(@RequestBody ServiceOrderDTO dto) {
        return ResponseEntity.ok(service.create(dto));
    }

    @GetMapping
    public ResponseEntity<List<ServiceOrderDTO>> list() {
        return ResponseEntity.ok(service.listAll());
    }

    @GetMapping("/{id}")
    public ResponseEntity<ServiceOrderDTO> get(@PathVariable Integer id) {
        return ResponseEntity.ok(service.getById(id));
    }
}
