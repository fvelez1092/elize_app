import 'package:elize_app/app/data/models/activitie_response_model.dart';
import 'package:elize_app/app/data/models/resource_response_model.dart';
import 'package:elize_app/app/modules/class-activities/widgets/card_activity_widget.dart';
import 'package:elize_app/app/modules/class-activities/widgets/card_resurce_widget.dart';
import 'package:elize_app/app/modules/room-class/controllers/room_class_controller.dart';
import 'package:elize_app/app/modules/widgets/body_widget.dart';
import 'package:elize_app/app/modules/widgets/container_section_widget.dart';
import 'package:elize_app/app/modules/widgets/header_sub_section_widget.dart';
import 'package:elize_app/app/modules/widgets/refresh_widget.dart';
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
              SizedBox(
                height: 45,
                child: TextFormField(
                  controller: controller.searchControllerR,
                  onChanged: (value) => controller.onSearchChangedR(),
                  decoration: InputDecoration(
                    hintText: "Buscar",
                    hintStyle:
                        const TextStyle(color: Colors.grey, fontSize: 15),
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: controller.clearSearchR),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    // fillColor: LightTheme.colorGrey,
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
                  ),
                ),
              ),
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
          ContainerSectionWidget(
            padding: const EdgeInsets.symmetric(vertical: 0),
            children: [
              SizedBox(
                height: 45,
                child: TextFormField(
                  controller: controller.searchController,
                  onChanged: (value) {
                    controller.onSearchChanged();
                  },
                  decoration: InputDecoration(
                    hintText: "Buscar",
                    hintStyle:
                        const TextStyle(color: Colors.grey, fontSize: 15),
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: controller.clearSearch),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    // fillColor: LightTheme.colorGrey,
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
                  ),
                ),
              ),
            ],
          ),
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
    return Column(children: [
      for (var item in list)
        CardActivityWidget(
            title: item.detalle.parametroCalificacion,
            description: item.detalle.nombre,
            period: item.detalle.parcial,
            date:
                DateFormat('dd/MM/yyyy').format(item.fechaEntrega.fechaEntrega),
            time: isFinished
                ? "finalizada hace ${now.difference(item.fechaEntrega.fechaEntrega).inDays} dias"
                : "faltan ${item.fechaEntrega.fechaEntrega.difference(now).inDays} dias",
            color: item.detalle.color,
            archivos: item.detalle.archivos,
            onTap: () {
              Get.toNamed(
                Routes.classActivityDetail,
                arguments: item,
              );
            }),
    ]);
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
