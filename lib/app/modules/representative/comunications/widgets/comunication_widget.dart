import 'package:elize/app/data/models/global/enum_prioridad_comunicacion.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:elize/app/modules/representative/comunications/widgets/representative_tag_comunication_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class ComunicationWidget extends StatelessWidget {
  /// Si es false, desactiva el borde naranja para comunicaciones no leídas
  /// Mantiene la funcionalidad disponible para uso futuro
  final bool showUnreadBorder;

  const ComunicationWidget({
    super.key,
    required this.comunication,
    this.showUnreadBorder = false, // ✅ Por defecto DESACTIVADO
  });

  final Comunication comunication;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    // ✅ Determinar si la comunicación necesita borde naranja (solo si está habilitado)
    bool shouldShowOrangeBorder = showUnreadBorder && _shouldShowOrangeBorder();

    return Container(
      padding: const EdgeInsets.all(15),
      // height: 100,
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Get.theme.colorScheme.surface,
        // ✅ Borde naranja controlable para comunicaciones recibidas no vistas
        border: shouldShowOrangeBorder
            ? Border.all(color: ColorsApp.warning, width: 2)
            : null,
        // color: Get.theme.colorScheme.onInverseSurface,
        // border onley left
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            comunication.tipo!,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Get.theme.colorScheme.primaryContainer,
              fontSize: Get.height < 700
                  ? 11
                  : Get.height < 750
                      ? 12
                      : 14,
              fontWeight: FontWeight.w600,
            ),
            // textAlign: TextAlign.start,
          ),
          SizedBox(
              height: Get.height < 700
                  ? 4
                  : Get.height < 750
                      ? 5
                      : 7),
          Text(
            comunication.asunto!,
            style: TextStyle(
                color: Get.theme.colorScheme.onPrimary,
                fontSize: Get.height < 700
                    ? 9
                    : Get.height < 750
                        ? 10
                        : 12,
                fontWeight: FontWeight.w400),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(
              height: Get.height < 700
                  ? 4
                  : Get.height < 750
                      ? 5
                      : 7),

          // Información del emisor/receptor y estado de visto
          _buildSenderAndReadStatus(),

          SizedBox(
              height: Get.height < 700
                  ? 4
                  : Get.height < 750
                      ? 5
                      : 7),

          // Widget de etiquetas (como el personal)
          RepresentativeTagComunicationWidget(com: comunication),

          SizedBox(
              height: Get.height < 700
                  ? 4
                  : Get.height < 750
                      ? 5
                      : 7),
          Row(
            children: [
              Expanded(
                child: _buildDate(),
              ),
              Row(
                children: [
                  if (comunication.respuesta ?? false) ...[
                    // const SizedBox(width: 5),
                    () {
                      return Icon(
                        Icons.chat_outlined,
                        // color: comunication.prioridadComunicacion ==
                        //         PrioridadComunicacion.urgente
                        //     ? Get.theme.colorScheme.onError
                        //     : ColorsApp.warning,
                        size: Get.height < 700
                            ? 13
                            : Get.height < 750
                                ? 15
                                : 18,
                      );
                    }(),
                  ],
                  if (comunication.tieneArchivos ?? false) ...[
                    // rotate 90 degree
                    Transform.rotate(
                      angle: 215 * 3.14 / 180,
                      child: Icon(
                        Icons.attach_file,
                        color: Get.theme.colorScheme.onSurface,
                        size: Get.height < 700
                            ? 13
                            : Get.height < 750
                                ? 15
                                : 18,
                        // bold
                        // fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                  // Prioridad usando los nuevos campos del modelo
                  if (_shouldShowPriorityIcon())
                    Icon(
                      _getPriorityIcon(),
                      color: _getPriorityColor(),
                      size: Get.height < 700
                          ? 13
                          : Get.height < 750
                              ? 15
                              : 18,
                    ),
                  if (comunication.mensajesSinLeer != null &&
                      comunication.mensajesSinLeer! > 0)
                    Text(
                      comunication.mensajesSinLeer.toString(),
                      style: TextStyle(
                        color: ColorsApp.warning,
                        fontSize: Get.height < 700
                            ? 13
                            : Get.height < 750
                                ? 15
                                : 18,
                      ),
                    ),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }

  /// Determina si debe mostrar borde naranja
  /// Regla: comunicación recibida && visto = false
  bool _shouldShowOrangeBorder() {
    // Comunication? comunicacion =
    //     GlobalMemory.to.comunicacionRepresentanteSeleccionada;

    // return false;
    // Usar los getters calculados del modelo refactorizado
    return comunication.isRecibido && (comunication.visto == false);
  }

  /// Construye la información del emisor/receptor y estado de visto
  Widget _buildSenderAndReadStatus() {
    return Row(
      children: [
        // Información del emisor (para recibidas) o receptor (para enviadas)
        Expanded(
          child: Text(
            _getSenderOrReceiverText(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
                fontSize: Get.height < 700
                    ? 10
                    : Get.height < 750
                        ? 11
                        : 12,
                fontWeight: FontWeight.w400,
                color: Get.theme.colorScheme.onSecondary),
          ),
        ),
      ],
    );
  }

  /// Obtiene el texto del emisor o receptor según el tipo de comunicación
  /// Usa las categorías dinámicas del backend en lugar de nombres hardcodeados
  String _getSenderOrReceiverText() {
    // Obtener la categoría dinámica desde el backend
    String categoriaEnPlural = comunication.categoriaCalculada.trim();

    // Retirar la S de la categoría si es que existe
    String categoria = (categoriaEnPlural.endsWith('s') && categoriaEnPlural.length > 1)
        ? categoriaEnPlural.substring(0, categoriaEnPlural.length - 1)
        : categoriaEnPlural;

    if (comunication.isRecibido) {
      // Es recibida - mostrar emisor con categoría dinámica
      return "$categoria de ${comunication.emisor ?? 'Desconocido'}";
    } else if (comunication.isEnviado) {
      // Es enviada - determinar receptor
      String? receptor = _getReceptorName();

      if (receptor != null && receptor.isNotEmpty) {
        return "$categoria a $receptor";
      } else {
        // Para actividades o comunicaciones sin receptor específico
        return categoria;
      }
    }

    // Fallback: usar emisor como antes
    return comunication.emisor ?? "Desconocido";
  }

  /// Obtiene el nombre del receptor, priorizando nombreReceptor y usando comunicacionesDetalle como fallback
  String? _getReceptorName() {
    // Prioridad 1: nombreReceptor si está disponible y no está vacío
    if (comunication.nombreReceptor != null && comunication.nombreReceptor!.trim().isNotEmpty) {
      return comunication.nombreReceptor;
    }

    // Prioridad 2: usar el primer receptor de comunicacionesDetalle
    if (comunication.comunicacionesDetalle != null && 
        comunication.comunicacionesDetalle!.isNotEmpty) {
      final detalle = comunication.comunicacionesDetalle!.first;
      if (detalle.receptor != null && detalle.receptor!.trim().isNotEmpty) {
        return detalle.receptor;
      }
    }

    // Sin receptor específico
    return null;
  }

  /// Determina si debe mostrar el ícono de prioridad
  bool _shouldShowPriorityIcon() {
    // Usar el nuevo campo idprioridad si está disponible, sino el enum anterior
    if (comunication.idprioridad != null) {
      return comunication.idprioridad != 1; // 1 = normal
    }
    return comunication.prioridadComunicacion != PrioridadComunicacion.normal;
  }

  /// Obtiene el ícono de prioridad
  IconData _getPriorityIcon() {
    if (comunication.idprioridad != null) {
      return comunication.idprioridad == 2 ? Icons.warning : Icons.error;
    }
    return comunication.prioridadComunicacion == PrioridadComunicacion.urgente
        ? Icons.error
        : Icons.warning;
  }

  /// Obtiene el color de prioridad
  Color _getPriorityColor() {
    if (comunication.idprioridad != null) {
      return comunication.idprioridad == 2
          ? ColorsApp.warning
          : ColorsApp.danger;
    }
    return comunication.prioridadComunicacion == PrioridadComunicacion.urgente
        ? Get.theme.colorScheme.onError
        : ColorsApp.warning;
  }

  Widget _buildDate() {
    DateTime date = comunication.fechaComunicacion ?? DateTime.now();
    return Text(
      comunication.fechaComunicacion == null
          ? "Sin fecha"
          : "${mapDays[date.weekday]}, ${date.day} de ${mapMonths[date.month]} del ${date.year}, ${DateFormat('HH:mm').format(date)}",
      style: TextStyle(
        color: Get.theme.colorScheme.onSecondary,
        fontSize: Get.height < 700
            ? 9
            : Get.height < 750
                ? 10
                : 12,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}
