import 'package:elize/app/data/providers/activitie_provider.dart';
import 'package:elize/app/data/providers/resource_provider.dart';
import 'package:elize/app/data/providers/room_class_resume_provider.dart';
import 'package:elize/app/data/providers/task_provider.dart';
import 'package:elize/app/modules/class-activities/controllers/class_activities_controller.dart';
import 'package:elize/app/modules/room-class-home/controllers/room_class_home_controller.dart';
import 'package:elize/app/modules/room-class-resource/controllers/room_class_resource_controller.dart';
import 'package:elize/app/modules/room-class-task/controllers/room_class_task_controller.dart';
import 'package:get/get.dart';
import 'package:elize/app/modules/room_class_dashboard/controllers/room_class_dashboard_controller.dart';

class DashboardRoomClassBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardRoomClassController>(
      () => DashboardRoomClassController(),
    );

    Get.put<RoomClassTaskController>(
        RoomClassTaskController(ap: Get.put(TaskProvider())));

    Get.lazyPut<ClassActivitiesController>(() => ClassActivitiesController(
        ap: Get.put(ActivitieProvider()), rp: Get.put(ResourseProvider())));
    Get.lazyPut<RoomClassHomeController>(() =>
        RoomClassHomeController(rcrp: Get.put(RoomClassResumeProvider())));
    Get.lazyPut<RoomClassResourceController>(
        () => RoomClassResourceController(rp: Get.put(ResourseProvider())));
  }
}
