import 'package:elize_app/app/modules/room-class/controllers/room_class_controller.dart';
import 'package:elize_app/app/modules/widgets/header_sub_section_widget.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/class_activity_detail_controller.dart';

class ClassActivityDetailView extends GetView<ClassActivityDetailController> {
  ClassActivityDetailView({super.key});
  final isActivities = true.obs;
  final isActive = true.obs;

  final roomController = Get.find<RoomClassController>();

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      HeaderSubSectionWidget(
        onTap: () {
          Get.find<RoomClassController>().navigatorKey.currentState!.pop();
        },
        isFirstActivate: isActivities,
        title: "Detalle de actividad",
        subTitle1: "Detalles",
        subTitle2: "Mesa de trabajo",
      ),
    ]);
  }
}
