import 'package:elize/app/themes/dark_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletons/skeletons.dart';

class SendActivitiesWidget extends StatelessWidget {
  const SendActivitiesWidget(
      {super.key,
      required this.activeActivities,
      required this.withoutQualification,
      required this.correctedActivities,
      required this.dontSendActivities,
      required this.loading});

  final int activeActivities;
  final int withoutQualification;
  final int correctedActivities;
  final int dontSendActivities;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text("Actividades activas",
                style: TextStyle(
                  fontSize: Get.height < 750 ? 10 : 12,
                  color: Get.theme.colorScheme.onPrimary,
                )),
            const Spacer(),
            loading
                ? SkeletonLine(
                    style: SkeletonLineStyle(
                      width: 40,
                      height: Get.height < 750 ? 14 : 16,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  )
                : Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(
                      color: ColorsApp.green,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text("$activeActivities",
                        style: TextStyle(
                          fontSize: Get.height < 750 ? 10 : 12,
                          fontWeight: FontWeight.bold,
                          height: 1,
                          color: Get.theme.colorScheme.surface,
                        )),
                  ),
          ],
        ),
        SizedBox(
          height: Get.height < 750 ? 6 : 8,
        ),
        Divider(
          height: Get.height < 750 ? 6 : 8,
          thickness: 1,
          color: Colors.grey[300],
        ),
        SizedBox(
          height: Get.height < 750 ? 6 : 8,
        ),
        Row(
          children: [
            Text("Actividades y estudiantes sin calificar",
                style: TextStyle(
                  fontSize: Get.height < 750 ? 10 : 12,
                  color: Get.theme.colorScheme.primaryContainer,
                )),
            const Spacer(),
            loading
                ? SkeletonLine(
                    style: SkeletonLineStyle(
                      width: 30,
                      height: Get.height < 750 ? 14 : 16,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  )
                : Text("$withoutQualification",
                    style: TextStyle(
                      fontSize: Get.height < 750 ? 10 : 12,
                      fontWeight: FontWeight.bold,
                      color: Get.theme.colorScheme.primaryContainer,
                    )),
          ],
        ),
        SizedBox(
          height: Get.height < 750 ? 6 : 8,
        ),
        Row(
          children: [
            Text("Estudiantes con correcciones pendientes",
                style: TextStyle(
                  fontSize: Get.height < 750 ? 10 : 12,
                  color: Get.theme.colorScheme.primaryContainer,
                )),
            const Spacer(),
            loading
                ? SkeletonLine(
                    style: SkeletonLineStyle(
                      width: 30,
                      height: Get.height < 750 ? 14 : 16,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  )
                : Text("$correctedActivities",
                    style: TextStyle(
                      fontSize: Get.height < 750 ? 10 : 12,
                      fontWeight: FontWeight.bold,
                      color: Get.theme.colorScheme.primaryContainer,
                    )),
          ],
        ),
        SizedBox(
          height: Get.height < 750 ? 6 : 8,
        ),
        Row(
          children: [
            Text("Estuduantes que no han entregado",
                style: TextStyle(
                  fontSize: Get.height < 750 ? 10 : 12,
                  color: Get.theme.colorScheme.primaryContainer,
                )),
            const Spacer(),
            loading
                ? SkeletonLine(
                    style: SkeletonLineStyle(
                      width: 30,
                      height: Get.height < 750 ? 14 : 16,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  )
                : Text("$dontSendActivities",
                    style: TextStyle(
                      fontSize: Get.height < 750 ? 10 : 12,
                      fontWeight: FontWeight.bold,
                      color: Get.theme.colorScheme.primaryContainer,
                    )),
          ],
        ),
      ],
    );
  }
}
