import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:elize/app/modules/representative/comunications/controllers/comunications_controller.dart';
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
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Wrap(
      spacing: 5,
      runSpacing: 5,
      children: [
        // Etiqueta "Nuevo" para comunicaciones recibidas no vistas
        // FIX: Lógica mejorada - verificar que sea realmente recibida Y no vista
        // Antes: (com?.isRecibido == true && com?.visto == false)
        if (_shouldShowNewTag())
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
        Container(
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(borderRadius)),
            color: Get.theme.colorScheme.inverseSurface,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: Text(
            com?.categoriaCalculada ?? "Sin categoría",
            style: TextStyle(
                fontSize: Get.height < 700
                    ? 10
                    : Get.height < 750
                        ? 11
                        : 12,
                fontWeight: FontWeight.w600,
                color: com?.isRecibido == true
                    ? ColorsApp.success // Verde para "Recibido"
                    : Get.theme.colorScheme
                        .onPrimaryContainer), // Azul para "Enviado"
          ),
        ),

        // Etiqueta de prioridad (si no es normal y se quiere mostrar completa)
        if ((com?.idprioridad != null && com?.idprioridad == 2 ||
                com?.idprioridad == 3) &&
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

  /// Determina si debe mostrar la etiqueta "Nuevo"
  /// Lógica mejorada para verificar que sea realmente una comunicación recibida no vista
  bool _shouldShowNewTag() {
    if (com == null) return false;

    // Debe ser recibida (no enviada por el usuario)
    bool isRecibida = com!.isRecibido;

    // No debe estar vista
    bool noVista = com!.visto == false || com!.visto == null;

    // Verificación adicional: si tiene categoría del backend, validar que no sea "enviada"
    if (com!.categoria != null) {
      bool esEnviadaPorUsuario =
          ComunicationsController.isCategoriaDinamicaEnviados(com!.categoria);
      if (esEnviadaPorUsuario) {
        return false; // No mostrar "Nuevo" en comunicaciones enviadas por el usuario
      }
    }

    return isRecibida && noVista;
  }
}
