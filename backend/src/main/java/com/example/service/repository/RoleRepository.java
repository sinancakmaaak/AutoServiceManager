// src/main/java/com/example/service/repository/RoleRepository.java
package com.example.service.repository;

import com.example.service.entity.Role;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.query.Procedure;
import org.springframework.data.repository.query.Param;
import java.util.List;
import java.util.Optional;

public interface RoleRepository extends JpaRepository<Role, Integer> {

    @Procedure(procedureName="app.sp_AddRole")
    Integer spAddRole(@Param("RoleName") String roleName);

    @Procedure(procedureName="app.sp_GetRoleById")
    Role spGetRoleById(@Param("RoleID") Integer roleID);

    @Procedure(procedureName="app.sp_ListRoles")
    List<Role> spListRoles();
    
    // Role adına göre arama
    Optional<Role> findByRoleName(String roleName);
}
