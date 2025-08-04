package com.cliente.reserva_consulta.repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

import com.cliente.reserva_consulta.entity.Paciente;

public interface PacienteRepository extends JpaRepository<Paciente,Long>{
    Optional<Paciente>findByEmail(String email);
} 
