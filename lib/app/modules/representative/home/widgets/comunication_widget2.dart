import 'package:elize/app/data/models/representative/comunication_response_model.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:skeletons/skeletons.dart';

class NewComunicationWidget extends StatelessWidget {
  const NewComunicationWidget(
      {super.key, required this.comunication, this.loafing = true});
  final Comunication? comunication;
  final bool loafing;

  @override
  Widget build(BuildContext context) {
    DateTime date = comunication?.fechaComunicacion! ?? DateTime.now();
    // ?? comunication.comunicado2!;
    return Skeleton(
      isLoading: loafing,
      skeleton: skeleton(),
      child: comunication == null
          ? const SizedBox.shrink()
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                titleActivitie(),
                SizedBox(
                    height: Get.height < 700
                        ? 4
                        : Get.height < 750
                            ? 7
                            : 10),
                Text(
                  comunication!.asunto,
                  // "esta es una catividad grande y larga para ver como se comporta el texto en el widget",
                  style: TextStyle(
                      fontSize: Get.height < 700
                          ? 8
                          : Get.height < 750
                              ? 10
                              : 12,
                      fontWeight: FontWeight.w400,
                      color: Get.theme.colorScheme.primaryContainer),
                ),
                SizedBox(
                    height: Get.height < 700
                        ? 4
                        : Get.height < 750
                            ? 7
                            : 10),
                // if (comunication!.aulaVirtual.habilitarPlazoExtendido)

                Row(
                  children: [
                    if (comunication!.archivos.isNotEmpty)

                      // rotate 90 degree
                      Transform.rotate(
                        angle: 215 * 3.14 / 180,
                        child: const Icon(
                          Icons.attach_file,
                          color: ColorsApp.black,
                          size: 15,
                          // bold
                          // fontWeight: FontWeight.bold,
                        ),
                      ),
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
                SizedBox(
                    height: Get.height < 700
                        ? 4
                        : Get.height < 750
                            ? 7
                            : 10),
                Text(
                  "${mapDays[date.weekday]}, ${date.day} de ${mapMonths[date.month]} del ${date.year}, "
                  // format 24 hours
                  "${DateFormat('HH:mm').format(date)}",
                  style: TextStyle(
                    fontSize: Get.height < 750
                        ? 7
                        : Get.height < 750
                            ? 8
                            : 10,
                    fontWeight: FontWeight.w500,
                    color: Get.theme.colorScheme.onSecondary,
                  ),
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
            color: Get.theme.colorScheme.background,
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
            color: Get.theme.colorScheme.background,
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
            color: Get.theme.colorScheme.background,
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
            color: Get.theme.colorScheme.background,
          ),
        ),
      ],
    );
  }

  Widget titleActivitie() {
    return Text(
      comunication!.tipoComunicacion,
      style: TextStyle(
        fontSize: Get.height < 700
            ? 10
            : Get.height < 750
                ? 12
                : 14,
        fontWeight: FontWeight.w700,
        color: Get.theme.colorScheme.onPrimary,
      ),
      // textAlign: TextAlign.end,
      maxLines: 1,
      softWrap: false,
      overflow: TextOverflow.clip,
    );
  }
}
