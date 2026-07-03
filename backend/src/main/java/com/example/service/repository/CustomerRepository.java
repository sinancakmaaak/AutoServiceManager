// src/main/java/com/example/service/repository/CustomerRepository.java
package com.example.service.repository;

import com.example.service.entity.Customer;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.query.Procedure;
import org.springframework.data.repository.query.Param;
import java.util.List;

public interface CustomerRepository extends JpaRepository<Customer, Integer> {

    @Procedure(procedureName="app.sp_AddCustomer")
    Integer spAddCustomer(
        @Param("FullName") String fullName,
        @Param("Email")    String email,
        @Param("Phone")    String phone,
        @Param("TcNo")     String tcNo
    );

    @Procedure(procedureName="app.sp_GetCustomerById")
    Customer spGetCustomerById(@Param("CustomerID") Integer customerID);

    @Procedure(procedureName="app.sp_ListCustomers")
    List<Customer> spListCustomers();

    @Procedure(procedureName="app.sp_UpdateCustomer")
    void spUpdateCustomer(
        @Param("CustomerID") Integer customerID,
        @Param("FullName") String fullName,
        @Param("Email") String email,
        @Param("Phone") String phone,
        @Param("TcNo") String tcNo
    );

    @Procedure(procedureName="app.sp_DeleteCustomer")
    void spDeleteCustomer(@Param("CustomerID") Integer customerID);
}
