import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/home/widgets/activities_widget.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/my_title_bar_widget.dart';
import 'package:elize/app/modules/widgets/refresh_widget.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:table_calendar/table_calendar.dart';

import '../controllers/calendar_controller.dart';

class CalendarView extends GetView<CalendarController> {
  CalendarView({super.key});
  final _selectedDay = DateTime.now().obs;

  @override
  Widget build(BuildContext context) {
   DateTime mfocusedDay = DateTime.now();
    return RefreshWidget(
      controller: controller.refreshController,
      onRefresh: controller.fetchEvents,
      child: BodyWidget(children: [
        const SizedBox(
          height: 10,
        ),
        Text(GlobalMemory.to.institution.institucion,
            style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: Get.theme.colorScheme.onPrimary),
            textAlign: TextAlign.end),
        const SizedBox(
          height: 10,
        ),
        Obx(
          () => controller.isLoading.value && controller.events.isEmpty
              ? const Center(
                  child: Text("Cargando..."),
                )
              : ContainerSectionWidget(children: [
                  const MyTitleBarWidget(
                    title: "Calendario",
                    // height: 30,
                  ),
                  TableCalendar(
                    // cancelar scroll vertical
                    availableGestures: AvailableGestures.horizontalSwipe,
                    firstDay: DateTime.utc(2010, 10, 16),
                    lastDay: DateTime.utc(2030, 3, 14),
                    focusedDay: mfocusedDay,
                    selectedDayPredicate: (day) {
                      return isSameDay(_selectedDay.value, day);
                    },
                    onDaySelected: (selectedDay, focusedDay) {
                      _selectedDay.value = selectedDay;
                      mfocusedDay =
                          focusedDay; // update `_focusedDay` here as well
                    },
                    currentDay: _selectedDay.value,
                    headerStyle: HeaderStyle(
                      formatButtonVisible: false,
                      titleCentered: true,
                      titleTextStyle: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Get.theme.colorScheme.onSurface,
                      ),
                      leftChevronIcon: Icon(
                        Icons.chevron_left,
                        color: Get.theme.colorScheme.onSurface,
                      ),
                      rightChevronIcon: Icon(
                        Icons.chevron_right,
                        color: Get.theme.colorScheme.onSurface,
                      ),
                    ),

                    eventLoader: (day) {
                      return controller.events
                          .where((e) =>
                              isSameDay(e.fechaInicio, day) ||
                              isSameDay(e.fechaFin, day))
                          .toList();
                    },
                    // decorate days of the week
                    calendarStyle: const CalendarStyle(
                      outsideDaysVisible: true,
                    ),
                    daysOfWeekStyle: DaysOfWeekStyle(
                      weekdayStyle: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                        color: Get.theme.colorScheme.onSurface,
                      ),
                      weekendStyle: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                        color: Get.theme.colorScheme.onSurface,
                      ),
                    ),
                    startingDayOfWeek: StartingDayOfWeek.monday,
                    // decorate the calendar points with a dot events
                    calendarBuilders: CalendarBuilders(
                      singleMarkerBuilder: (context, date, event) {
                        return Container(
                          // margin: const EdgeInsets.all(4.0),
                          // margin: const EdgeInsets.only(top: 10.0),
                          width: 8.0,
                          height: 10.0,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.blue,
                          ),
                        );
                      },
                      selectedBuilder: (context, date, _) {
                        return Container(
                          // margin: const EdgeInsets.all(4.0),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Get.theme.colorScheme.primary,
                          ),
                          // width: 90,
                          // height: 90,
                          child: Center(
                            child: Text(
                              date.day.toString(),
                              style: TextStyle(
                                color: Get.theme.colorScheme.surface,
                                fontWeight: FontWeight.w900,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    // on tap event
                  ),
                ]),
        ),
        const SizedBox(height: 10),
        Obx(() =>
                // !controller.isLoading.value && controller.events.isNotEmpty
                // ?
                ActivitiesWidget(
                    loading: controller.isLoading.value,
                    events: controller.events
                        .where((e) =>
                            isSameDay(e.fechaInicio, _selectedDay.value) ||
                            isSameDay(e.fechaFin, _selectedDay.value))
                        .toList())
            // : Container()
            ),
        const SizedBox(height: 10),
      ]),
    );
  }
}
