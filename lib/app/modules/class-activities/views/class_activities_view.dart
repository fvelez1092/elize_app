import 'package:elize/app/data/models/activitie_response_model.dart';
import 'package:elize/app/data/models/resource_response_model.dart';
import 'package:elize/app/modules/class-activities/widgets/card_activity_widget.dart';
import 'package:elize/app/modules/class-activities/widgets/card_resurce_widget.dart';
import 'package:elize/app/modules/class-activities/widgets/task_activity_widget.dart';
import 'package:elize/app/modules/room-class/controllers/room_class_controller.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/header_sub_section_widget.dart';
import 'package:elize/app/modules/widgets/refresh_widget.dart';
import 'package:elize/app/modules/widgets/search_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
// import intl
// import 'package:intl/intl.dart';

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
            title: controller.classRoom.asignatura,
            subTitle1: "Actividades",
            subTitle2: "Recursos",
            isLoading1: controller.isLoading,
            isLoading2: controller.isLoadingR,
          ),
          Expanded(
              child: Obx(() =>
                  isActivities.value ? _infoAtivities() : _infoResources()))
        ]),
      ),
    );
  }

  Widget _infoResources() {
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
                  isSearching: controller.isLoadingR,
                  onSearchChanged: controller.onSearchChangedR,
                  clearSearch: controller.clearSearchR)
            ],
          ),
          const SizedBox(height: 15),
          columResourses(list: controller.listResourses),
        ],
      ),
    );
  }

  Widget _infoAtivities() {
    return RefreshWidget(
      controller: controller.refreshController,
      onRefresh: controller.fetchActivities,
      onLoading: controller.fetchActivities,
      child: BodyWidget(
        children: [
          const SizedBox(height: 15),
          SearchWidget(
              controller: controller.searchController,
              isSearching: controller.isLoading,
              onSearchChanged: controller.onSearchChanged,
              clearSearch: controller.clearSearch),
          const SizedBox(height: 15),
          ContainerSectionWidget(
            padding: EdgeInsets.zero,
            children: [_rowAtivityMode()],
          ),
          const SizedBox(height: 15),
          columActivities(
              list: isActive.value
                  ? controller.listActivitiesActives
                  : controller.listActivitiesFinish,
              isFinished: !isActive.value),
        ],
      ),
    );
  }

  Column columResourses({required List<Resource> list}) {
    return list.isEmpty && controller.isLoadingR.value
        ? Column(
            children: const [
              SizedBox(height: 50),
              DontDataWidget(),
            ],
          )
        : list.isEmpty
            ? Column(
                children: const [
                  SizedBox(height: 50),
                  DontDataWidget(),
                ],
              )
            : Column(children: [
                for (var item in list)
                  CardResourseWidget(
                      title: item.nombre,
                      date: item.creado,
                      archivos: item.archivo,
                      onTap: () {
                        if (controller.isLoadingR.value) {
                          return;
                        }
                        Get.toNamed(
                          Routes.classActivityResourceDetail,
                          arguments: item,
                        );
                      }),
              ]);
  }

  Widget columActivities(
      {required List<Activitie> list, required bool isFinished}) {
    return list.isEmpty && controller.isLoading.value
        ? Column(
            children: const [SizedBox(height: 50), CircularProgressIndicator()],
          )
        : list.isEmpty
            ? Column(
                children: const [
                  SizedBox(height: 50),
                  DontDataWidget(),
                ],
              )
            : Column(
                children: list.map((item) {
                return CardTaskWidget(
                    activitie: item,
                    onTap: () {
                      if (!controller.isLoading.value) {
                        // clear foclus and keyboard
                        Get.focusScope!.unfocus();
                        Get.toNamed(
                          Routes.classActivityDetail,
                          arguments: item,
                        );
                      }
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
            child: Container(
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
      ],
    );
  }
}
