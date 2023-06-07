import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/activitie_response_model.dart';
import 'package:elize/app/modules/class-activities/widgets/card_task_widget.dart';
import 'package:elize/app/modules/collecting/widgets/select_tab_widget.dart';
import 'package:elize/app/modules/home/views/home_view.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/refresh_widget.dart';
import 'package:elize/app/modules/widgets/search_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
// import intl
// import 'package:intl/intl.dart';

import '../controllers/class_activities_controller.dart';

class ClassActivitiesView extends GetView<ClassActivitiesController> {
  ClassActivitiesView({super.key});
  final indexTab = 0.obs;
  final isActive = true.obs;


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: GlobalMemory.to.padding,
      child: Column(
        children: [
          SelectTabWidget(
            isFirstActivate: controller.isActive,
            items: const [
              "Pendientes",
              "Finalizadas",
            ],
           
          ),
          SizedBox(
            height: GlobalMemory.to.height < 750 ? 7 : 10,
          ),
          Obx(() => SearchWidget(
                controller: controller.isActive.value == 0
                    ? controller.searchController
                    : controller.searchController2,
                onSearchChanged: controller.isActive.value == 0
                    ? controller.onSearchChanged
                    : controller.onSearchChanged2,
                clearSearch: controller.isActive.value == 0
                    ? controller.clearSearch
                    : controller.clearSearch2,
                isSearching: controller.isActive.value == 0
                    ? controller.isLoading
                    : controller.isLoading2,
              )),
          SizedBox(
            height: GlobalMemory.to.height < 750 ? 7 : 10,
          ),
          Expanded(
            child: Obx(
              () => controller.isActive.value == 0
                  ? columActivities(
                      list: controller.listActivitiesActives,
                      isActive: controller.isActive.value == 0)
                  : columActivities(
                      list: controller.listActivitiesFinish,
                      isActive: controller.isActive.value == 0),
            ),
          ),
        ],
      ),
    );
  }

  Widget columActivities(
      {required List<Activitie> list, bool isActive = true}) {
    return RefreshWidget(
      controller: isActive
          ? controller.refreshController
          : controller.refreshController2,
      onRefresh:
          isActive ? controller.fetchActiveActivities : controller.fetchFinishActivitie,
      onLoading:
          isActive ? controller.fetchActiveActivities : controller.fetchFinishActivitie,
      child: list.isEmpty
          ? DontDataWidget(
            svgDir: 'assets/svgs/ballot-paper 1.svg',
            textTitle: isActive?"Sin actividades pendientes":"Sin actividades finalizadas",
            textSubtitle:
               isActive? "¡Genial!, no tienes actividades pendientes por hacer": "¡Genial!, por el momento no tienes actividades finalizadas",
            // height: GlobalMemory.to.height < 750 ? 70 : 80,
            // width: GlobalMemory.to.height < 750 ? 70 : 80,
          )
          : ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, index) {
                return CardTaskWidget(
                  activitie: list[index],
                  onTap: () {
                    Get.toNamed(Routes.classActivityDetail,
                        arguments: list[index]);
                  },
                );
              },
            ),
    );
  }
}
