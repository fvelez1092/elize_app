import 'dart:math';

import 'package:elize/app/data/models/activitie_response_model.dart';
import 'package:elize/app/data/models/calendar_model_response.dart';
import 'package:elize/app/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/modules/widgets/my_title_bar_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';

import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';

class ActivitiesWidget extends StatelessWidget {
  ActivitiesWidget(
      {super.key,
      this.activities,
      this.events,
      this.more5Activities,
      required this.isLoading});
  final List<Activitie>? activities;
  final bool? more5Activities;
  final bool isLoading;
  final List<Event>? events;

  final Random random = Random();

  @override
  Widget build(BuildContext context) {
    List<Activitie>? activitisView = activities != null
        ? activities!.length > 5
            ? activities!.sublist(0, 5)
            : activities
        : null;
    return ContainerSectionWidget(
      children: [
        MyTitleBarWidget(
          title:
              activities != null ? "Actividades pendientes" : "Eventos del día",
          // height: 30,
        ),
        const SizedBox(
          height: 10,
        ),
        isLoading &&
                (activities != null && activities!.isEmpty ||
                    events != null && events!.isEmpty)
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
                  items(activitisView),
                ],
              ),
      ],
    );
  }

  Column items(List<Activitie>? activitisView) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (activities != null && activities!.isNotEmpty ||
            events != null && events!.isNotEmpty)
          activitiesCount(activities != null
              ? activities!.length.toString()
              : events!.length.toString()),
        const SizedBox(
          height: 10,
        ),
        if (activities != null && activities!.isEmpty)
          Center(
            child: Column(
              children: const [
                SizedBox(
                  height: 10,
                ),
                Text(
                  "Nada en actividades pendientes",
                  style: TextStyle(
                    fontSize: 15,
                    color: ColorsApp.titleDrawer,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  "Parece vacío por aquí",
                  style: TextStyle(
                    fontSize: 15,
                    color: ColorsApp.titleDrawer,
                    // fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
              ],
            ),
          ),
        if (events != null && events!.isEmpty)
          const Center(
            child: Text("No hay eventos para hoy"),
          ),

        ...listActivities(activities != null, activities: activitisView),
        // ...listActivities(activities != null, activities: activitisView),
        if (activities != null && activities!.length > 5)
          GestureDetector(
            onTap: () {
              Get.find<DashboardController>().selectedIndex.value = 1;
            },
            child: Container(
              width: double.infinity,
              alignment: Alignment.center,
              padding: const EdgeInsets.all(10),
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Get.theme.colorScheme.primary,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                "Ver todas las comunicaciones",
                style: TextStyle(
                  color: Get.theme.colorScheme.onPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          )
      ],
    );
  }

  List<Widget> listActivities(bool isActivities,
          {List<Activitie>? activities}) =>
      isActivities
          ? activities!
              .map(
                (activity) => Container(
                  // color: Colors.transparent,
                  margin: const EdgeInsets.only(bottom: 10),
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          // print("Actividad");
                          if (isLoading) return;
                          Get.toNamed(Routes.classActivityDetail,
                              arguments: activity);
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
                                    activity.detalle.parametroCalificacion,
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                        color: Get.theme.colorScheme.onPrimary),
                                  ),
                                  const SizedBox(
                                    height: 5,
                                  ),
                                  Text(
                                    activity.detalle.nombre,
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
              .toList()
          : events!
              .map(
                (event) => Container(
                  // color: Colors.transparent,
                  margin: const EdgeInsets.only(bottom: 10),
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          showModalEvent(event);
                        },
                        child: Container(
                          color: Colors.transparent,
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
                                      color: Color(
                                        int.parse(
                                              event.color.substring(
                                                1,
                                                7,
                                              ),
                                              radix: 16,
                                            ) +
                                            0xFF000000,
                                      ),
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
                                      event.nombre,
                                      style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                          color:
                                              Get.theme.colorScheme.onPrimary),
                                    ),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    HtmlWidget(event.descripcion,
                                        textStyle: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w700,
                                            color: Get
                                                .theme.colorScheme.onPrimary)),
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
          child: Text(
            activities != null
                ? activities!.length == 1
                    ? "Actividad"
                    : "Actividades"
                : events!.length == 1
                    ? "Evento"
                    : "Eventos",
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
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
