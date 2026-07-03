// src/main/java/com/example/service/repository/VehicleRepository.java
package com.example.service.repository;

import com.example.service.entity.Vehicle;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.jpa.repository.query.Procedure;
import org.springframework.data.repository.query.Param;
import java.util.List;

public interface VehicleRepository extends JpaRepository<Vehicle, Integer> {

    @Procedure(procedureName="app.sp_AddVehicle")
    Integer spAddVehicle(
        @Param("CustomerID") Integer customerID,
        @Param("ModelID")    Integer modelID,
        @Param("PlateNumber")String plateNumber,
        @Param("VIN")        String vin,
        @Param("Year")       Short year,
        @Param("Mileage")    Integer mileage
    );

    @Procedure(procedureName="app.sp_GetVehicleById")
    Vehicle spGetVehicleById(@Param("VehicleID") Integer vehicleID);

    @Procedure(procedureName="app.sp_ListVehicles")
    List<Vehicle> spListVehicles();

    @Procedure(procedureName="app.sp_UpdateVehicle")
    void spUpdateVehicle(
        @Param("VehicleID") Integer vehicleID,
        @Param("CustomerID") Integer customerID,
        @Param("ModelID") Integer modelID,
        @Param("PlateNumber") String plateNumber,
        @Param("VIN") String vin,
        @Param("Year") Short year,
        @Param("Mileage") Integer mileage
    );

    @Procedure(procedureName="app.sp_DeleteVehicle")
    void spDeleteVehicle(@Param("VehicleID") Integer vehicleID);

    // Native query to test database connection
    @Query(value = "SELECT TOP 10 VehicleID, VIN, PlateNumber, ModelID, Year, Mileage, CreatedAt FROM app.Vehicles", nativeQuery = true)
    List<Object[]> testDatabaseConnection();
}
