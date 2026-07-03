// src/main/java/com/example/service/service/RoleService.java
package com.example.service.service;

import com.example.service.dto.RoleDTO;
import com.example.service.entity.Role;
import com.example.service.repository.RoleRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class RoleService {
    private final RoleRepository repo;

    private RoleDTO toDto(Role r) {
        return RoleDTO.builder()
            .roleID(r.getRoleID())
            .roleName(r.getRoleName())
            .build();
    }

    public RoleDTO create(RoleDTO dto) {
        Integer id = repo.spAddRole(dto.getRoleName());
        return toDto(repo.spGetRoleById(id));
    }

    public List<RoleDTO> listAll() {
        return repo.spListRoles().stream().map(this::toDto).collect(Collectors.toList());
    }

    public RoleDTO getById(Integer id) {
        return toDto(repo.spGetRoleById(id));
    }
}
