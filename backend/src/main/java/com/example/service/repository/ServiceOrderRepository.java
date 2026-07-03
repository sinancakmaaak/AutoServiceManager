// src/main/java/com/example/service/repository/ServiceOrderRepository.java
package com.example.service.repository;

import com.example.service.entity.ServiceOrder;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.query.Procedure;
import org.springframework.data.repository.query.Param;
import java.util.List;

public interface ServiceOrderRepository extends JpaRepository<ServiceOrder, Integer> {

    @Procedure(procedureName="app.sp_CreateServiceOrder")
    Integer spCreateServiceOrder(
        @Param("RequestID") Integer requestID,
        @Param("MechanicID") Integer mechanicID
    );

    @Procedure(procedureName="app.sp_GetServiceOrderById")
    ServiceOrder spGetServiceOrderById(@Param("OrderID") Integer orderID);

    @Procedure(procedureName="app.sp_ListServiceOrders")
    List<ServiceOrder> spListServiceOrders();
}
