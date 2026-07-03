// src/main/java/com/example/service/repository/InvoiceRepository.java
package com.example.service.repository;

import com.example.service.entity.Invoice;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.query.Procedure;
import org.springframework.data.repository.query.Param;
import java.util.List;

public interface InvoiceRepository extends JpaRepository<Invoice, Integer> {

    @Procedure(procedureName="app.sp_CreateInvoice")
    Integer spCreateInvoice(@Param("OrderID") Integer orderID);

    @Procedure(procedureName="app.sp_GetInvoiceById")
    Invoice spGetInvoiceById(@Param("InvoiceID") Integer invoiceID);

    @Procedure(procedureName="app.sp_ListInvoices")
    List<Invoice> spListInvoices();
}
