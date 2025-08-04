package com.cliente.reserva_consulta.repository;

import java.time.LocalDateTime;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

import com.cliente.reserva_consulta.entity.ReservaConsulta;

public interface ReservaRepository extends JpaRepository<ReservaConsulta,Long>{

    Optional<ReservaConsulta>findByDoctorIdAndFechaHora(Long doctorId,LocalDateTime fechaHora);
} 
