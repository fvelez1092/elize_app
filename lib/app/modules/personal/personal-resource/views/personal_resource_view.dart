import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/personal/personal-resource/controllers/personal_resource_controller.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/modules/widgets/search_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PersonalResourceView extends GetView<PersonalResourceController> {
  const PersonalResourceView({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (controller.isLoading.value) return false;
        return true;
      },
      child: Scaffold(
          backgroundColor: Get.theme.colorScheme.background,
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
                      text: "Recursos",
                      onPressedBack: () {
                        // if (controller.isLoading.value) return;
                        Get.back();
                      },
                      showChangeRepresentative: false,
                      withPadding: false,
                    ),
                    // InfoSubjectWidget(
                    //   // title: "Asignatura",
                    //   subject: controller.subject.asignatura,
                    //   teacher: controller.subject.docente,
                    //   cursoParalelo: Get.find<PersonalSubjectDashboardController>().cursoParalelo.cursoParalelo,
                    //   partial: controller.partialSelected,
                    // ),
                    // SizedBox(height: GlobalMemory.to.padding.right),
                    SearchWidget(
                      controller: controller.searchController,
                      onSearchChanged: controller.onSearchChanged,
                      clearSearch: controller.clearSearch,
                      isSearching: controller.isLoading,
                      isOffline: true,
                    ),
                    SizedBox(height: GlobalMemory.to.padding.right),
                    Expanded(
                      child: Obx(
                        () => controller.listResourcesView.isEmpty && !controller.isLoading.value
                            ? SingleChildScrollView(
                                physics: const AlwaysScrollableScrollPhysics(),
                                child: DontDataWidget(
                                  svgDir: 'assets/svgs/ballot-paper 1.svg',
                                  textTitle: "Sin actividades pendientes",
                                  textSubtitle: "¡Genial!, no tienes actividades por hacer",
                                  height: Get.height < 750 ? 70 : 80,
                                  width: Get.height < 750 ? 70 : 80,
                                ),
                              )
                            : ListView.builder(
                                itemCount: controller.listResourcesView.isEmpty || controller.isLoading.value
                                    ? 5
                                    : controller.listResourcesView.length,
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
                                          // modalBottomActions(context, controller.listResourcesView[index]);
                                          // controller.activitySelected.value = controller.listResourcesView[index].id!;
                                        },
                                        child:
                                            // Obx(
                                            //   () => ActivityCardWidget(
                                            //       activity: controller.isLoading.value
                                            //           ? null
                                            //           : controller.listActivitiesView[index],
                                            //       isLoading: controller.isLoading,
                                            //       selected: controller.isLoading.value
                                            //           ? false
                                            //           : controller.activitySelected.value ==
                                            //               controller.listActivitiesView[index].id),
                                            // ),
                                            Container(
                                          padding: const EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                            color: Get.theme.colorScheme.surface,
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                controller.listResourcesView[index].nombre,
                                                style: Get.theme.textTheme.titleLarge,
                                              ),
                                              const SizedBox(height: 5),
                                              Text(
                                                controller.listResourcesView[index].creado,
                                                style: Get.theme.textTheme.bodyMedium,
                                              ),
                                            ],
                                          ),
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
