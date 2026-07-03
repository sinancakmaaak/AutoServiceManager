// src/main/java/com/example/service/controller/ServiceOrderPartController.java
package com.example.service.controller;

import com.example.service.dto.ServiceOrderPartDTO;
import com.example.service.service.ServiceOrderPartService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Set;

@RestController
@RequestMapping("/api/order/parts")
@RequiredArgsConstructor
public class ServiceOrderPartController {

    private final ServiceOrderPartService service;

    @PostMapping("/{orderId}")
    public ResponseEntity<Void> assignParts(
            @PathVariable Integer orderId,
            @RequestBody Set<ServiceOrderPartDTO> parts
    ) {
        service.assignParts(orderId, parts);
        return ResponseEntity.ok().build();
    }

    @GetMapping("/{orderId}")
    public ResponseEntity<Set<ServiceOrderPartDTO>> listByOrder(
            @PathVariable Integer orderId
    ) {
        return ResponseEntity.ok(service.listByOrder(orderId));
    }
}
