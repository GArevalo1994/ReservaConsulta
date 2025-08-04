package com.cliente.reserva_consulta.dto;

import java.time.LocalDateTime;

import jakarta.validation.constraints.Future;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

public record ReservaRequest(

    @NotNull Long pacienteId,
    @NotNull Long doctorId,
    @Future LocalDateTime fechaHora,
    @NotBlank String motivo
) {} 