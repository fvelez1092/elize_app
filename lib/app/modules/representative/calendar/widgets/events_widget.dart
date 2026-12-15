import 'package:elize/app/data/models/representative/calendar_model_response.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:flutter/material.dart';

import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';

class EventsWidget extends StatelessWidget {
  const EventsWidget(
      {super.key,
      // this.activities,
      required this.events,
      required this.isLoading});
  final bool isLoading;
  final List<Event> events;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return ContainerSectionWidget(
      children: [
        // const SizedBox(
        //   height: 10,
        // ),
        isLoading && (events.isEmpty)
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
                  items(),
                ],
              ),
      ],
    );
  }

  Column items() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (events.isNotEmpty) activitiesCount(events.length.toString()),
        if (events.isNotEmpty)
          const SizedBox(
            height: 10,
          ),

        if (events.isEmpty)
          Center(
            child: Text(
              "No hay eventos para hoy",
              style: TextStyle(
                fontSize: Get.height < 700
                    ? 10
                    : Get.height < 750
                        ? 12
                        : 14,
              ),
            ),
          ),

        ...listActivities(),
        // ...listActivities(activities != null, activities: activitisView),
        // if (activities != null && activities!.length > 5)
        // GestureDetector(
        //   onTap: () {
        //     Get.find<DashboardController>().selectedIndex.value = 1;
        //   },
        //   child: Container(
        //     width: double.infinity,
        //     alignment: Alignment.center,
        //     padding: const EdgeInsets.all(10),
        //     margin: const EdgeInsets.symmetric(horizontal: 20),
        //     decoration: BoxDecoration(
        //       color: Get.theme.colorScheme.primary,
        //       borderRadius: BorderRadius.circular(10),
        //     ),
        //     child: Text(
        //       "Ver todas las comunicaciones",
        //       style: TextStyle(
        //         color: Get.theme.colorScheme.onPrimary,
        //         fontSize: 14,
        //         fontWeight: FontWeight.w700,
        //       ),
        //     ),
        //   ),
        // )
      ],
    );
  }

  List<Widget> listActivities() => events
      .map(
        (event) => GestureDetector(
          onTap: () {
            showModalEvent(event);
          },
          child: Container(
            color: Colors.transparent,
            margin: const EdgeInsets.only(bottom: 10),
            child: Column(
              children: [
                Container(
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
                                  fontSize: Get.height < 700
                                      ? 10
                                      : Get.height < 750
                                          ? 12
                                          : 14,
                                  fontWeight: FontWeight.w400,
                                  color: Get.theme.colorScheme.onPrimary),
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            HtmlWidget(event.descripcion,
                                textStyle: TextStyle(
                                    fontSize: Get.height < 700
                                        ? 10
                                        : Get.height < 750
                                            ? 12
                                            : 14,
                                    fontWeight: FontWeight.w700,
                                    color: Get.theme.colorScheme.onPrimary)),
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
        ),
      )
      .toList();

  Stack activitiesCount(String count) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Get.theme.colorScheme.inverseSurface,
            borderRadius: BorderRadius.circular(500),
          ),
          // padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
          padding: const EdgeInsets.only(left: 25),
          height: 40,
          width: 150,
          alignment: Alignment.center,
          child: Text(
            events.length == 1 ? "Evento" : "Eventos",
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
