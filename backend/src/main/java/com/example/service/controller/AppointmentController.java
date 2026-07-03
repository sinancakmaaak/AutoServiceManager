// src/main/java/com/example/service/controller/AppointmentController.java
package com.example.service.controller;

import com.example.service.dto.AppointmentDTO;
import com.example.service.service.AppointmentService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/appointment")
@RequiredArgsConstructor
public class AppointmentController {
    private final AppointmentService service;

    @PostMapping
    public ResponseEntity<AppointmentDTO> create(@RequestBody AppointmentDTO dto) {
        return ResponseEntity.ok(service.create(dto));
    }

    @GetMapping
    public ResponseEntity<List<AppointmentDTO>> list(@RequestParam(required = false) String status) {
        if (status != null && !status.isEmpty()) {
            return ResponseEntity.ok(service.listByStatus(status));
        }
        return ResponseEntity.ok(service.listAll());
    }

    @GetMapping("/{id}")
    public ResponseEntity<AppointmentDTO> get(@PathVariable Integer id) {
        return ResponseEntity.ok(service.getById(id));
    }

    @PutMapping("/{id}/approve")
    public ResponseEntity<AppointmentDTO> approve(@PathVariable Integer id) {
        return ResponseEntity.ok(service.approveAppointment(id));
    }

    @PutMapping("/{id}/reject")
    public ResponseEntity<AppointmentDTO> reject(@PathVariable Integer id) {
        return ResponseEntity.ok(service.rejectAppointment(id));
    }

    @PutMapping("/{id}/complete")
    public ResponseEntity<AppointmentDTO> complete(@PathVariable Integer id) {
        return ResponseEntity.ok(service.completeAppointment(id));
    }
}
