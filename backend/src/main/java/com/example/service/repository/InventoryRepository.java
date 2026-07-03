// src/main/java/com/example/service/repository/InventoryRepository.java
package com.example.service.repository;

import com.example.service.entity.Inventory;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.query.Procedure;
import org.springframework.data.repository.query.Param;
import java.util.List;

public interface InventoryRepository extends JpaRepository<Inventory, Integer> {

    @Procedure(procedureName="app.sp_UpsertInventory")
    void spUpsertInventory(
        @Param("PartID") Integer partID,
        @Param("QuantityOnHand") Integer qoh,
        @Param("ReorderLevel") Integer rol
    );

    @Procedure(procedureName="app.sp_GetInventoryByPartId")
    Inventory spGetInventoryByPartId(@Param("PartID") Integer partID);

    @Procedure(procedureName="app.sp_ListInventory")
    List<Inventory> spListInventory();
}
