import 'package:elize_app/app/data/models/activitie_response_model.dart';
import 'package:elize_app/app/data/models/resource_response_model.dart';
import 'package:elize_app/app/modules/class-activities/widgets/card_activity_widget.dart';
import 'package:elize_app/app/modules/class-activities/widgets/card_resurce_widget.dart';
import 'package:elize_app/app/modules/room-class/controllers/room_class_controller.dart';
import 'package:elize_app/app/modules/widgets/body_widget.dart';
import 'package:elize_app/app/modules/widgets/container_section_widget.dart';
import 'package:elize_app/app/modules/widgets/header_sub_section_widget.dart';
import 'package:elize_app/app/modules/widgets/refresh_widget.dart';
import 'package:elize_app/app/modules/widgets/search_widget.dart';
import 'package:elize_app/app/routes/app_pages.dart';
import 'package:elize_app/app/themes/light_theme.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
// import intl
import 'package:intl/intl.dart';

import '../controllers/class_activities_controller.dart';

class ClassActivitiesView extends GetView<ClassActivitiesController> {
  ClassActivitiesView({super.key});
  final isActivities = true.obs;
  final isActive = true.obs;

  final roomController = Get.find<RoomClassController>();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(children: [
          HeaderSubSectionWidget(
            onTap: () {
              Get.back();
            },
            isFirstActivate: isActivities,
            title: "Analisis de datos",
            subTitle1: "Actividades",
            subTitle2: "Recursos",
          ),
          Expanded(
              child: Obx(() =>
                  isActivities.value ? _infoAtivities() : _infoResources()))
        ]),
      ),
    );
  }

  Widget _infoResources() {
    final now = DateTime.now();
    return RefreshWidget(
      controller: controller.refreshControllerR,
      onRefresh: controller.fetchResourses,
      onLoading: controller.fetchResourses,
      child: BodyWidget(
        children: [
          const SizedBox(height: 15),
          ContainerSectionWidget(
            padding: const EdgeInsets.symmetric(vertical: 0),
            children: [
              SearchWidget(
                  controller: controller.searchControllerR,
                  onSearchChanged: controller.onSearchChangedR,
                  clearSearch: controller.clearSearchR)
            ],
          ),
          const SizedBox(height: 15),
          Obx(() => controller.isLoadingR.value
              ? const Center(child: CircularProgressIndicator())
              : columResourses(now, list: controller.listResourses)),
        ],
      ),
    );
  }

  Widget _infoAtivities() {
    final now = DateTime.now();
    return RefreshWidget(
      controller: controller.refreshController,
      onRefresh: controller.fetchActivities,
      onLoading: controller.fetchActivities,
      child: BodyWidget(
        children: [
          const SizedBox(height: 15),
          SearchWidget(
              controller: controller.searchController,
              onSearchChanged: controller.onSearchChanged,
              clearSearch: controller.clearSearch),
          const SizedBox(height: 15),
          ContainerSectionWidget(
            padding: EdgeInsets.zero,
            children: [_rowAtivityMode()],
          ),
          const SizedBox(height: 15),
          Obx(() => controller.isLoading.value
              ? const Center(child: CircularProgressIndicator())
              : columActivities(now,
                  list: isActive.value
                      ? controller.listActivitiesActives
                      : controller.listActivitiesFinish,
                  isFinished: !isActive.value)),
        ],
      ),
    );
  }

  Column columResourses(DateTime now, {required List<Resource> list}) {
    return Column(children: [
      for (var item in list)
        CardResourseWidget(
            title: item.nombre,
            date: item.creado,
            archivos: item.archivo,
            onTap: () {
              Get.toNamed(
                Routes.classActivityResourceDetail,
                arguments: item,
              );
            }),
    ]);
  }

  Column columActivities(DateTime now,
      {required List<Activitie> list, required bool isFinished}) {
    return Column(
        children: list.map((item) {
      final isToday = now.day == item.fechaEntrega.fechaEntrega.day &&
          now.month == item.fechaEntrega.fechaEntrega.month &&
          now.year == item.fechaEntrega.fechaEntrega.year;
      return CardActivityWidget(
          title: item.detalle.parametroCalificacion,
          description: item.detalle.nombre,
          period: item.detalle.parcial,
          date: DateFormat('dd/MM/yyyy').format(item.fechaEntrega.fechaEntrega),
          time: isFinished
              ? isToday
                  ? "finalizada hace ${now.difference(item.fechaEntrega.fechaEntrega).inHours} horas"
                  : "finalizada hace ${now.difference(item.fechaEntrega.fechaEntrega).inDays} dias"
              : isToday
                  ? "faltan ${item.fechaEntrega.fechaEntrega.difference(now).inHours} horas"
                  : "faltan ${item.fechaEntrega.fechaEntrega.difference(now).inDays} dias",
          color: item.detalle.color,
          archivos: item.detalle.archivos,
          onTap: () {
            Get.toNamed(
              Routes.classActivityDetail,
              arguments: item,
            );
          });
    }).toList());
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
