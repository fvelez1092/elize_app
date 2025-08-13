import 'package:elize/app/modules/representative/calendar/views/calendar_view.dart';
import 'package:elize/app/modules/representative/class-schedule/views/class_schedule_view.dart';
import 'package:elize/app/modules/representative/collecting/views/collecting_view.dart';
import 'package:elize/app/modules/representative/institutional-repository/views/institutional_repository_view.dart';
import 'package:elize/app/modules/representative/justification/views/justification_view.dart';
import 'package:elize/app/modules/representative/qualification/views/qualification_view.dart';
import 'package:elize/app/modules/representative/room-class/views/room_class_view.dart';
import 'package:elize/app/modules/representative/task/views/task_view.dart';
import 'package:elize/app/modules/student/comunications/views/student_comunications_view.dart';
import 'package:elize/app/modules/student/home-student/views/student_home_view.dart';
import 'package:flutter/material.dart';

final Map<String, Widget> myModulesStudent = {
  "home": const StudentHomeView(),
  "school": const RoomClassView(),
  "emoji_events": const QualificationView(),
  "local_post_office": const StudentComunicationsView(),
  "account_balance_wallet": CollectingView(),
  "calendar_today": CalendarView(),
  "note_alt": const TaskView(),
  "cloud_queue": const InstitutionalRepositoryView(),
  "sticky_note_2": const JustificationView(),
  "date_range": const ClassScheduleView(),
};

final Map<String, IconData> myIconsModulesStudent = {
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
