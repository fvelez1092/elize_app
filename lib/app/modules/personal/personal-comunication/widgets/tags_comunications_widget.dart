import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/themes/dark_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TagComunicationWidget extends StatelessWidget {
  const TagComunicationWidget(
      {super.key, required this.com, this.showPrioComplete = false});

  final PersonalComunication? com;
  final bool showPrioComplete;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    final String? categoria = com?.categoria?.toLowerCase();
    final int? idemisor = com?.idemisor;
    final idPersonal = GlobalMemory.to.institution.idpersona;

    // Es recibido sí la categoría es "recibidos" o
    // si el emisor es diferente al usuario actual
    final bool esRecibido = categoria == "recibidos" ||
        ((idemisor != null && idemisor != 0) && idemisor != idPersonal);

    return Wrap(
      spacing: 5,
      runSpacing: 5,
      children: [
        if (esRecibido && com?.visto == false) ...[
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
          )
        ],
        if (!(com?.programado == true || com?.borrador == true))
          Container(
            decoration: BoxDecoration(
              borderRadius:
                  const BorderRadius.all(Radius.circular(borderRadius)),
              color: Get.theme.colorScheme.inverseSurface,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Text(
              com?.categoria ?? "Enviada",
              style: TextStyle(
                  fontSize: Get.height < 700
                      ? 10
                      : Get.height < 750
                          ? 11
                          : 12,
                  fontWeight: FontWeight.w600,
                  color: com?.idcategoria == 1
                      ? ColorsApp.success
                      : Get.theme.colorScheme.onPrimaryContainer),
            ),
          ),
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
        if (showPrioComplete &&
            com?.idprioridad != null &&
            [2, 3].contains(com?.idprioridad))
          // Icon(
          //   // comunication.prioridadComunicacion == PrioridadComunicacion.urgente ? Icons.error :
          //   com?.idprioridad == 2 ? Icons.warning : Icons.error,
          //   color:
          //       //  comunication.prioridadComunicacion == PrioridadComunicacion.urgente
          //       //     ? Get.theme.colorScheme.onError
          //       //     :
          //       com?.idprioridad == 2 ? ColorsApp.warning : ColorsApp.danger,
          //   size: Get.height < 700
          //       ? 14
          //       : Get.height < 750
          //           ? 15
          //           : 17,
          // )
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
}
