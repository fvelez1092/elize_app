import 'package:elize/app/data/models/global/justifications_response_model.dart';
import 'package:elize/app/helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:intl/intl.dart';
import 'package:cached_network_image/cached_network_image.dart';

class CardJustificationWidget extends StatelessWidget {
  final Justification? justificacion;
  final bool loading;
  final VoidCallback? onTap;
  final bool isExpanded;
  final int? index; // Agregar índice para numeración

  const CardJustificationWidget({
    super.key,
    required this.justificacion,
    this.loading = true,
    this.onTap,
    this.isExpanded = false,
    this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: loading,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 3,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: loading ? null : onTap,
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(children: [

                  // Foto del estudiante
                  _buildStudentPhoto(),
                  
                  // const SizedBox(height: 16),

                  // Badge con número de justificación
                  // _buildNumberBadge(),

                  ]),
                  const SizedBox(width: 12),

                  // Información del estudiante y justificación
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Nombre del estudiante (máximo 25 caracteres)
                        Text(
                          loading
                              ? 'Nombre del estudiante ejemplo'
                              : _truncateText(
                                  justificacion?.estudiante.estudiante ??
                                      'Sin nombre',
                                  25),
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),

                        const SizedBox(height: 2),

                        // Curso del estudiante
                        Text(
                          loading
                              ? 'CURSO DE EJEMPLO [MODALIDAD]'
                              : _truncateText(
                                  justificacion?.estudiante.cursoParalelo ??
                                      'Sin curso',
                                  35),
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey[600],
                          ),
                        ),

                        const SizedBox(height: 6),

                        // Día + etiqueta de horas pendientes
                        Row(
                            children: [
                            // Día de la semana (día en negrita)
                            if (loading)
                              Text(
                              'Lunes, 22 ago. 2025',
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                color: Colors.grey[500],
                              ),
                              )
                            else
                              RichText(
                              text: TextSpan(
                                children: [
                                TextSpan(
                                  text: "${_getDayOfWeek()}, ",
                                  style: TextStyle(
                                  fontWeight: FontWeight.bold, // negrita solo el día
                                  color: Colors.blue[600],
                                  fontSize: 13,
                                  ),
                                ),
                                TextSpan(
                                  text: _formatJustificationDate(),
                                  style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  color: Colors.blue[600],
                                  fontSize: 13,
                                  ),
                                ),
                                ],
                              ),
                              ),
                          ],
                        ),

                        const SizedBox(height: 4),
                        
                        // Fila con etiqueta de horas pendientes e indicador de archivos
                        Row(
                          children: [
                            // Etiqueta de horas pendientes
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color:
                                    loading ? Colors.grey[200] : Colors.orange[100],
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                loading
                                    ? '1 hora pendiente'
                                    : _getPendingHoursText(),
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                  color: loading
                                      ? Colors.grey[500]
                                      : Colors.orange[700],
                                ),
                              ),
                            ),
                            
                            const SizedBox(width: 6),
                            
                            // Indicador de archivos adjuntos
                            if (!loading && _hasAttachments())
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.blue[100],
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.attach_file,
                                      size: 10,
                                      color: Colors.blue[700],
                                    ),
                                    const SizedBox(width: 2),
                                    Text(
                                      'Archivos',
                                      style: TextStyle(
                                        fontSize: 9,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.blue[700],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  
                  // Icono de expansión
                  Icon(
                    isExpanded ? Icons.expand_less : Icons.expand_more,
                    color: Colors.grey[600],
                    size: 24,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Construye el badge con el número de justificación
  /// 
  /// [index] número de justificación para mostrar
  /// Resultado: Container circular con número
  Widget _buildNumberBadge() {
    if (loading) {
      return Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          color: Colors.grey[400],
          borderRadius: BorderRadius.circular(12),
        ),
      );
    }

    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: Get.theme.primaryColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white, width: 1.5),
      ),
      child: Center(
        child: Text(
          '${(index ?? 0) + 1}',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  /// Construye la foto del estudiante
  /// 
  /// Resultado: Container con foto o icono de placeholder
  Widget _buildStudentPhoto() {
    if (loading) {
      return Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(20),
        ),
      );
    }

    // Construir URL completa para la foto del estudiante
    final foto = justificacion?.estudiante.foto;
    String? photoUrl;

    if (foto is Map<String, dynamic>) {
      // Obtener el thumbnail del objeto foto
      final thumbnail = foto['thumbnail'];
      if (thumbnail != null && thumbnail.toString().isNotEmpty) {
        // Construir URL completa: filesUrl + "/" + thumbnail
        photoUrl = '$filesUrl/$thumbnail';
      }
    } else if (foto is String && foto.isNotEmpty) {
      // Si es string directo, asumir que ya incluye el path completo
      photoUrl = foto.startsWith('http') ? foto : '$filesUrl/$foto';
    }

    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: photoUrl != null && photoUrl.isNotEmpty
            ? CachedNetworkImage(
                imageUrl: photoUrl,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: Colors.grey[200],
                  child: Icon(Icons.person, color: Colors.grey[400], size: 20),
                ),
                errorWidget: (context, url, error) => Container(
                  color: Colors.grey[200],
                  child: Icon(Icons.person, color: Colors.grey[400], size: 20),
                ),
              )
            : Container(
                color: Colors.grey[200],
                child: Icon(Icons.person, color: Colors.grey[400], size: 20),
              ),
      ),
    );
  }

  /// Trunca el texto y agrega puntos suspensivos si es necesario
  String _truncateText(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength - 3)}...';
  }

  /// Obtiene el día de la semana basado en las clases de la justificación
  String _getDayOfWeek() {
    if (justificacion?.clases.isEmpty ?? true) return 'Sin día';

    // Buscar el primer día disponible en las horas de las clases
    for (final clase in justificacion!.clases) {
      if (clase.horas.isNotEmpty) {
        return clase.horas.first.dia;
      }
    }

    return 'Sin día';
  }

  /// Calcula y formatea el texto de horas pendientes
  String _getPendingHoursText() {
    if (justificacion?.clases.isEmpty ?? true) return '0 horas';

    int totalHours = 0;
    int pendingHours = 0;

    for (final clase in justificacion!.clases) {
      totalHours += clase.horas.length;

      // Contar horas pendientes (estado 1 = "Pendiente")
      for (final hora in clase.horas) {
        if (hora.idEstadoJustificacion == 1) {
          pendingHours++;
        }
      }
    }

    if (pendingHours == 0) {
      return totalHours == 1
          ? '1 hora completada'
          : '$totalHours horas completadas';
    } else {
      return pendingHours == 1
          ? '1 hora pendiente'
          : '$pendingHours horas pendientes';
    }
  }

  /// Formatea la fecha de justificación en el formato requerido
  String _formatJustificationDate() {
    if (justificacion?.fechaJustificacion == null) return 'Sin fecha';

    final date = justificacion!.fechaJustificacion;
    final formatter = DateFormat('dd MMM yyyy', 'es');
    return formatter.format(date).replaceAll('.', '');
  }

  /// Verifica si la justificación tiene archivos adjuntos
  /// 
  /// Resultado: true si tiene urlStorage válido, false en caso contrario
  bool _hasAttachments() {
    final urlStorage = justificacion?.urlStorage;
    return urlStorage != null && urlStorage.isNotEmpty;
  }
}
