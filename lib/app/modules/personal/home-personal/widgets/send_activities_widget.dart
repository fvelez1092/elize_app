import 'package:elize/app/themes/dark_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
// import 'package:skeletons/skeletons.dart';

class SendActivitiesWidget extends StatelessWidget {
  const SendActivitiesWidget(
      {super.key,
      required this.activeActivities,
      // required this.withoutQualification,
      // required this.correctedActivities,
      // required this.dontSendActivities,
      required this.allActivities,
      required this.resources,
      required this.incidents,
      required this.justifications,
      required this.loading});

  final int activeActivities;
  // final int withoutQualification;
  // final int correctedActivities;
  // final int dontSendActivities;

  final int allActivities;
  final int resources;
  // indicencias
  final int incidents;
  final int justifications;

  final bool loading;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    var textoStyle = TextStyle(
      fontSize: Get.height < 750 ? 12 : 14,
      color: Get.theme.colorScheme.onPrimary,
    );
    var styleNumber = TextStyle(
      fontSize: Get.height < 750 ? 14 : 16,
      fontWeight: FontWeight.bold,
      color: Get.theme.colorScheme.primaryContainer,
    );
    return Column(
      children: [
        Row(
          children: [
            Text("Actividades activas", style: textoStyle),
            const Spacer(),
            // loading
            //     ? SkeletonLine(
            //         style: SkeletonLineStyle(
            //           width: 40,
            //           height: Get.height < 750 ? 14 : 16,
            //           borderRadius: BorderRadius.circular(10),
            //         ),
            //       )
            //     :

            Skeletonizer(
              enabled: loading,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: ColorsApp.green,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text("$activeActivities",
                    style: TextStyle(
                      fontSize: Get.height < 750 ? 14 : 16,
                      fontWeight: FontWeight.bold,
                      height: 1,
                      color: Get.theme.colorScheme.surface,
                    )),
              ),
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
            // Text("Actividades y estudiantes sin calificar", style: textoStyle),
            Text("Tareas", style: textoStyle),
            const Spacer(),
            // loading
            //     ? SkeletonLine(
            //         style: SkeletonLineStyle(
            //           width: 30,
            //           height: Get.height < 750 ? 14 : 16,
            //           borderRadius: BorderRadius.circular(10),
            //         ),
            //       )
            // : Text("$withoutQualification", style: styleNumber),
            // :
            Skeletonizer(enabled: loading, child: Text("$allActivities", style: styleNumber)),
          ],
        ),
        SizedBox(
          height: Get.height < 750 ? 6 : 8,
        ),
        Row(
          children: [
            // Text("Estudiantes con correcciones pendientes", style: textoStyle),
            Text("Recursos", style: textoStyle),
            const Spacer(),
            // loading
            //     ? SkeletonLine(
            //         style: SkeletonLineStyle(
            //           width: 30,
            //           height: Get.height < 750 ? 14 : 16,
            //           borderRadius: BorderRadius.circular(10),
            //         ),
            //       )
            //     // : Text("$correctedActivities", style: styleNumber),
            //     :

            Skeletonizer(
              enabled: loading,
              child: Text("$resources", style: styleNumber),
            )
          ],
        ),
        SizedBox(
          height: Get.height < 750 ? 6 : 8,
        ),
        Row(
          children: [
            // Text("Estuduantes que no han entregado", style: textoStyle),
            Text("Incidencias", style: textoStyle),
            const Spacer(),
            // loading
            //     ? SkeletonLine(
            //         style: SkeletonLineStyle(
            //           width: 30,
            //           height: Get.height < 750 ? 14 : 16,
            //           borderRadius: BorderRadius.circular(10),
            //         ),
            //       )
            //     // : Text("$dontSendActivities", style: styleNumber),
            //     :
            Skeletonizer(
              enabled: loading,
              child: Text("$incidents", style: styleNumber),
            )
          ],
        ),
        SizedBox(
          height: Get.height < 750 ? 6 : 8,
        ),
        Row(
          children: [
            // Text("Estuduantes que no han entregado", style: textoStyle),
            Text("Justificaciones", style: textoStyle),
            const Spacer(),
            // loading
            //     ? SkeletonLine(
            //         style: SkeletonLineStyle(
            //           width: 30,
            //           height: Get.height < 750 ? 14 : 16,
            //           borderRadius: BorderRadius.circular(10),
            //         ),
            //       )
            //     // : Text("$dontSendActivities", style: styleNumber),
            //     : 
                Skeletonizer(
                  enabled: loading,
                  child:Text("$justifications", style: styleNumber),)
          ],
        ),
      ],
    );
  }
}
