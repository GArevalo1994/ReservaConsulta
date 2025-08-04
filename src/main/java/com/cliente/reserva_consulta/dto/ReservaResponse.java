package com.cliente.reserva_consulta.dto;

import java.time.LocalDateTime;

public record ReservaResponse(

    Long reservaId,
    String pacienteId,
    String doctorNombre,
    LocalDateTime fechaHora,
    String motivo,
    String estado
) {
} 
