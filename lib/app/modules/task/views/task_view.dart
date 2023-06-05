import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/activitie_response_model.dart';
import 'package:elize/app/modules/class-activities/widgets/task_activity_widget.dart';
import 'package:elize/app/modules/collecting/widgets/select_tab_widget.dart';
import 'package:elize/app/modules/home/views/home_view.dart';
import 'package:elize/app/modules/widgets/refresh_widget.dart';
import 'package:elize/app/modules/widgets/search_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/task_controller.dart';

class TaskView extends GetView<TaskController> {
  final isActive = 0.obs;

  TaskView({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: GlobalMemory.to.padding,
      child: Column(
        children: [
          SelectTabWidget(
            isFirstActivate: isActive,
            items: const [
              "Pendientes",
              "Finalizadas",
            ],
          ),
          SizedBox(
            height: GlobalMemory.to.height < 750 ? 7 : 10,
          ),
          SearchWidget(
            controller: controller.searchController,
            isSearching: controller.isLoading,
            onSearchChanged: controller.onSearchChanged,
            clearSearch: controller.clearSearch,
          ),
          SizedBox(
            height: GlobalMemory.to.height < 750 ? 7 : 10,
          ),
          Expanded(
            child: Obx(
              () => isActive.value == 0
                  ? columActivities(list: controller.listActivitiesActives)
                  : columActivities(list: controller.listActivitiesFinish),
            ),
          ),
        ],
      ),
    );
  }

  Widget columActivities({required List<Activitie> list}) {
    return RefreshWidget(
      controller: controller.refreshController,
      onRefresh: controller.fetchTask,
      onLoading: controller.fetchTask,
      child: list.isEmpty
          ? DontDataWidget(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              svgDir: 'assets/svgs/bill-receipt.svg',
              textTitle: "No hay actividades",
              textSubtitle:
                  "¡Genial!, no tienes actividades pendientes por hacer",
              height: GlobalMemory.to.height < 750 ? 70 : 80,
              width: GlobalMemory.to.height < 750 ? 70 : 80,
            )
          : ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, index) {
                return CardTaskWidget(
                  activitie: list[index],
                  onTap: () {
                    Get.toNamed(Routes.classActivityDetail, arguments: list[index]);
                  },
                );
              },
            ),
    );
  }
}
