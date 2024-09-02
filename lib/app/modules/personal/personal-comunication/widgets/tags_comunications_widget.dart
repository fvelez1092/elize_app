import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TagComunicationWidget extends StatelessWidget {
  const TagComunicationWidget({
    super.key,
    required this.com,
  });

  final PersonalComunication? com;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 5,
      runSpacing: 5,
      children: [
        if (!(com?.programado == true || com?.borrador == true))
          Container(
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(borderRadius)),
              color: Get.theme.colorScheme.background,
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
                  color: Get.theme.colorScheme.onPrimaryContainer),
            ),
          ),
        if (com?.programado ?? false)
          Container(
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(borderRadius)),
              color: Get.theme.colorScheme.background,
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
              borderRadius: const BorderRadius.all(Radius.circular(borderRadius)),
              color: Get.theme.colorScheme.background,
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
              borderRadius: const BorderRadius.all(Radius.circular(borderRadius)),
              color: Get.theme.colorScheme.background,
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
              borderRadius: const BorderRadius.all(Radius.circular(borderRadius)),
              color: Get.theme.colorScheme.background,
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
              borderRadius: const BorderRadius.all(Radius.circular(borderRadius)),
              color: Get.theme.colorScheme.background,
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
      ],
    );
  }
}
