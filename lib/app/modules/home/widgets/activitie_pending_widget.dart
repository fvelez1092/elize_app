import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/activitie_response_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ActivitiePendingWidget extends StatelessWidget {
  const ActivitiePendingWidget({super.key, required this.activity});
  final Activitie activity;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          Container(
            width: 10,
            height: 10,
            // color: Colors.red,
            decoration: BoxDecoration(
              color:
                  // color form string #4576a1,
                  Color(int.parse(
                        activity.detalle.color.substring(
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
              activity.detalle.parametroCalificacion,
              style: TextStyle(
                fontSize: GlobalMemory.to.height < 750 ? 12 : 14,
                fontWeight: FontWeight.w700,
                color: Get.theme.colorScheme.onPrimary,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ]),
        const SizedBox(
          height: 5,
        ),
        Text(
          activity.detalle.clase,
          // "esta es una catividad grande y larga para ver como se comporta el texto en el widget",
          style: TextStyle(
              fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
              fontWeight: FontWeight.w700,
              color: Get.theme.colorScheme.onPrimary),
        ),
        const SizedBox(
          height: 5,
        ),
        if (activity.aulaVirtual.habilitarPlazoExtendido)
            Text(
              "Plazo extendido",
              style: TextStyle(
                  fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
                  fontWeight: FontWeight.w700,
                  color: Get.theme.colorScheme.onPrimary),
            ),
      ],
    );
  }
}
