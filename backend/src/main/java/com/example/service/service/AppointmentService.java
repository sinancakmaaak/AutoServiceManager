// src/main/java/com/example/service/service/AppointmentService.java
package com.example.service.service;

import com.example.service.dto.AppointmentDTO;
import com.example.service.entity.Appointment;
import com.example.service.repository.AppointmentRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Transactional
public class AppointmentService {
    private final AppointmentRepository repo;

    private AppointmentDTO toDto(Appointment a) {
        return AppointmentDTO.builder()
            .appointmentID(a.getAppointmentID())
            .requestID(a.getRequestID())
            .mechanicID(a.getMechanicID())
            .scheduledFor(a.getScheduledFor())
            .notes(a.getNotes())
            .status(a.getStatus())
            .build();
    }

    private Appointment toEntity(AppointmentDTO dto) {
        return Appointment.builder()
            .appointmentID(dto.getAppointmentID())
            .requestID(dto.getRequestID())
            .mechanicID(dto.getMechanicID())
            .scheduledFor(dto.getScheduledFor())
            .notes(dto.getNotes())
            .status(dto.getStatus())
            .build();
    }

    public AppointmentDTO create(AppointmentDTO dto) {
        Appointment appointment = toEntity(dto);
        Appointment saved = repo.save(appointment);
        return toDto(saved);
    }

    public AppointmentDTO approveAppointment(Integer appointmentId) {
        Appointment appointment = repo.findById(appointmentId)
            .orElseThrow(() -> new RuntimeException("Appointment not found"));
        appointment.setStatus("APPROVED");
        Appointment saved = repo.save(appointment);
        return toDto(saved);
    }

    public AppointmentDTO rejectAppointment(Integer appointmentId) {
        Appointment appointment = repo.findById(appointmentId)
            .orElseThrow(() -> new RuntimeException("Appointment not found"));
        appointment.setStatus("REJECTED");
        Appointment saved = repo.save(appointment);
        return toDto(saved);
    }

    public AppointmentDTO completeAppointment(Integer appointmentId) {
        Appointment appointment = repo.findById(appointmentId)
            .orElseThrow(() -> new RuntimeException("Appointment not found"));
        appointment.setStatus("COMPLETED");
        Appointment saved = repo.save(appointment);
        return toDto(saved);
    }

    @Transactional(readOnly = true)
    public List<AppointmentDTO> listAll() {
        return repo.spListAppointments().stream().map(this::toDto).collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public List<AppointmentDTO> listByStatus(String status) {
        return repo.findByStatus(status).stream().map(this::toDto).collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public AppointmentDTO getById(Integer id) {
        return toDto(repo.spGetAppointmentById(id));
    }
}
