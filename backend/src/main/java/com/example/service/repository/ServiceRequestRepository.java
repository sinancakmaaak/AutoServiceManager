// src/main/java/com/example/service/repository/ServiceRequestRepository.java
package com.example.service.repository;

import com.example.service.entity.ServiceRequest;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.jpa.repository.query.Procedure;
import org.springframework.data.repository.query.Param;
import java.util.List;

public interface ServiceRequestRepository extends JpaRepository<ServiceRequest, Integer> {

    @Procedure(procedureName="app.sp_CreateServiceRequestWithOut")
    Integer spCreateServiceRequest(
        @Param("VehicleID") Integer vehicleID,
        @Param("MaintenanceTypeID") Integer typeID,
        @Param("Notes") String notes
    );

    @Procedure(procedureName="app.sp_GetServiceRequestById")
    ServiceRequest spGetServiceRequestById(@Param("RequestID") Integer requestID);

    @Procedure(procedureName="app.sp_ListServiceRequests")
    List<ServiceRequest> spListServiceRequests();
    
    @Modifying
    @Query("UPDATE ServiceRequest sr SET sr.vehicleID = :vehicleID, sr.maintenanceTypeID = :maintenanceTypeID, sr.notes = :notes, sr.status = :status WHERE sr.requestID = :requestID")
    void updateServiceRequest(
        @Param("requestID") Integer requestID,
        @Param("vehicleID") Integer vehicleID,
        @Param("maintenanceTypeID") Integer maintenanceTypeID,
        @Param("notes") String notes,
        @Param("status") String status
    );
    
    @Procedure(procedureName="app.sp_DeleteServiceRequest")
    void spDeleteServiceRequest(@Param("RequestID") Integer requestID);
}
