import 'package:elize/app/data/models/global/justifications_response_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

/// Widget que muestra los detalles expandidos de una justificación
class JustificationDetailsWidget extends StatelessWidget {
  final Justification justification;

  const JustificationDetailsWidget({
    super.key,
    required this.justification,
  });

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.surface,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(12),
          bottomRight: Radius.circular(12),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey. withValues(alpha: 0.1),
            spreadRadius: 1,
            blurRadius: 3,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header con información general
            _buildHeaderInfo(),
            
            const SizedBox(height: 16),
            
            // Título de clases justificadas
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              decoration: BoxDecoration(
                color: Get.theme.primaryColor. withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                "📚 Clases Justificadas",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Get.theme.primaryColor,
                ),
              ),
            ),
            
            const SizedBox(height: 12),
            
            // Lista de materias justificadas
            ...justification.clases.map((clase) => _buildMateriaCard(clase)),
          ],
        ),
      ),
    );
  }

  /// Construye el header con información general de la justificación
  Widget _buildHeaderInfo() {
    final fechaFormateada = _formatearFechaCompleta(justification.fechaJustificacion);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Curso
        Row(
          children: [
            Icon(
              Icons.school,
              size: 18,
              color: Get.theme.primaryColor,
            ),
            const SizedBox(width: 8),
            Text(
              "Curso: ${justification.estudiante.cursoParalelo}",
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        
        const SizedBox(height: 8),
        
        // Fecha
        Row(
          children: [
            Icon(
              Icons.calendar_today,
              size: 18,
              color: Get.theme.primaryColor,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                "Fecha: $fechaFormateada",
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// Construye una card para cada materia justificada
  Widget _buildMateriaCard(Clase clase) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey. withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Nombre de la materia
            Container(
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
              decoration: BoxDecoration(
                color: Get.theme.primaryColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                clase.nombreClase,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            
            const SizedBox(height: 12),
            
            // Descripción
            if (clase.descripcion.isNotEmpty) ...[
              Text(
                "Descripción:",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Get.theme.primaryColor,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                clase.descripcion,
                style: const TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 12),
            ],
            
            // Horarios
            Text(
              "Horarios:",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Get.theme.primaryColor,
              ),
            ),
            const SizedBox(height: 8),
            
            // Lista de horarios
            ...clase.horas.map((hora) => _buildHorarioRow(hora)),
            
            const SizedBox(height: 12),
            
            // Fecha de creación
            Row(
              children: [
                Icon(
                  Icons.access_time,
                  size: 16,
                  color: Colors.grey[600],
                ),
                const SizedBox(width: 4),
                Text(
                  "Creado: ${_formatearFechaCreacion(clase.creado)}",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Construye una fila para cada horario
  Widget _buildHorarioRow(Hora hora) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Colors.grey. withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // Número de hora
          Container(
            width: 70,
            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
            decoration: BoxDecoration(
              color: Get.theme.primaryColor. withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              "Hora ${hora.ordenHora}",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Get.theme.primaryColor,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          
          const SizedBox(width: 12),
          
          // Rango horario
          Expanded(
            child: Text(
              "${hora.horaInicio} - ${hora.horaFin}",
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          
          const SizedBox(width: 8),
          
          // Estado
          Container(
            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
            decoration: BoxDecoration(
              color: _getEstadoColor(hora.estadoJustificacionNombre),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              hora.estadoJustificacionNombre,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Obtiene el color según el estado de la justificación
  Color _getEstadoColor(String estado) {
    switch (estado.toLowerCase()) {
      case 'pendiente':
        return Colors.orange;
      case 'aprobado':
      case 'aprobada':
        return Colors.green;
      case 'rechazado':
      case 'rechazada':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  /// Formatea la fecha completa (ej: "Viernes, 5 de septiembre de 2025")
  String _formatearFechaCompleta(DateTime fecha) {
    try {
      final format = DateFormat('EEEE, d \'de\' MMMM \'de\' yyyy', 'es');
      final fechaFormateada = format.format(fecha);
      return fechaFormateada.isEmpty ? DateFormat('dd/MM/yyyy').format(fecha) : 
             fechaFormateada[0].toUpperCase() + fechaFormateada.substring(1);
    } catch (e) {
      // Fallback si hay problemas con la localización
      return DateFormat('dd/MM/yyyy').format(fecha);
    }
  }

  /// Formatea la fecha de creación
  String _formatearFechaCreacion(String fechaCreado) {
    try {
      // Intentar parsear la fecha del servidor
      final fecha = DateTime.parse(fechaCreado);
      return DateFormat('dd/MM/yyyy HH:mm').format(fecha);
    } catch (e) {
      // Si no se puede parsear, devolver tal como viene
      return fechaCreado;
    }
  }
}
