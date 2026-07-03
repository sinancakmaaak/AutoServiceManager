// src/main/java/com/example/service/repository/MaintenanceTypeRepository.java
package com.example.service.repository;

import com.example.service.entity.MaintenanceType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.query.Procedure;
import org.springframework.data.repository.query.Param;
import java.math.BigDecimal;
import java.util.List;

public interface MaintenanceTypeRepository extends JpaRepository<MaintenanceType, Integer> {

    @Procedure(procedureName="app.sp_AddMaintenanceType")
    Integer spAddMaintenanceType(
        @Param("TypeName") String typeName,
        @Param("BaseCost") BigDecimal baseCost
    );

    @Procedure(procedureName="app.sp_GetMaintenanceTypeById")
    MaintenanceType spGetMaintenanceTypeById(@Param("MaintenanceTypeID") Integer id);

    @Procedure(procedureName="app.sp_ListMaintenanceTypes")
    List<MaintenanceType> spListMaintenanceTypes();
}
