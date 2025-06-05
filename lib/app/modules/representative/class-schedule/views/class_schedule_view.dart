import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/representative/class-schedule/widgets/table_shedule_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/class_schedule_controller.dart';

class ClassScheduleView extends GetView<ClassScheduleController> {
  const ClassScheduleView({super.key});

  // List<CalendarEventData> calendarEvent(List<Horario> horarios) {
  //   List<CalendarEventData> events = [];
  //   for (var horario in horarios) {
  //     for (var hora in horario.horas!) {
  //       var horaInicio = hora.horaInicio!.split(":");
  //       var horaFin = hora.horaFin!.split(":");
  //       var dayOfWeek = _getDayOfWeek(horario.dia!); // Obtener el día de la semana

  //       events.add(CalendarEventData(
  //         date: getDayFronString(dayOfWeek),
  //         // _now.add(Duration(days: (dayOfWeek - _now.weekday) % 7)), // Ajustar la fecha al día de la semana correcto
  //         title: hora.clase?.nombre ?? 'desconocido',
  //         startTime: DateTime(_now.year, _now.month, _now.day, int.parse(horaInicio[0]), int.parse(horaInicio[1])),
  //         endTime: DateTime(_now.year, _now.month, _now.day, int.parse(horaFin[0]), int.parse(horaFin[1])),
  //         titleStyle: const TextStyle(
  //           color: Colors.black,
  //           // fontSize: 12,
  //           fontWeight: FontWeight.bold,
  //         ),
  //         // color: Colors.green,
  //         description:
  //             '${horaFin[0]}:${horaFin[1]} - ${hora.clase?.alias ?? 'desconocido'} - ${hora.clase?.docentes?.map((e) => e.docente).join(', ')}',
  //       ));
  //     }
  //   }
  //   return events;
  // }

  // int _getDayOfWeek(String dia) {
  //   switch (dia.toLowerCase()) {
  //     case 'lunes':
  //       return DateTime.monday;
  //     case 'martes':
  //       return DateTime.tuesday;
  //     case 'miercoles':
  //       return DateTime.wednesday;
  //     case 'jueves':
  //       return DateTime.thursday;
  //     case 'viernes':
  //       return DateTime.friday;
  //     default:
  //       return DateTime.monday; // Valor predeterminado
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    // final List<CalendarEventData> events = ;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            if (!GlobalMemory.to.isStudent)
              MyAppBarWidget(
                text: 'Horario de clases',
                onPressedBack: () {
                  if (controller.isLoading.value) return;
                  Get.back();
                },
                showChangeRepresentative: false,
              ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: GlobalMemory.to.padding.left,
                ),
                child: Obx(
                  () =>
                      //  CalendarControllerProvider(
                      //   controller: EventController()..addAll(calendarEvent(controller.horarios)),
                      //   child: DayView(
                      //     eventTileBuilder: (date, events, boundary, startDuration, endDuration) => Container(
                      //       decoration: BoxDecoration(
                      //         // border: Border.all(color: Colors.black),
                      //         color: Get.theme.colorScheme.primary.withOpacity(0.99),
                      //         borderRadius: BorderRadius.circular(5),
                      //       ),
                      //       padding: const EdgeInsets.all(8),
                      //       margin: const EdgeInsets.all(4),
                      //       child: Column(
                      //         crossAxisAlignment: CrossAxisAlignment.center,
                      //         mainAxisAlignment: MainAxisAlignment.center,
                      //         children: [
                      //           Text(
                      //             ' ${events.first.title}',
                      //             style: const TextStyle(
                      //               fontWeight: FontWeight.bold,
                      //             ),
                      //             maxLines: 1,
                      //             overflow: TextOverflow.ellipsis,
                      //           ),
                      //           // Row(
                      //           //   mainAxisAlignment: MainAxisAlignment.center,
                      //           //   children: [
                      //           //     Text(
                      //           //       'Inicio: ${startDuration.hour}:${startDuration.minute.remainder(60)}',
                      //           //     ),
                      //           //     const SizedBox(width: 10),
                      //           //     Text(
                      //           //       'Fin: ${endDuration.hour}:${endDuration.minute.remainder(60)}',
                      //           //     ),
                      //           //   ],
                      //           // ),
                      //           // Text(
                      //           //   'Fin: ${endDuration.inHours}:${endDuration.inMinutes.remainder(60)}',
                      //           // ),
                      //           // Text(
                      //           //   'Docentes: ${events.first.description}',
                      //           // ),
                      //         ],
                      //       ),
                      //     ),
                      //     showHalfHours: true,
                      //     showQuarterHours: true,
                      //     hourIndicatorSettings: const HourIndicatorSettings(
                      //       // height: 20,
                      //       // width: 20,
                      //       color: Colors.black,
                      //       // textStyle: TextStyle(
                      //       //   fontSize: 12,
                      //       //   fontWeight: FontWeight.bold,
                      //       // ),
                      //     ),
                      //     halfHourIndicatorSettings: const HourIndicatorSettings(
                      //       // height: 20,
                      //       // width: 20,
                      //       color: Colors.black,
                      //       startHour: 7,
                      //       // textStyle: TextStyle(
                      //       //   fontSize: 12,
                      //       //   fontWeight: FontWeight.bold,
                      //       // ),
                      //     ),
                      //     // showVerticalLine: false,
                      //     maxDay: getViernesSiguiente(),
                      //     minDay: getLunesAnterior(),
                      //     startHour: 7,
                      //     endHour: 14,
                      //     heightPerMinute: 2.5,
                      //     // minuteSlotSize: MinuteSlotSize.minutes15,
                      //     // width: Get.width,
                      //     // emulateVerticalOffsetBy: 0,
                      //     onEventTap: (event, date) {
                      //       print('Evento: ${event.first.title} ');
                      //     },
                      //     // timeStringBuilder: (date, {secondaryDate}) => '${date.hour}:${date.minute.remainder(60)}',
                      //     // dayTitleBuilder: (date) =>
                      //     //     // mostrar lunes, martes, miercoles, jueves, viernes
                      //     //     Center(
                      //     //   child: Text(
                      //     //     date.weekday == 1
                      //     //         ? 'Lunes'
                      //     //         : date.weekday == 2
                      //     //             ? 'Martes'
                      //     //             : date.weekday == 3
                      //     //                 ? 'Miercoles'
                      //     //                 : date.weekday == 4
                      //     //                     ? 'Jueves'
                      //     //                     : 'Viernes',
                      //     //     style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                      //     //   ),
                      //     // ),
                      //   ),
                      // ),

                      controller.isLoading.value
                          ? const Center(child: CircularProgressIndicator())
                          : TableSheduleWidget(
                              dias: controller.dias,
                              horarios: controller.horarios,
                              horas: controller.horas),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: SizedBox(
        width: 51,
        height: 51,
        child: FloatingActionButton(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          backgroundColor: Get.theme.colorScheme.primary,
          foregroundColor: Get.theme.colorScheme.surface,
          onPressed: () {
            if (controller.horarios.isEmpty) return;
            controller.makePdf();
          },
          child: const Icon(Icons.picture_as_pdf_rounded),
        ),
      ),
    );
  }

  DateTime getDayFronString(int day) {
    var now = DateTime.now();
    var dayOfWeek = now.weekday;
    int daysToSubtract;
    if (dayOfWeek != day) {
      daysToSubtract = dayOfWeek - day;
      // print("dia de la semana: $day");
    } else {
      return now;
    }

    return now.subtract(Duration(days: daysToSubtract));
  }

  DateTime getLunesAnterior() {
    var now = DateTime.now();
    var dayOfWeek = now.weekday;
    var daysToSubtract = dayOfWeek != 1 ? dayOfWeek - 1 : 1;
    return now.subtract(Duration(days: daysToSubtract));
  }

  DateTime getViernesSiguiente() {
    var now = DateTime.now();
    var dayOfWeek = now.weekday;
    var daysToAdd = dayOfWeek != 5 ? 5 - dayOfWeek : 7;
    return now.add(Duration(days: daysToAdd));
  }
}
