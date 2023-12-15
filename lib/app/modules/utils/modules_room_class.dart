import 'package:elize/app/modules/representative/class-activities/views/class_activities_view.dart';
import 'package:elize/app/modules/representative/room-class-home/views/room_class_home_view.dart';
import 'package:elize/app/modules/representative/room-class-resource/views/room_class_resource_view.dart';
import 'package:elize/app/modules/representative/room-class-task/views/room_class_task_view.dart';
import 'package:flutter/material.dart';

final Map<String, Widget> myModulesRoomClass = {
  "resume": const RoomClassHomeView(),
  "task": const RoomClassTaskView(),
  "activity": ClassActivitiesView(),
  "resource": const RoomClassResourceView(),
};

final Map<String, IconData> myIconsModulesRoomClass = {
  "resume": Icons.dashboard_outlined,
  "task": Icons.note_alt_outlined,
  "activity": Icons.fact_check_outlined,
  "resource": Icons.cloud_outlined,
};
