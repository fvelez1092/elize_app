import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:elize/app/modules/representative/comunications/widgets/representative_tag_comunication_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class ComunicationWidget extends StatelessWidget {
  const ComunicationWidget({
    super.key,
    required this.comunication,
  });

  final Comunication comunication;

  @override
  Widget build(BuildContext context) {
    // Determinar si la comunicación necesita borde naranja
    bool shouldShowOrangeBorder = _shouldShowOrangeBorder();

    return Container(
      padding: const EdgeInsets.all(15),
      // height: 100,
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Get.theme.colorScheme.surface,
        // Borde naranja para comunicaciones recibidas no vistas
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
                      print(
                          "💬 Chat icon shown for: ${comunication.asunto} (respuesta: ${comunication.respuesta})");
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
                  if ((comunication.archivos is bool &&
                          comunication.archivos) ||
                      (comunication.archivos is List &&
                          comunication.archivos.isNotEmpty))

                    // rotate 90 degree
                    Transform.rotate(
                      angle: 215 * 3.14 / 180,
                      child: Icon(
                        Icons.attach_file,
                        color: ColorsApp.black,
                        size: Get.height < 700
                            ? 13
                            : Get.height < 750
                                ? 15
                                : 18,
                        // bold
                        // fontWeight: FontWeight.bold,
                      ),
                    ),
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
                    )
                ],
              )
            ],
          ),
        ],
      ),
    );
  }

  /// Determina si debe mostrar borde naranja
  /// Regla: categoría = recibido && visto = false
  bool _shouldShowOrangeBorder() {
    // Debug: Imprimir valores para diagnosticar
    print("🔍 DEBUG Border Orange:");
    print("   ID: ${comunication.id}");
    print("   idcategoria: ${comunication.idcategoria}");
    print("   categoria: '${comunication.categoria}'");
    print("   visto: ${comunication.visto}");
    print("   asunto: '${comunication.asunto}'");

    // Lógica principal: comunicación recibida y no vista
    bool isRecibido = (comunication.idcategoria == 1 ||
        comunication.categoria?.toLowerCase() == 'recibido');
    bool noVisto = (comunication.visto == false);

    // FALLBACK: Si no hay campos de etiquetas, usar lógica básica
    // Una comunicación no vista del representante probablemente es "recibida"
    if (comunication.idcategoria == null && comunication.categoria == null) {
      // Si no hay categoría definida, asumir que es recibida si no está vista
      noVisto = (comunication.visto == false);
      isRecibido = true; // Asumir recibida por defecto
      print("   FALLBACK mode - assuming received if not seen");
    }

    print("   isRecibido: $isRecibido");
    print("   noVisto: $noVisto");
    print("   shouldShow: ${isRecibido && noVisto}");
    print("   ---");

    return isRecibido && noVisto;
  }

  /// Construye la información del emisor/receptor y estado de visto
  Widget _buildSenderAndReadStatus() {
    return Row(
      children: [
        // Información del emisor (para recibidas) o receptor (para enviadas)
        Text(_getSenderOrReceiverText(),
            style: TextStyle(
                fontSize: Get.height < 700
                    ? 10
                    : Get.height < 750
                        ? 11
                        : 12,
                fontWeight: FontWeight.w400,
                color: Get.theme.colorScheme.onSecondary)),
        const SizedBox(width: 5),

        // Estado de visto para enviadas
        if (_shouldShowReadStatus()) ...[
          Text(
            (comunication.totalVistos ?? 0).toString(),
            style: TextStyle(
              fontSize: Get.height < 700
                  ? 10
                  : Get.height < 750
                      ? 11
                      : 12,
              fontWeight: FontWeight.w600,
              color: Get.theme.colorScheme.onPrimaryContainer,
            ),
          ),
          const SizedBox(width: 2),
          SvgPicture.asset(
            "assets/svgs/icons/check.svg",
            fit: BoxFit.contain,
            height: 10,
            width: 10,
          ),
        ] else if (_shouldShowSingleReadStatus()) ...[
          // Doble check para enviadas a una persona que ya fue vista
          SvgPicture.asset(
            "assets/svgs/icons/check.svg",
            fit: BoxFit.contain,
            height: 10,
            width: 10,
          ),
          const SizedBox(width: 2),
          SvgPicture.asset(
            "assets/svgs/icons/check.svg",
            fit: BoxFit.contain,
            height: 10,
            width: 10,
          ),
        ],
      ],
    );
  }

  /// Obtiene el texto del emisor o receptor según el tipo de comunicación
  String _getSenderOrReceiverText() {
    if (comunication.idcategoria == 1 ||
        comunication.categoria?.toLowerCase() == 'recibido') {
      // Es recibida - mostrar emisor
      return "Recibido de ${comunication.emisor ?? 'Desconocido'}";
    } else if (comunication.idcategoria == 2 ||
        comunication.categoria?.toLowerCase() == 'enviado') {
      // Es enviada
      if (comunication.totalReceptores == 1) {
        return "Enviado a ${comunication.nombreReceptor ?? 'Desconocido'}";
      } else {
        return "Enviado a varios (${comunication.totalReceptores ?? 0})";
      }
    }

    // Fallback: usar emisor como antes
    return comunication.emisor ?? "Desconocido";
  }

  /// Determina si debe mostrar el estado de visto para múltiples receptores
  bool _shouldShowReadStatus() {
    return (comunication.idcategoria == 2 ||
            comunication.categoria?.toLowerCase() == 'enviado') &&
        (comunication.totalReceptores != null &&
            comunication.totalReceptores! > 1) &&
        (comunication.totalVistos != null && comunication.totalVistos! > 0);
  }

  /// Determina si debe mostrar doble check para receptor único
  bool _shouldShowSingleReadStatus() {
    return (comunication.idcategoria == 2 ||
            comunication.categoria?.toLowerCase() == 'enviado') &&
        (comunication.totalReceptores == 1) &&
        (comunication.totalVistos == 1);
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
