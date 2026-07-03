// src/main/java/com/example/service/repository/MechanicRepository.java
package com.example.service.repository;

import com.example.service.entity.Mechanic;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.query.Procedure;
import org.springframework.data.repository.query.Param;
import java.time.LocalDate;
import java.util.List;

public interface MechanicRepository extends JpaRepository<Mechanic, Integer> {

    @Procedure(procedureName="app.sp_AddMechanic")
    Integer spAddMechanic(
        @Param("FullName") String fullName,
        @Param("Email")    String email,
        @Param("Phone")    String phone,
        @Param("HireDate") LocalDate hireDate,
        @Param("Active")   Boolean active
    );

    @Procedure(procedureName="app.sp_GetMechanicById")
    Mechanic spGetMechanicById(@Param("MechanicID") Integer mechanicID);

    @Procedure(procedureName="app.sp_ListMechanics")
    List<Mechanic> spListMechanics();
}
