import 'package:elize/app/data/models/comunication_response_model.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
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
    return Container(
      padding: const EdgeInsets.only(
        top: 12,
        bottom: 12,
        right: 12,
      ),
      // height: 100,
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Get.theme.colorScheme.onBackground,
        // color: Get.theme.colorScheme.onBackground,
        // border onley left
      ),
      child: Container(
        padding: const EdgeInsets.only(
          left: 7,
        ),
        decoration: BoxDecoration(
          // borderRadius: BorderRadius.circular(15),
          // color: Get.theme.colorScheme.background,
          border: Border(
            left: BorderSide(
              color: comunication.visto
                  ? Get.theme.colorScheme.onBackground
                  : Get.theme.colorScheme.primary,
              width: 5,
            ),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              comunication.tipoComunicacion,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Get.theme.colorScheme.onPrimary,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
              // textAlign: TextAlign.start,
            ),
            const SizedBox(height: 5),
            _buildDate(),
            const SizedBox(height: 5),
            Row(
              children: [
                Expanded(
                  child: Text(
                    comunication.asunto,
                    style: const TextStyle(
                        color: Color(0xff9C9898),
                        fontSize: 12,
                        fontWeight: FontWeight.w400),
                  ),
                ),
                Row(
                  children: [
                    if (comunication.archivos!)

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
                    if (comunication.prioridadComunicacion !=
                        PrioridadComunicacion.normal)
                      const SizedBox(width: 5),
                    // const SizedBox(width: 5),
                    comunication.prioridadComunicacion !=
                            PrioridadComunicacion.normal
                        ? Icon(
                            comunication.prioridadComunicacion ==
                                    PrioridadComunicacion.urgente
                                ? Icons.error
                                : Icons.warning,
                            color: comunication.prioridadComunicacion ==
                                    PrioridadComunicacion.urgente
                                ? ColorsApp.red
                                : const Color(0xffF3C00A),
                            size: 15,
                          )
                        : const SizedBox.shrink(),
                  ],
                )
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDate() {
    DateTime date = comunication.fechaComunicacion ?? comunication.comunicado2!;
    return Text(
      // month to string
      // "${mapMonths[date.month]!.toUpperCase()} ${date.year}",
      "${mapDays[date.weekday]}, ${date.day} de ${mapMonths[date.month]} del ${date.year}, ${DateFormat('hh:mm').format(date)}",
      style: const TextStyle(
        color: Color(0xff4A4A4A),
        fontSize: 11,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}
