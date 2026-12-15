import 'package:elize/app/data/models/personal/activity_response_model.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/container_tag_widget.dart';
// import 'package:elize/app/modules/widgets/tikect_rounded_widget.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';
// import 'package:skeletons/skeletons.dart';

class ActivityPendingWidget extends StatelessWidget {
  const ActivityPendingWidget({super.key, required this.activity, this.loading = true});
  final Activity? activity;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Skeletonizer(
      enabled: loading,
      // skeleton: skeleton(),
      child: activity == null
          ? const SizedBox.shrink()
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                titleactivity(),
                SizedBox(
                  height: Get.height < 750 ? 3 : 5,
                ),
                Text(
                  activity!.clase ?? '',
                  overflow: TextOverflow.fade,
                  softWrap: false,
                  // "esta es una catividad grande y larga para ver como se comporta el texto en el widget",
                  maxLines: 1,
                  style: TextStyle(
                      fontSize: Get.height < 700
                          ? 11
                          : Get.height < 750
                              ? 12
                              : 14,
                      fontWeight: FontWeight.w700,
                      color: Get.theme.colorScheme.onPrimary),
                ),
                Text(
                  activity!.cursoParalelo ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  // "esta es una catividad grande y larga para ver como se comporta el texto en el widget",
                  style: TextStyle(
                      fontSize: Get.height < 700
                          ? 10
                          : Get.height < 750
                              ? 11
                              : 12,
                      fontWeight: FontWeight.w400,
                      color: Get.theme.colorScheme.onPrimary),
                ),
                SizedBox(
                  height: Get.height < 750 ? 2 : 4,
                ),
                Text(
                  activity!.nombre ?? '',
                  // "esta es una catividad grande y larga para ver como se comporta el texto en el widget",
                  style: TextStyle(
                      overflow: TextOverflow.ellipsis,
                      fontSize: Get.height < 700
                          ? 11
                          : Get.height < 750
                              ? 12
                              : 14,
                      fontWeight: FontWeight.normal,
                      color: Get.theme.colorScheme.onSecondary),
                ),
                SizedBox(
                  height: Get.height < 750 ? 2 : 4,
                ),
                if (activity?.totalCorrecciones != null && int.parse(activity!.totalCorrecciones!) > 0) ...[
                  ContainerTag(
                    color: Get.theme.colorScheme.inverseSurface,
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                    child: Text(
                      "${activity?.totalCorrecciones ?? 0} correccion",
                      style: TextStyle(color: ColorsApp.warning, fontSize: Get.height < 750 ? 10 : 12),
                    ),
                  ),
                  SizedBox(
                    height: Get.height < 750 ? 2 : 4,
                  ),
                ],
                if (activity?.fechaEntrega != null)
                  Text(
                    activity!.entregar
                        ? "${activity!.isActive ? "Finaliza el" : "Finalizó el"} ${mapDays[activity?.fechaEntrega!.weekday]!.toLowerCase()} ${activity?.fechaEntrega!.day} de ${mapMonths[activity?.fechaEntrega!.month]} del ${activity?.fechaEntrega!.year}, ${activity != null ? DateFormat("HH:mm ").format(activity!.fechaEntrega!) : ""}"
                        : "Sin fecha de entrega",
                    style: TextStyle(
                        fontSize: Get.height < 750 ? 10 : 12,
                        fontWeight: FontWeight.normal,
                        // italics
                        fontStyle: FontStyle.normal,
                        height: 1.5,
                        color: Get.theme.colorScheme.onSecondary),
                  ),
              ],
            ),
    );
  }

  Column skeleton() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Row(
          children: [
            Container(
              width: 15,
              height: 15,
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(500),
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                height: 15,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(500),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 5,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              // width: la mitad
              width: Get.height < 750 ? 160 / 2 : 210 / 2,
              height: 12,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(500),
              ),
            ),
            const SizedBox(
              height: 5,
            ),
            Container(
              width: double.infinity,
              height: 10,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(500),
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        Container(
          width: double.infinity,
          height: 10,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(500),
          ),
        ),
      ],
    );
  }

  Row titleactivity() {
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
                      activity!.color?.substring(
                            1,
                            7,
                          ) ??
                          "4576a1",
                      radix: 16,
                    ) +
                    0xFF000000),
            borderRadius: BorderRadius.circular(500),
          ),
        ),
        SizedBox(
          width: Get.height < 750 ? 7 : 9,
        ),
        Expanded(
          child: Text(
            activity!.parametroCalificacion ?? '',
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
            overflow: TextOverflow.clip,
          ),
        ),
      ],
    );
  }
}
