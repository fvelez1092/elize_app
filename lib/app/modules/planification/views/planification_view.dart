import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/planification/widgets/card_planification_widget.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/modules/widgets/search_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/planification_controller.dart';

class PlanificationView extends GetView<PlanificationController> {
  const PlanificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Get.theme.colorScheme.background,
        body: Column(
          children: [
            const MyAppBarWidget(
              text: "Planificaciones",
            ),
            Expanded(
              child: Padding(
                padding: GlobalMemory.to.padding,
                child: RefreshIndicator(
                  onRefresh: controller.fetchPlanifications,
                  child: Obx(
                    () => myList(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Column myList() {
    return Column(
      children: [
        SearchWidget(
          controller: controller.searchController2,
          onSearchChanged: controller.onSearchChanged2,
          clearSearch: controller.clearSearch2,
          isSearching: controller.isLoading,
        ),
        SizedBox(
          height: Get.height < 750 ? 7 : 10,
        ),
        Expanded(
          child: controller.planifications.isEmpty
              ? const SingleChildScrollView(
                  physics: AlwaysScrollableScrollPhysics(),
                  child: DontDataWidget(
                    svgDir: 'assets/svgs/work-note 1.svg',
                    textTitle: "Sin asignaturas configuradas",
                    textSubtitle: "¡Al parecer aún no tienes asignaturas registradas!",
                    // height: Get.height < 750 ? 70 : 80,
                    // width: Get.height < 750 ? 70 : 80,
                  ),
                )
              : ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: controller.isLoading.value && controller.planifications.isNotEmpty
                      ? controller.planifications.length + 1
                      : controller.planifications.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      child: CardPlanificationWidget(),
                      onTap: () {
                        if (controller.isLoading.value) return;
                        Get.toNamed(Routes.PLANIFICATION_DETAIL);
                      },
                    );
                  },
                ),
        ) // Es
      ],
    );
  }
}
