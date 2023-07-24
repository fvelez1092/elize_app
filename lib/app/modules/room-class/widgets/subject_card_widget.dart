import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/class-activity-detail/widgets/shade_container_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SubjectCardWidget extends StatelessWidget {
  const SubjectCardWidget(
      {super.key,
      required this.subject,
      required this.teacher,
      required this.description,
      required this.countActivities,
      required this.conutActivitiesActive,
      required this.countActivitiesPending});

  final String subject;
  final String teacher;
  final String? description;
  final String countActivities;
  final int conutActivitiesActive;
  final int countActivitiesPending;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(borderRadius),
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 15),
      // height: 100,
      decoration: BoxDecoration(
          color: Get.theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(subject,
              style: TextStyle(
                  fontSize: GlobalMemory.to.height < 750 ? 15 : 17,
                  fontWeight: FontWeight.w800,
                  color: Get.theme.colorScheme.primaryContainer)),
          SizedBox(
            height: GlobalMemory.to.height < 750 ? 5 : 7,
          ),
          Text(teacher,
              style: TextStyle(
                  fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
                  fontWeight: FontWeight.w500,
                  color: Get.theme.colorScheme.onPrimary)),
          if (description != null && description!.isNotEmpty)
            SizedBox(
              height: GlobalMemory.to.height < 750 ? 5 : 7,
            ),
          if (description != null && description!.isNotEmpty)
            Text(description!,
                style: TextStyle(
                    fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
                    fontWeight: FontWeight.normal,
                    color: Get.theme.colorScheme.onSecondary)),
          SizedBox(
            height: GlobalMemory.to.height < 750 ? 5 : 7,
          ),
          // if (int.parse(countActivities)>0 )
          rowActivities(),
        ],
      ),
    );
  }

  Widget rowActivities() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          countActivities +
              (int.parse(countActivities) == 1 ? " actividad" : " actividades"),
          style: TextStyle(
              fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
              fontWeight: FontWeight.normal,
              color: Get.theme.colorScheme.onSecondary),
        ),
        const SizedBox(
          width: 7,
        ),
        Expanded(
          child: Wrap(
            spacing: 7,
            // spacing en vertical
            runSpacing: 7,
            crossAxisAlignment: WrapCrossAlignment.center,
            alignment: WrapAlignment.end,

            children: [
              if (conutActivitiesActive != 0)
                ShadeContainerWidget(
                    text:
                        "$conutActivitiesActive ${conutActivitiesActive == 1 ? "activa" : "activas"}",
                    style: TextStyle(
                        fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
                        fontWeight: FontWeight.w700,
                        color: ColorsApp.success),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5)),

              // ),
              if (countActivitiesPending != 0)
                ShadeContainerWidget(
                    text:
                        "$countActivitiesPending ${countActivitiesPending == 1 ? "corrección" : "correcciones"}",
                    style: TextStyle(
                        fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
                        fontWeight: FontWeight.w700,
                        color: Get.theme.colorScheme.primary.withOpacity(0.8)),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5)),
            ],
          ),
        )
      ],
    );
  }
}
