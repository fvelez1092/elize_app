import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/activitie_response_model.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/tikect_rounded_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class ActivitiePendingWidget extends StatelessWidget {
  const ActivitiePendingWidget({super.key, required this.activity});
  final Activitie activity;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        titleActivitie(),
        SizedBox(
          height: GlobalMemory.to.height < 750 ? 7 : 10,
        ),
        Text(
          activity.detalleActividad.clase,
          // "esta es una catividad grande y larga para ver como se comporta el texto en el widget",
          style: TextStyle(
              fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
              fontWeight: FontWeight.w700,
              color: Get.theme.colorScheme.onPrimary),
        ),
        SizedBox(
          height: GlobalMemory.to.height < 750 ? 7 : 10,
        ),
        if (activity.detalleEntrega.habilitarPlazoExtendido)
        TicketRoundedWidget(
          backgroundColor: Get.theme.colorScheme.background,
          text: "Con correccion",
          style: TextStyle(
            color: Get.theme.colorScheme.primary,
            fontWeight: FontWeight.w700,
            fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
          ),
        ),
        SizedBox(
          height: GlobalMemory.to.height < 750 ? 7 : 10,
        ),
        Text(
          'finaliza el ${activity.detalleEntrega.fechaEntrega.day} de ${mapMonths[activity.detalleEntrega.fechaEntrega.month]} a las ${DateFormat("hh:ss").format(activity.detalleEntrega.fechaEntrega)} ',
          style: TextStyle(
            fontSize: GlobalMemory.to.height < 750 ? 8 : 10,
            fontWeight: FontWeight.w500,
            color: Get.theme.colorScheme.onSecondary,
          ),
        )
      ],
    );
  }

  Row titleActivitie() {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          // color: Colors.red,
          decoration: BoxDecoration(
            color:
                // color form string #4576a1,
                Color(int.parse(
                      activity.detalleActividad.color.substring(
                        1,
                        7,
                      ),
                      radix: 16,
                    ) +
                    0xFF000000),
            borderRadius: BorderRadius.circular(500),
          ),
        ),
        const SizedBox(
          width: 10,
        ),
        Expanded(
          child: Text(
            activity.detalleActividad.parametroCalificacion,
            style: TextStyle(
              fontSize: GlobalMemory.to.height < 750 ? 12 : 14,
              fontWeight: FontWeight.w700,
              color: Get.theme.colorScheme.onPrimary,
            ),
            // textAlign: TextAlign.end,
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.clip,
          ),
        ),
      ],
    );
  }
}
