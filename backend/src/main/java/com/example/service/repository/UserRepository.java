// src/main/java/com/example/service/repository/UserRepository.java
package com.example.service.repository;

import com.example.service.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.jpa.repository.query.Procedure;
import org.springframework.data.repository.query.Param;
import java.util.List;
import java.util.Optional;

public interface UserRepository extends JpaRepository<User, Integer> {

    @Procedure(procedureName="app.sp_AddUser")
    Integer spAddUser(
        @Param("Username")     String username,
        @Param("PasswordHash") String passwordHash
    );

    @Procedure(procedureName="app.sp_GetUserById")
    User spGetUserById(@Param("UserID") Integer userID);

    @Procedure(procedureName="app.sp_ListUsers")
    List<User> spListUsers();

    @Procedure(procedureName="app.sp_NoHashRegister")
    void callNoHashRegisterProcedure(
        @Param("Username") String username,
        @Param("Password") String password,  // Düz metin şifre
        @Param("RoleName") String roleName,
        @Param("FullName") String fullName,
        @Param("Email") String email,
        @Param("Phone") String phone
    );

    Optional<User> findByUsername(String username);
}
