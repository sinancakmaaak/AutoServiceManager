// src/main/java/com/example/service/repository/VehicleModelRepository.java
package com.example.service.repository;

import com.example.service.entity.VehicleModel;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.query.Procedure;
import org.springframework.data.repository.query.Param;
import java.util.List;

public interface VehicleModelRepository extends JpaRepository<VehicleModel, Integer> {

    @Procedure(procedureName="app.sp_AddVehicleModel")
    Integer spAddVehicleModel(
        @Param("Brand") String brand,
        @Param("ModelName") String modelName
    );

    @Procedure(procedureName="app.sp_GetVehicleModelById")
    VehicleModel spGetVehicleModelById(@Param("ModelID") Integer modelID);

    @Procedure(procedureName="app.sp_ListVehicleModels")
    List<VehicleModel> spListVehicleModels();
}
