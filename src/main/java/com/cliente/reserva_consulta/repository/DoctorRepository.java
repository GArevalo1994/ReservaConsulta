package com.cliente.reserva_consulta.repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

import com.cliente.reserva_consulta.entity.Doctor;

public interface DoctorRepository extends JpaRepository<Doctor,Long>{

    Optional<Doctor>findByEmail(String email);
} 
