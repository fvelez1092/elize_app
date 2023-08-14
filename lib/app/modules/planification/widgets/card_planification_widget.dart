import 'package:elize/app/modules/class-activity-detail/widgets/shade_container_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/themes/dark_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class CardPlanificationWidget extends StatelessWidget {
  CardPlanificationWidget({
    super.key,
  });
  final date = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Get.theme.colorScheme.surface,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      width: Get.width,
      margin: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Justificacion médica",
            style: TextStyle(
                fontSize: Get.height < 750 ? 12 : 14,
                fontWeight: FontWeight.w600,
                color: Get.theme.colorScheme.primaryContainer),
          ),
          SizedBox(
            height: Get.height < 750 ? 7 : 10,
          ),
          Text(
            "Descripción de la justificación médica",
            style: TextStyle(
                fontSize: Get.height < 750 ? 11 : 12,
                fontWeight: FontWeight.w600,
                color: Get.theme.colorScheme.primaryContainer),
          ),
          SizedBox(
            height: Get.height < 750 ? 7 : 10,
          ),
          ShadeContainerWidget(
            text: "Aprobado",
            style:
                TextStyle(fontSize: Get.height < 750 ? 12 : 14, fontWeight: FontWeight.w600, color: ColorsApp.success),
          ),
          SizedBox(
            height: Get.height < 750 ? 7 : 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  // "$strTime ${timeActivitie}  $tipoTiempo",
                  "Enviada el ${mapDays[date.weekday]!.toLowerCase()} ${date.day} de ${mapMonths[date.month]} del ${date.year}, ${DateFormat("HH:mm ").format(date)} ",

                  style: TextStyle(
                      fontSize: Get.height < 750 ? 10 : 12,
                      fontWeight: FontWeight.normal,
                      // italics
                      fontStyle: FontStyle.normal,
                      color: Get.theme.colorScheme.onSecondary),
                  overflow: TextOverflow.fade,
                  softWrap: false,
                  maxLines: 1,
                ),
              ),
              const Icon(
                Icons.attach_file,
                color: ColorsApp.black,
                size: 14,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
