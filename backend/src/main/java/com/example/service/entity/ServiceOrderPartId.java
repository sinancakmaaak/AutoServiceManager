package com.example.service.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Embeddable;
import java.io.Serializable;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Embeddable
@Data
@NoArgsConstructor
@AllArgsConstructor
public class ServiceOrderPartId implements Serializable {
    private static final long serialVersionUID = 1L;

    @Column(name = "OrderID")
    private Integer orderId;

    @Column(name = "PartID")
    private Integer partId;
}
