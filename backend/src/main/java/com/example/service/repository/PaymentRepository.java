// src/main/java/com/example/service/repository/PaymentRepository.java
package com.example.service.repository;

import com.example.service.entity.Payment;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.query.Procedure;
import org.springframework.data.repository.query.Param;
import java.math.BigDecimal;
import java.util.List;

public interface PaymentRepository extends JpaRepository<Payment, Integer> {

    @Procedure(procedureName="app.sp_RecordPayment")
    Integer spRecordPayment(
        @Param("InvoiceID") Integer invoiceID,
        @Param("Amount") BigDecimal amount,
        @Param("Method") String method
    );

    @Procedure(procedureName="app.sp_GetPaymentById")
    Payment spGetPaymentById(@Param("PaymentID") Integer paymentID);

    @Procedure(procedureName="app.sp_ListPayments")
    List<Payment> spListPayments();
}
