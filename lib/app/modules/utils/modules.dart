import 'package:elize/app/modules/calendar/views/calendar_view.dart';
import 'package:elize/app/modules/collecting/views/collecting_view.dart';
import 'package:elize/app/modules/comunications/views/comunications_view.dart';
import 'package:elize/app/modules/home/views/home_view.dart';
import 'package:elize/app/modules/qualification/views/qualification_view.dart';
import 'package:elize/app/modules/room-class/views/room_class_view.dart';
import 'package:elize/app/modules/task/views/task_view.dart';
import 'package:flutter/material.dart';

final Map<String, Widget> myModules = {
  "home": const HomeView(),
  "school": const RoomClassView(),
  "list_alt": const QualificationView(),
  "local_post_office": const ComunicationsView(),
  "account_balance_wallet": CollectingView(),
  "calendar_today": CalendarView(),
  "history_edu": TaskView()
};

final Map<String, String> modulesString = {
  "home": "Inicio",
  "school": "Aula",
  "list_alt": "Calificaciones",
  "local_post_office": "Comunicaciones",
  "account_balance_wallet": "Colecturía",
  "calendar_today": "Calendario",
  "history_edu": "Tareas"
};

final Map<String, IconData> myIconsModules = {
  "home": Icons.home_outlined,
  "school": Icons.school_outlined,
  "list_alt": Icons.list_alt_outlined,
  "local_post_office": Icons.local_post_office_outlined,
  "account_balance_wallet": Icons.account_balance_wallet_outlined,
  "calendar_today": Icons.calendar_today_outlined,
  "history_edu": Icons.history_edu_outlined
};
