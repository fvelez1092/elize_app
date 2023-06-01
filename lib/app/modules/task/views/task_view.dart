import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/collecting/widgets/select_tab_widget.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/search_widget.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/task_controller.dart';

class TaskView extends GetView<TaskController> {
  final indexTAb = 0.obs;

  TaskView({super.key});
  @override
  Widget build(BuildContext context) {
    return BodyWidget(children: [
      SelectTabWidget(
        isFirstActivate: indexTAb,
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
    ]);
  }
}
