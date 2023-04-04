import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:table_calendar/table_calendar.dart';

import '../controllers/calendar_controller.dart';

class CalendarView extends GetView<CalendarController> {
  CalendarView({super.key});
  final _selectedDay = DateTime.now().obs;
  var _focusedDay = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Obx(
        () => TableCalendar(
          firstDay: DateTime.utc(2010, 10, 16),
          lastDay: DateTime.utc(2030, 3, 14),
          focusedDay: DateTime.now(),
          selectedDayPredicate: (day) {
            return isSameDay(_selectedDay.value, day);
          },
          onDaySelected: (selectedDay, focusedDay) {
            _selectedDay.value = selectedDay;
            _focusedDay = focusedDay; // update `_focusedDay` here as well
          },
          currentDay: _selectedDay.value,
        ),
        
      ),
    );
  }
}
