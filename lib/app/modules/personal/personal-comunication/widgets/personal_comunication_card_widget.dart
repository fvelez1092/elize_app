import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class ComunicationCardWidget extends StatelessWidget {
  const ComunicationCardWidget({super.key, required this.com});
  // final Comunication comunication;
  final PersonalComunication? com;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          datoTipoComunicacionValues.reverse[com?.tipoComunicacion ?? ''] ?? 'Tipo de comunicacion',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
              fontSize: Get.height < 700
                  ? 12
                  : Get.height < 750
                      ? 13
                      : 14,
              fontWeight: FontWeight.w600,
              color: Get.theme.colorScheme.onPrimary),
        ),
        SizedBox(
            height: Get.height < 700
                ? 4
                : Get.height < 750
                    ? 5
                    : 7),
        Text(
            com?.asunto ??
                'nombre de la comunicacion texto largo para ver como se comporta el texto en la pantalla'
                    .capitalizeFirst!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            // softWrap: true,
            style: TextStyle(
                fontSize: Get.height < 700
                    ? 10
                    : Get.height < 750
                        ? 11
                        : 12,
                fontWeight: FontWeight.w400,
                color: Get.theme.colorScheme.onPrimary)),
        SizedBox(
            height: Get.height < 700
                ? 4
                : Get.height < 750
                    ? 5
                    : 7),
        Row(
          children: [
            Text(
                com == null
                    ? "Grupal (15)"
                    : com?.idforma == 2
                        ? 'Individual (1)'
                        : 'Grupal (15)',
                style: TextStyle(
                    fontSize: Get.height < 700
                        ? 10
                        : Get.height < 750
                            ? 11
                            : 12,
                    fontWeight: FontWeight.w400,
                    color: Get.theme.colorScheme.onSecondary)),
            const SizedBox(width: 5),
            Row(
              children: [
                Text(
                  "5",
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
                Icon(
                  Icons.checklist_rtl_outlined,
                  color: Get.theme.colorScheme.onPrimaryContainer,
                  size: Get.height < 700
                      ? 13
                      : Get.height < 750
                          ? 15
                          : 17,
                ),
              ],
            ),
          ],
        ),
        SizedBox(
            height: Get.height < 700
                ? 4
                : Get.height < 750
                    ? 5
                    : 7),
        Row(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(borderRadius)),
                color: Get.theme.colorScheme.background,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: Text(
                com?.categoria?.name??
                "Enviada",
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
            if(com?.favoritoEncabezado??false)
            Container(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(borderRadius)),
                color: Get.theme.colorScheme.background,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: Text(
                "Enviada",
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
          ],
        ),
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
                // if ((comunication.archivos is bool && comunication.archivos) ||
                //     (comunication.archivos is List && comunication.archivos.isNotEmpty))

                // rotate 90 degree
                Transform.rotate(
                  angle: 215 * 3.14 / 180,
                  child: Icon(
                    Icons.attach_file,
                    color: ColorsApp.black,
                    size: Get.height < 700
                        ? 14
                        : Get.height < 750
                            ? 15
                            : 18,
                    // bold
                    // fontWeight: FontWeight.bold,
                  ),
                ),
                // if (comunication.prioridadComunicacion != PrioridadComunicacion.normal)
                // const SizedBox(width: 5),
                Icon(
                  // comunication.prioridadComunicacion == PrioridadComunicacion.urgente ? Icons.error :
                  Icons.warning,
                  color:
                      //  comunication.prioridadComunicacion == PrioridadComunicacion.urgente
                      //     ? Get.theme.colorScheme.onError
                      //     :
                      ColorsApp.warning,
                  size: Get.height < 700
                      ? 14
                      : Get.height < 750
                          ? 15
                          : 17,
                )
              ],
            )
          ],
        ),
      ],
    );
  }

  Widget _buildDate() {
    // DateTime date = comunication.fechaComunicacion ?? DateTime.now();
    DateTime date = com?.fechaComunicacion?? DateTime.now();
    return Text(
      // comunication.fechaComunicacion == null
      //     ? "Sin fecha"
      //     :
      "${mapDays[date.weekday]}, ${date.day} de ${mapMonths[date.month]} del ${date.year}, ${DateFormat('HH:mm').format(date)}",
      style: TextStyle(
        color: Get.theme.colorScheme.onSecondary,
        fontSize: Get.height < 700
            ? 10
            : Get.height < 750
                ? 11
                : 12,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}
