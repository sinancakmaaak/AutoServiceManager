// src/main/java/com/example/service/repository/ServiceOrderPartRepository.java
package com.example.service.repository;

import com.example.service.entity.ServiceOrderPart;
import com.example.service.entity.ServiceOrderPartId;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.query.Procedure;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface ServiceOrderPartRepository
        extends JpaRepository<ServiceOrderPart, ServiceOrderPartId> {

    /**
     * SP ekleme: app.sp_AddServiceOrderPart @OrderID, @PartID, @Quantity
     */
    @Procedure(procedureName = "app.sp_AddServiceOrderPart")
    void spAddServiceOrderPart(
        @Param("OrderID")  Integer orderID,
        @Param("PartID")   Integer partID,
        @Param("Quantity") Integer quantity
    );

    /**
     * SP listeleme: app.sp_ListOrderParts @OrderID
     */
    @Procedure(procedureName = "app.sp_ListOrderParts")
    List<ServiceOrderPart> spListOrderParts(
        @Param("OrderID") Integer orderID
    );
}
