import 'package:elize/app/data/helper.dart';
import 'package:elize/app/modules/representative/calendar/views/calendar_view.dart';
import 'package:elize/app/modules/representative/class-schedule/views/class_schedule_view.dart';
import 'package:elize/app/modules/representative/collecting/views/collecting_view.dart';
import 'package:elize/app/modules/representative/comunications/views/comunications_view.dart';
import 'package:elize/app/modules/representative/home/views/home_view.dart';
import 'package:elize/app/modules/representative/institutional-repository/views/institutional_repository_view.dart';
import 'package:elize/app/modules/representative/justification/views/justification_view.dart';
import 'package:elize/app/modules/representative/qualification/views/qualification_view.dart';
import 'package:elize/app/modules/representative/room-class/views/room_class_view.dart';
import 'package:elize/app/modules/representative/school-supplies/views/school_supplies_view.dart';
import 'package:elize/app/modules/representative/task/views/task_view.dart';
import 'package:flutter/material.dart';

final Map<String, Widget> myModules = {
  "home": const HomeView(),
  "school": const RoomClassView(),
  "emoji_events": const QualificationView(),
  "local_post_office": const ComunicationsView(),
  "account_balance_wallet": CollectingView(),
  "calendar_today": CalendarView(),
  "note_alt": const TaskView(),
  "cloud_queue": const InstitutionalRepositoryView(),
  "sticky_note_2": const JustificationView(),
  // "local_library": ClassScheduleView(),
  "date_range": const ClassScheduleView(),
};

// final Map<String, String> modulesString = {
//   "home": "Inicio",
//   "school": "Aula",
//   "emoji_events": "Calificaciones",
//   "local_post_office": "Comunicaciones",
//   "account_balance_wallet": "Colecturía",
//   "calendar_today": "Calendario",
//   "note_alt": "Tareas"
// };

final Map<String, IconData> myIconsModules = {
  "home": Icons.home_outlined,
  "school": Icons.school_outlined,
  "emoji_events": Icons.emoji_events_outlined,
  "local_post_office": Icons.local_post_office_outlined,
  "account_balance_wallet": Icons.account_balance_wallet_outlined,
  "calendar_today": Icons.calendar_today_outlined,
  "note_alt": Icons.note_alt_outlined,
  "cloud_queue": Icons.cloud_queue_outlined,
  "sticky_note_2": Icons.sticky_note_2_outlined,
  "local_library": Icons.local_library_outlined,
  "date_range": Icons.date_range_outlined,
};

// objeto con propiedad numerico o algo parecido que acepte numerico como clave
// final Map<int, int> iconsSpeedPersonal = {
//   // lapisito de edit
//   90: Icons.edit_outlined.codePoint
// };
// si tengo Icons.edit_outlined.codePoint lo puedo convertir a icono con IconData(0xe3c9, fontFamily: 'MaterialIcons')
// IconData iconDataSpeedPersonal(int codePoint) => IconData(codePoint, fontFamily: 'MaterialIcons');
