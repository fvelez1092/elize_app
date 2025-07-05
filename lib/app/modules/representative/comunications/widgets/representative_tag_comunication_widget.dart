import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/themes/dark_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Widget que muestra las etiquetas de una comunicación del representante
/// Similar al TagComunicationWidget del personal pero adaptado para representantes
class RepresentativeTagComunicationWidget extends StatelessWidget {
  const RepresentativeTagComunicationWidget(
      {super.key, required this.com, this.showPrioComplete = false});

  final Comunication? com;
  final bool showPrioComplete;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 5,
      runSpacing: 5,
      children: [
        // Etiqueta "Nuevo" para comunicaciones recibidas no vistas
        if (com?.idcategoria == 1 && (com?.visto == false))
          Container(
            decoration: BoxDecoration(
              borderRadius:
                  const BorderRadius.all(Radius.circular(borderRadius)),
              color: Get.theme.colorScheme.inverseSurface,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Text(
              "Nuevo",
              style: TextStyle(
                  fontSize: Get.height < 700
                      ? 10
                      : Get.height < 750
                          ? 11
                          : 12,
                  fontWeight: FontWeight.w600,
                  color: Get.theme.colorScheme.onPrimaryContainer),
            ),
          ),

        // Etiqueta de categoría principal (Enviado/Recibido)
        if (!(com?.programado == true || com?.borrador == true))
          Container(
            decoration: BoxDecoration(
              borderRadius:
                  const BorderRadius.all(Radius.circular(borderRadius)),
              color: Get.theme.colorScheme.inverseSurface,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Text(
              com?.categoria ?? _getCategoriaFallback(),
              style: TextStyle(
                  fontSize: Get.height < 700
                      ? 10
                      : Get.height < 750
                          ? 11
                          : 12,
                  fontWeight: FontWeight.w600,
                  color: com?.idcategoria == 1
                      ? ColorsApp.success // Verde para "Recibido"
                      : Get.theme.colorScheme
                          .onPrimaryContainer), // Default para "Enviado"
            ),
          ),

        // Estado de visto para comunicaciones enviadas
        if (com?.idcategoria == 2 && com?.totalReceptores != null) // Enviadas
          _buildVistoStatus(),

        // Etiqueta "Programado"
        if (com?.programado ?? false)
          Container(
            decoration: BoxDecoration(
              borderRadius:
                  const BorderRadius.all(Radius.circular(borderRadius)),
              color: Get.theme.colorScheme.inverseSurface,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Text(
              "Programado",
              style: TextStyle(
                  fontSize: Get.height < 700
                      ? 10
                      : Get.height < 750
                          ? 11
                          : 12,
                  fontWeight: FontWeight.w600,
                  color: Get.theme.colorScheme.onPrimaryContainer),
            ),
          ),

        // Etiqueta "Borrador"
        if (com?.borrador ?? false)
          Container(
            decoration: BoxDecoration(
              borderRadius:
                  const BorderRadius.all(Radius.circular(borderRadius)),
              color: Get.theme.colorScheme.inverseSurface,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Text(
              "Borrador",
              style: TextStyle(
                  fontSize: Get.height < 700
                      ? 10
                      : Get.height < 750
                          ? 11
                          : 12,
                  fontWeight: FontWeight.w600,
                  color: Get.theme.colorScheme.onSurface),
            ),
          ),

        // Etiqueta "Favorito"
        if (com?.favorito ?? false)
          Container(
            decoration: BoxDecoration(
              borderRadius:
                  const BorderRadius.all(Radius.circular(borderRadius)),
              color: Get.theme.colorScheme.inverseSurface,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Text(
              "Favorito",
              style: TextStyle(
                  fontSize: Get.height < 700
                      ? 10
                      : Get.height < 750
                          ? 11
                          : 12,
                  fontWeight: FontWeight.w600,
                  color: Get.theme.colorScheme.primary),
            ),
          ),

        // Etiqueta "Importante"
        if (com?.importante ?? false)
          Container(
            decoration: BoxDecoration(
              borderRadius:
                  const BorderRadius.all(Radius.circular(borderRadius)),
              color: Get.theme.colorScheme.inverseSurface,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Text(
              "Importante",
              style: TextStyle(
                  fontSize: Get.height < 700
                      ? 10
                      : Get.height < 750
                          ? 11
                          : 12,
                  fontWeight: FontWeight.w600,
                  color: Get.theme.colorScheme.primary),
            ),
          ),

        // Etiqueta "Papelera"
        if (com?.papelera ?? false)
          Container(
            decoration: BoxDecoration(
              borderRadius:
                  const BorderRadius.all(Radius.circular(borderRadius)),
              color: Get.theme.colorScheme.inverseSurface,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Text(
              "Papelera",
              style: TextStyle(
                  fontSize: Get.height < 700
                      ? 10
                      : Get.height < 750
                          ? 11
                          : 12,
                  fontWeight: FontWeight.w600,
                  color: Get.theme.colorScheme.onSurface),
            ),
          ),

        // Etiqueta de prioridad (si no es normal y se quiere mostrar completa)
        if ((com?.idprioridad != null && com?.idprioridad != 1) &&
            showPrioComplete)
          Container(
            decoration: BoxDecoration(
              borderRadius:
                  const BorderRadius.all(Radius.circular(borderRadius)),
              color: Get.theme.colorScheme.inverseSurface,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Text(
              com?.idprioridad == 2 ? "Preocupante" : "Urgente",
              style: TextStyle(
                fontSize: Get.height < 700
                    ? 10
                    : Get.height < 750
                        ? 11
                        : 12,
                fontWeight: FontWeight.w600,
                color: com?.idprioridad == 2
                    ? ColorsApp.warning
                    : ColorsApp.danger,
              ),
            ),
          ),
      ],
    );
  }

  /// Widget para mostrar el estado de visto en comunicaciones enviadas
  Widget _buildVistoStatus() {
    if (com?.totalReceptores == null) return const SizedBox.shrink();

    final totalReceptores = com!.totalReceptores!;
    final totalVistos = com?.totalVistos ?? 0;
    final nombreReceptor = com?.nombreReceptor;

    String statusText;
    Color statusColor = Get.theme.colorScheme.onPrimaryContainer;

    if (totalReceptores == 1) {
      // Enviado a una persona
      statusText = "Enviado a $nombreReceptor";
      if (totalVistos == 1) {
        statusColor = ColorsApp.success; // Verde si ya lo vio
      }
    } else {
      // Enviado a varios
      statusText = "Enviado a varios";
      if (totalVistos == totalReceptores) {
        statusColor = ColorsApp.success; // Verde si todos lo vieron
      }
    }

    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(borderRadius)),
        color: Get.theme.colorScheme.inverseSurface,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Text(
        statusText,
        style: TextStyle(
            fontSize: Get.height < 700
                ? 10
                : Get.height < 750
                    ? 11
                    : 12,
            fontWeight: FontWeight.w600,
            color: statusColor),
      ),
    );
  }

  /// Determina la categoría cuando no viene del backend
  String _getCategoriaFallback() {
    // Lógica temporal hasta que el backend envíe las categorías
    // Por ahora asumimos que todo es "Sin categoría" para representantes
    return "No se cargaron las categorías";
  }
}
