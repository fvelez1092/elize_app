import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/personal/personal-activity/widgets/activity_card_widget.dart';
import 'package:elize/app/modules/personal/personal-subject-dashboard/controllers/personal_subject_dashboard_controller.dart';
import 'package:elize/app/modules/personal/widgets/info_subject_widget.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/modal_botton_personal.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/modules/widgets/search_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/personal_activity_controller.dart';

class PersonalActivitieView extends GetView<PersonalActivityController> {
  const PersonalActivitieView({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return PopScope(
      canPop: false,
      onPopInvoked: (value) {
        if (value) return;
        !controller.isLoading.value ? Get.back() : null;
      },
      child: Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: RefreshIndicator(
              onRefresh: () async {
                await controller.getData();
              },
              child: Padding(
                padding: GlobalMemory.to.padding,
                child: Column(
                  children: [
                    MyAppBarWidget(
                      text: "Actividades",
                      onPressedBack: () {
                        // if (controller.isLoading.value) return;
                        Get.back();
                      },
                      showChangeRepresentative: false,
                      withPadding: false,
                    ),
                    InfoSubjectWidget(
                      // title: "Asignatura",
                      subject: controller.subject.asignatura,
                      teacher: controller.subject.docente,
                      cursoParalelo: Get.find<PersonalSubjectDashboardController>().cursoParalelo.cursoParalelo,
                      partial: controller.partialSelected,
                    ),
                    SizedBox(height: GlobalMemory.to.padding.right),
                    SearchWidget(
                      controller: controller.searchController,
                      onSearchChanged: controller.onSearchChanged,
                      clearSearch: controller.clearSearch,
                      isSearching: controller.isLoading,
                    ),
                    SizedBox(height: GlobalMemory.to.padding.right),
                    Expanded(
                      child: Obx(
                        () => controller.listActivitiesView.isEmpty && !controller.isLoading.value
                            ? SingleChildScrollView(
                                physics: const AlwaysScrollableScrollPhysics(),
                                child: DontDataWidget(
                                  svgDir: 'assets/svgs/ballot-paper 1.svg',
                                  textTitle: "Sin actividades pendientes",
                                  textSubtitle: "¡Genial!, no tienes actividades por revisar",
                                  // height: Get.height < 750 ? 70 : 80,
                                  width: Get.height < 750 ? 70 : 80,
                                ),
                              )
                            : ListView.builder(
                                itemCount: controller.listActivitiesView.isEmpty || controller.isLoading.value
                                    ? 5
                                    : controller.listActivitiesView.length,
                                physics: const AlwaysScrollableScrollPhysics(),
                                itemBuilder: (BuildContext context, int index) => Container(
                                  margin: EdgeInsets.only(bottom: GlobalMemory.to.padding.right),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(15),
                                    child: Material(
                                      color: Colors.transparent,
                                      child: InkWell(
                                        splashColor: Colors.transparent,
                                        onTap: () {
                                          if (controller.isLoading.value) return;
                                          modalBottomActions(context, controller.listActivitiesView[index]);
                                          controller.activitySelected.value = controller.listActivitiesView[index].id!;
                                        },
                                        child: Obx(
                                          () => ActivityCardWidget(
                                              activity: controller.isLoading.value
                                                  ? null
                                                  : controller.listActivitiesView[index],
                                              isLoading: controller.isLoading,
                                              selected: controller.isLoading.value
                                                  ? false
                                                  : controller.activitySelected.value ==
                                                      controller.listActivitiesView[index].id),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
          floatingActionButton: GestureDetector(
            onTap: () {
              if (controller.isLoading.value) return;
              Get.toNamed(Routes.personalCreateActivitie);
            },
            child: Container(
              height: 51,
              width: 51,
              decoration: BoxDecoration(
                color: Get.theme.colorScheme.primary,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Icon(
                  Icons.edit,
                  color: Get.theme.colorScheme.surface,
                ),
              ),
            ),
          )),
    );
  }
}
