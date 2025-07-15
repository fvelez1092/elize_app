import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/modules/active-chats/controllers/active_chats_controller.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class ActiveChatItemWidget extends StatelessWidget {
  final dynamic
      comunicacion; // Acepta tanto Comunication como PersonalComunication
  final VoidCallback onTap;

  const ActiveChatItemWidget({
    super.key,
    required this.comunicacion,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ActiveChatsController>();

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: !_isVisto()
              ? ColorsApp.warning.withOpacity(0.3)
              : Get.theme.colorScheme.outline.withOpacity(0.1),
          width: !_isVisto() ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Get.theme.colorScheme.shadow.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Contenido principal
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Línea 1: Asunto + tiempo restante
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              _getAsunto(),
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Get.theme.colorScheme.onSurface,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          _buildTimeRemaining(controller),
                        ],
                      ),

                      const SizedBox(height: 4),

                      // Línea 2: Tipo de comunicación + etiqueta "Sin leer"
                      Row(
                        children: [
                          Text(
                            _getTipo(),
                            style: TextStyle(
                              fontSize: 12,
                              color: Get.theme.colorScheme.primary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          if (!_isVisto()) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: ColorsApp.warning.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                    color: ColorsApp.warning.withOpacity(0.3)),
                              ),
                              child: Text(
                                "Sin leer",
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: ColorsApp.warning,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),

                      const SizedBox(height: 4),

                      // Línea 3: Emisor
                      // Text(
                      //   _getEmisorText(),
                      //   style: TextStyle(
                      //     fontSize: 12,
                      //     color:
                      //         Get.theme.colorScheme.onSurface.withOpacity(0.6),
                      //   ),
                      //   maxLines: 1,
                      //   overflow: TextOverflow.ellipsis,
                      // ),

                      // const SizedBox(height: 8),

                      // Línea 4: Último mensaje
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              controller.getUltimoMensaje(comunicacion),
                              style: TextStyle(
                                fontSize: 14,
                                color: Get.theme.colorScheme.onSurface
                                    .withOpacity(0.8),
                                fontStyle: _tieneRespuestas()
                                    ? FontStyle.normal
                                    : FontStyle.italic,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          _buildChatStats(),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Métodos auxiliares para acceso seguro a propiedades

  String _getAsunto() {
    if (comunicacion is Comunication) {
      return (comunicacion as Comunication).asunto ?? "Sin asunto";
    } else if (comunicacion is PersonalComunication) {
      return (comunicacion as PersonalComunication).asunto ?? "Sin asunto";
    }
    return "Sin asunto";
  }

  String _getTipo() {
    if (comunicacion is Comunication) {
      return (comunicacion as Comunication).tipo ?? "General";
    } else if (comunicacion is PersonalComunication) {
      return (comunicacion as PersonalComunication).tipoComunicacion ??
          "General";
    }
    return "General";
  }

  bool _isVisto() {
    if (comunicacion is Comunication) {
      return (comunicacion as Comunication).visto == true;
    } else if (comunicacion is PersonalComunication) {
      // Para PersonalComunication, necesitamos verificar si está visto
      // Por defecto, las comunicaciones de personal se consideran vistas si no se especifica lo contrario
      return true; // Ajustar según la lógica de negocio
    }
    return true;
  }

  bool _tieneRespuestas() {
    if (comunicacion is Comunication) {
      return (comunicacion as Comunication).tieneRespuestas;
    } else if (comunicacion is PersonalComunication) {
      final personal = comunicacion as PersonalComunication;
      return personal.respuestas != null && personal.respuestas!.isNotEmpty;
    }
    return false;
  }

  DateTime? _getFechaComunicacion() {
    if (comunicacion is Comunication) {
      return (comunicacion as Comunication).fechaComunicacion;
    } else if (comunicacion is PersonalComunication) {
      return (comunicacion as PersonalComunication).fechaCreacion;
    }
    return null;
  }

  int _getTotalRespuestas() {
    if (comunicacion is Comunication) {
      return (comunicacion as Comunication).totalRespuestas;
    } else if (comunicacion is PersonalComunication) {
      final personal = comunicacion as PersonalComunication;
      return personal.respuestas?.length ?? 0;
    }
    return 0;
  }

  bool _tieneArchivos() {
    if (comunicacion is Comunication) {
      return (comunicacion as Comunication).tieneArchivos;
    } else if (comunicacion is PersonalComunication) {
      final personal = comunicacion as PersonalComunication;
      return personal.archivos == true;
    }
    return false;
  }

  int? _getIdPrioridad() {
    if (comunicacion is Comunication) {
      return (comunicacion as Comunication).idprioridad;
    } else if (comunicacion is PersonalComunication) {
      return (comunicacion as PersonalComunication).idprioridad;
    }
    return null;
  }

  bool _isRecibido() {
    if (comunicacion is Comunication) {
      return (comunicacion as Comunication).isRecibido;
    } else if (comunicacion is PersonalComunication) {
      // Para PersonalComunication, verificar si es recibida por categoría
      final personal = comunicacion as PersonalComunication;
      return personal.idcategoria == 1; // 1 = recibida, 2 = enviada
    }
    return false;
  }

  String? _getEmisor() {
    if (comunicacion is Comunication) {
      return (comunicacion as Comunication).emisor;
    } else if (comunicacion is PersonalComunication) {
      // Para PersonalComunication, el emisor puede estar en otro campo
      // Necesitamos revisar la estructura del modelo
      return "Sistema"; // Placeholder - revisar estructura real
    }
    return null;
  }

  String? _getNombreReceptor() {
    if (comunicacion is Comunication) {
      return (comunicacion as Comunication).nombreReceptor;
    } else if (comunicacion is PersonalComunication) {
      return (comunicacion as PersonalComunication).nombreReceptor;
    }
    return null;
  }

  Widget _buildTimeRemaining(ActiveChatsController controller) {
    final tiempoRestante = controller.getTiempoRestante(comunicacion);
    Color color = ColorsApp.success;

    if (tiempoRestante.contains("horas") ||
        tiempoRestante.contains("minutos")) {
      color = ColorsApp.warning;
    } else if (tiempoRestante == "Expirado") {
      color = ColorsApp.danger;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        tiempoRestante,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }

  Widget _buildChatStats() {
    return Column(
      children: [
        // Fecha de la comunicación
        if (_getFechaComunicacion() != null)
          Text(
            DateFormat('dd/MM').format(_getFechaComunicacion()!),
            style: TextStyle(
              fontSize: 11,
              color: Get.theme.colorScheme.onSurface.withOpacity(0.5),
            ),
          ),

        const SizedBox(height: 4),

        // Indicadores de estado
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Número de respuestas
            if (_tieneRespuestas()) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: ColorsApp.success.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  "${_getTotalRespuestas()}",
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: ColorsApp.success,
                  ),
                ),
              ),
              const SizedBox(width: 4),
            ],

            // Indicador de archivos
            if (_tieneArchivos())
              Icon(
                Icons.attach_file,
                size: 14,
                color: Get.theme.colorScheme.onSurface.withOpacity(0.5),
              ),

            // Indicador de prioridad
            if (_getIdPrioridad() != null && _getIdPrioridad()! > 1) ...[
              const SizedBox(width: 4),
              Icon(
                _getIdPrioridad() == 3 ? Icons.priority_high : Icons.warning,
                size: 14,
                color: _getIdPrioridad() == 3
                    ? ColorsApp.danger
                    : ColorsApp.warning,
              ),
            ],
          ],
        ),
      ],
    );
  }

  String _getEmisorText() {
    if (_isRecibido()) {
      return "De: ${_getEmisor() ?? 'Desconocido'}";
    } else {
      return "Para: ${_getNombreReceptor() ?? 'Múltiples destinatarios'}";
    }
  }
}
