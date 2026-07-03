// src/main/java/com/example/service/repository/AppointmentRepository.java
package com.example.service.repository;

import com.example.service.entity.Appointment;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.query.Procedure;
import org.springframework.data.repository.query.Param;
import java.time.LocalDateTime;
import java.util.List;

public interface AppointmentRepository extends JpaRepository<Appointment, Integer> {

    @Procedure(procedureName="app.sp_GetAppointmentById")
    Appointment spGetAppointmentById(@Param("AppointmentID") Integer appointmentID);

    @Procedure(procedureName="app.sp_ListAppointments")
    List<Appointment> spListAppointments();

    // JPA Query Methods
    List<Appointment> findByStatus(String status);
    List<Appointment> findByStatusOrderByScheduledForDesc(String status);
}
