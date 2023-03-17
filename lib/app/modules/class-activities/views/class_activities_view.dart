import 'package:elize_app/app/data/models/class_room_response_model.dart';
import 'package:elize_app/app/modules/class-activities/widgets/card_activity_detail_widget.dart';
import 'package:elize_app/app/modules/room-class/controllers/room_class_controller.dart';
import 'package:elize_app/app/modules/widgets/body_widget.dart';
import 'package:elize_app/app/modules/widgets/container_section_widget.dart';
import 'package:elize_app/app/modules/widgets/header_sub_section_widget.dart';
import 'package:elize_app/app/routes/app_pages.dart';
import 'package:elize_app/app/themes/light_theme.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/class_activities_controller.dart';

class ClassActivitiesView extends GetView<ClassActivitiesController> {
  ClassActivitiesView({super.key});
  final isActivities = true.obs;
  final isActive = true.obs;

  final roomController = Get.find<RoomClassController>();

  @override
  Widget build(BuildContext context) {
    controller.classRoom =
        ModalRoute.of(context)!.settings.arguments as ClassRoom;
    return Column(children: [
      HeaderSubSectionWidget(
        onTap: () {
          Get.find<RoomClassController>().navigatorKey.currentState!.pop();
        },
        isFirstActivate: isActivities,
        title: "Analisis de datos",
        subTitle1: "Actividades",
        subTitle2: "Recursos",
      ),
      Obx(() => isActivities.value ? _infoAtivities() : _infoResources())
    ]);
  }

  BodyWidget _infoResources() {
    return const BodyWidget(
        children: [Text("resources", style: TextStyle(fontSize: 20))]);
  }

  Widget _infoAtivities() {
    return BodyWidget(
      children: [
        const SizedBox(height: 15),
        ContainerSectionWidget(
          padding: const EdgeInsets.symmetric(vertical: 5),
          children: [
            Container(
                alignment: Alignment.center,
                child: const Text(
                  "buscar",
                )),
          ],
        ),
        const SizedBox(height: 15),
        ContainerSectionWidget(
          padding: EdgeInsets.zero,
          children: [_rowAtivityMode()],
        ),
        const SizedBox(height: 15),
        Obx(
          () => isActive.value
              ? controller.isLoading.value
                  ? const Center(child: CircularProgressIndicator())
                  : Column(children: [
                      for (var item in controller.listActivities)
                        CardActivityWidget(
                            title: item.detalle.clase,
                            description: item.detalle.alias,
                            period: item.detalle.parcial,
                            date: item.fechaEntrega.fechaEntrega
                                .toLocal()
                                .toIso8601String(),
                            time: item.fechaEntrega.fechaEntrega
                                .subtract(item
                                    .fechaEntrega.fechaEntrega.timeZoneOffset)
                                .toIso8601String(),
                            onTap: () {
                              roomController.navigatorKey.currentState!
                                  .pushNamed(
                                Routes.classActivityDetail,
                              );
                            }),
                    ])
              : Column(children: [
                  Icon(Icons.school,
                      size: 85, color: Get.theme.colorScheme.primary),
                  // const SizedBox(height: 5),
                  Text(
                    "Sin Actividades",
                    style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: Get.theme.colorScheme.primary),
                  ),
                ]),
        ),
      ],
    );
  }

  Row _rowAtivityMode() {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () {
              isActive.value = true;
            },
            child: Obx(
              () => Container(
                decoration: BoxDecoration(
                  color: isActive.value
                      ? Get.theme.colorScheme.primary
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: Text(
                    'Activas',
                    style: TextStyle(
                      color: isActive.value
                          ? Get.theme.colorScheme.surface
                          : ColorsApp.titleDrawer,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ),
        ),
        // const SizedBox(width: 10),
        Expanded(
          child: GestureDetector(
            onTap: () {
              isActive.value = false;
            },
            child: Obx(
              () => Container(
                decoration: BoxDecoration(
                  color: !isActive.value
                      ? Get.theme.colorScheme.primary
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: Text(
                    'Finalizadas',
                    style: TextStyle(
                      color: !isActive.value
                          ? Get.theme.colorScheme.surface
                          : ColorsApp.titleDrawer,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
