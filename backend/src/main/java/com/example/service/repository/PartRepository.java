// src/main/java/com/example/service/repository/PartRepository.java
package com.example.service.repository;

import com.example.service.entity.Part;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.query.Procedure;
import org.springframework.data.repository.query.Param;
import java.math.BigDecimal;
import java.util.List;

public interface PartRepository extends JpaRepository<Part, Integer> {

    @Procedure(procedureName="app.sp_AddPart")
    Integer spAddPart(
        @Param("PartName") String partName,
        @Param("Manufacturer") String manufacturer,
        @Param("StockQuantity") Integer stockQty,
        @Param("UnitPrice") BigDecimal unitPrice
    );

    @Procedure(procedureName="app.sp_GetPartById")
    Part spGetPartById(@Param("PartID") Integer partID);

    @Procedure(procedureName="app.sp_ListParts")
    List<Part> spListParts();
}
