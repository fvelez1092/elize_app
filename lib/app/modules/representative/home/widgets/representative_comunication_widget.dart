import 'package:elize/app/data/models/global/enum_prioridad_comunicacion.dart';
import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';

class NewComunicationWidget extends StatelessWidget {
  const NewComunicationWidget(
      {super.key, required this.comunication, this.loading = true});
  final Comunication? comunication;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    DateTime date = comunication?.fechaComunicacion! ?? DateTime.now();

    // ?? comunication.comunicado2!;
    return Skeletonizer(
      enabled: loading,
      child: loading
          ? skeleton()
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                titleActivitie(),
                const SizedBox(height: 4),
                Text(
                  comunication!.asunto!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      fontSize: Get.height < 700
                          ? 9
                          : Get.height < 750
                              ? 10
                              : 12,
                      fontWeight: FontWeight.w400,
                      color: Get.theme.colorScheme.primaryContainer),
                ),
                const SizedBox(height: 4),

                Row(
                  children: [
                    if (comunication!.tieneArchivos == true)...[

                      // rotate 90 degree
                      Transform.rotate(
                        angle: 215 * 3.14 / 180,
                        child: Icon(
                          Icons.attach_file,
                          color: Get.theme.colorScheme.onSurface,
                          size: 15,
                          // bold
                          // fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                    if (comunication!.prioridadComunicacion !=
                        PrioridadComunicacion.normal)
                      // const SizedBox(width: 5),
                      Icon(
                        comunication!.prioridadComunicacion ==
                                PrioridadComunicacion.urgente
                            ? Icons.error
                            : Icons.warning,
                        color: comunication!.prioridadComunicacion ==
                                PrioridadComunicacion.urgente
                            ? Get.theme.colorScheme.onError
                            : ColorsApp.warning,
                        size: 15,
                      )
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  "${mapDays[date.weekday]}, ${date.day} de ${mapMonths[date.month]} del ${date.year}, "
                  // format 24 hours
                  "${DateFormat('HH:mm').format(date)}",
                  style: TextStyle(
                    fontSize: Get.height < 750 ? 8 : 10,
                    fontWeight: FontWeight.w500,
                    color: Get.theme.colorScheme.onSecondary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                )
              ],
            ),
    );
  }

  Column skeleton() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Container(
          width: double.infinity,
          height: Get.height < 700
              ? 8
              : Get.height < 750
                  ? 10
                  : 15,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(borderRadius)),
            color: Get.theme.colorScheme.inverseSurface,
          ),
        ),
        SizedBox(
            height: Get.height < 700
                ? 4
                : Get.height < 750
                    ? 7
                    : 10),
        Container(
          width: double.infinity,
          height: Get.height < 700
              ? 8
              : Get.height < 750
                  ? 10
                  : 15,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(borderRadius)),
            color: Get.theme.colorScheme.inverseSurface,
          ),
        ),
        SizedBox(
            height: Get.height < 700
                ? 4
                : Get.height < 750
                    ? 7
                    : 10),
        Container(
          width: double.infinity,
          height: Get.height < 700
              ? 8
              : Get.height < 750
                  ? 10
                  : 15,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(borderRadius)),
            color: Get.theme.colorScheme.inverseSurface,
          ),
        ),
        SizedBox(
            height: Get.height < 700
                ? 4
                : Get.height < 750
                    ? 7
                    : 10),
        Container(
          width: double.infinity,
          height: Get.height < 700
              ? 8
              : Get.height < 750
                  ? 10
                  : 15,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(borderRadius)),
            color: Get.theme.colorScheme.inverseSurface,
          ),
        ),
      ],
    );
  }

  Widget titleActivitie() {
    return Text(
      comunication!.tipo!,
      style: TextStyle(
        fontSize: Get.height < 700
            ? 11
            : Get.height < 750
                ? 12
                : 14,
        fontWeight: FontWeight.w700,
        color: Get.theme.colorScheme.onPrimary,
      ),
      // textAlign: TextAlign.end,
      maxLines: 1,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
    );
  }
}
