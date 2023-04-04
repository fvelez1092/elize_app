import 'package:elize/app/data/models/activitie_pending_response_model.dart';
import 'package:elize/app/modules/widgets/my_title_bar_widget.dart';
import 'package:flutter/material.dart';

import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:get/get.dart';

class ActivitiesWidget extends StatelessWidget {
  const ActivitiesWidget(
      {super.key, required this.datos, required this.loading});
  final List<ActivitiesPending> datos;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return ContainerSectionWidget(
      children: [
        const MyTitleBarWidget(
          title: "Actividades pendientes",
          // height: 30,
        ),
        const SizedBox(
          height: 10,
        ),
        // Text(
        //   "Actividades pendientes para el día de hoy",
        //   style: TextStyle(
        //       fontSize: 14,
        //       fontWeight: FontWeight.w700,
        //       color: Get.theme.colorScheme.onPrimary),
        // ),
        // const SizedBox(
        //   height: 10,
        // ),
        loading
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : Stack(
                children: [
                  Positioned(
                    top: 0,
                    // bottom depending on the height of the container
                    bottom: 20,
                    left: 20,
                    // right: 0,
                    child: VerticalDivider(
                      color: Get.theme.colorScheme.onSurface,
                      width: 1,
                      // thickness: 10,
                      endIndent: 25,
                      indent: 25,
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      activitiesCount(datos.length.toString()),
                      const SizedBox(
                        height: 10,
                      ),
                      ...listActivities()
                    ],
                  ),
                ],
              ),
      ],
    );
  }

  List<Widget> listActivities() => datos
      .map(
        (activity) => Container(
          // color: Colors.transparent,
          margin: const EdgeInsets.only(bottom: 10),
          child: Column(
            children: [
              GestureDetector(
                onTap: () {
                  // print("Actividad");
                },
                child: Row(
                  children: [
                    SizedBox(
                      width: 40,
                      height: 40,
                      // color: Colors.black,
                      child: Center(
                        child: Container(
                          width: 16,
                          height: 16,
                          // color: Colors.red,
                          decoration: BoxDecoration(
                            color: Get.theme.colorScheme.primary,
                            borderRadius: BorderRadius.circular(500),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            activity.parametroCalificacion,
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                color: Get.theme.colorScheme.onPrimary),
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          Text(
                            activity.nombre,
                            // "esta es una catividad grande y larga para ver como se comporta el texto en el widget",
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: Get.theme.colorScheme.onPrimary),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 15,
                      color: Get.theme.colorScheme.onPrimary,
                    )
                  ],
                ),
              ),
              const SizedBox(
                height: 10,
              ),
            ],
          ),
        ),
      )
      .toList();

  Stack activitiesCount(String count) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Get.theme.colorScheme.background,
            borderRadius: BorderRadius.circular(500),
          ),
          // padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
          padding: const EdgeInsets.only(left: 25),
          height: 40,
          width: 150,
          alignment: Alignment.center,
          child: const Text(
            "Actividades",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
          ),
        ),
        Positioned(
          left: 0,
          // right: 0,
          top: 0,
          bottom: 0,
          child: Container(
            decoration: BoxDecoration(
              color: Get.theme.colorScheme.primary,
              borderRadius: BorderRadius.circular(500),
            ),
            // padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
            height: 40,
            width: 40,
            alignment: Alignment.center,
            child: Text(
              count,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ],
    );
  }
}
