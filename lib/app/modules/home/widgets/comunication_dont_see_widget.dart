import 'package:elize_app/app/data/models/comunication_dont_read_response_model.dart';
import 'package:elize_app/app/modules/utils/my_const.dart';
import 'package:elize_app/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ComunicationDontSeeWidget extends StatelessWidget {
  const ComunicationDontSeeWidget({
    super.key,
    required this.comunication,
  });

  final Comunication comunication;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(
        top: 10,
        bottom: 10,
        right: 10,
      ),
      // height: 100,
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: comunication.visto
            ? Get.theme.colorScheme.surface
            : Get.theme.colorScheme.onBackground,
        // color: Get.theme.colorScheme.onBackground,
        // border onley left
      ),
      child: Container(
        padding: const EdgeInsets.only(
          left: 5,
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
            _buildDate(),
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
            Row(
              children: [
                Expanded(
                  child: Text(
                    comunication.asunto,
                    style: TextStyle(
                        color: Get.theme.colorScheme.primary,
                        fontSize: 12,
                        fontWeight: FontWeight.w600),
                  ),
                ),
                Row(
                  children: [
                    comunication.prioridadComunicacion ==
                            PrioridadComunicacion.urgente
                        ? const Icon(
                            Icons.warning_rounded,
                            color: ColorsApp.red,
                            size: 15,
                          )
                        : const SizedBox.shrink(),
                    if (comunication.archivos)
                      const Icon(
                        Icons.attach_file,
                        color: ColorsApp.black,
                        size: 15,
                      )
                  ],
                )
              ],
            ),
          ],
        ),
      ),
    );
  }

  Row _buildDate() {
    DateTime date = comunication.fechaComunicacion ?? comunication.comunicado2!;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          // datatime to string,
          "${mapDays[date.weekday]!.toUpperCase()} ${date.day}",
          style: const TextStyle(
            color: Color(0xff969696),
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          // month to string
          "${mapMonths[date.month]!.toUpperCase()} ${date.year}",
          style: const TextStyle(
            color: Color(0xff969696),
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
