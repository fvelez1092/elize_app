import 'package:elize/app/modules/representative/home/widgets/activitie_pending_widget.dart';
import 'package:elize/app/modules/student/home-student/widgets/my_student_info_widget.dart';
import 'package:elize/app/modules/student/comunications/controllers/student_comunications_controller.dart';
import 'package:elize/app/modules/widgets/card_generic_widget.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/row_see_more_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/student_home_controller.dart';
import '../widgets/student_comunication_widget.dart';

class StudentHomeView extends GetView<StudentHomeController> {
  const StudentHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StudentHomeController>(
      builder: (_) => RefreshIndicator(
        // controller: controller.refreshController,
        onRefresh: controller.onRefreshData,
        child: BodyWidget(
          children: studentHome(),
        ),
      ),
    );
  }

  List<Widget> studentHome() {
    return [
      MyStudentInfoWidget(
        loadingTotal: controller.loadingTotal,
      ),
      SizedBox(
        height: Get.height < 750 ? 7 : 10,
      ),
      RowSeeMoreWidget(
        title: "Actividades pendientes",
        onPressed: () {
          // ir a actividades pendientes 22
          dashboardController.onItemTappedDrawer(
              dashboardController.modules.modulos.firstWhere((element) =>
                  // url de aula virtual
                  element.url == "aula_virtual"));
        },
      ),
      SizedBox(
        height: Get.height < 750 ? 7 : 10,
      ),
      SizedBox(
        height: Get.height < 700
            ? 150
            : Get.height < 750
                ? 140
                : 155,
        child: Obx(() {
          // Mostrar skeleton mientras se carga inicialmente
          if (controller.loadingActivities.value) {
            return ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 5, // Mostrar 5 elementos skeleton
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.only(right: 15),
                  color: Colors.transparent,
                  child: CardGenericWidget(
                    child: ActivitiePendingWidget(
                      activity: null, // Pasar null para skeleton
                      loading: true, // Forzar skeleton
                    ),
                  ),
                );
              },
            );
          }

          // Mostrar mensaje de "no hay actividades" cuando la lista está vacía
          if (controller.pendingActivity.isEmpty) {
            return DontDataWidget(
              svgDir: 'assets/svgs/ballot-paper 1.svg',
              textTitle: "No hay actividades",
              textSubtitle: "¡Genial!, hay actividades pendientes",
              height: Get.height < 750 ? 60 : 70,
              width: Get.height < 750 ? 60 : 70,
            );
          }

          // Mostrar lista real de actividades
          return ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: controller.pendingActivity.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  Get.toNamed(Routes.classActivityDetail,
                      arguments: controller.pendingActivity[index]);
                },
                child: Container(
                  margin: const EdgeInsets.only(right: 15),
                  color: Colors.transparent,
                  child: CardGenericWidget(
                    child: ActivitiePendingWidget(
                      activity: controller.pendingActivity[index],
                      loading: false, // No mostrar skeleton para datos reales
                    ),
                  ),
                ),
              );
            },
          );
        }),
      ),
      SizedBox(
        height: Get.height < 750 ? 7 : 10,
      ),
      RowSeeMoreWidget(
        title: "Comunicaciones recientes",
        onPressed: () {
          // ir a comunicaciones 20
          dashboardController.onItemTappedDrawer(
              dashboardController.modules.modulos.firstWhere((element) =>
                  // url de comunicaiones
                  element.url == "mis_comunicaciones"));
        },
      ),
      SizedBox(
        height: Get.height < 750 ? 7 : 10,
      ),
      SizedBox(
        height: Get.height < 750 ? 130 : 150,
        child: Obx(
          () => controller.comunicationsToShowInHome.isEmpty &&
                  !controller.loadingADrComunications.value
              ? DontDataWidget(
                  svgDir: 'assets/svgs/si-comunication.svg',
                  textTitle: "No hay comunicaciones no leídas",
                  textSubtitle: "¡Genial!, no tienes comunicaciones por leer",
                  height: Get.height < 750 ? 70 : 80,
                  width: Get.height < 750 ? 70 : 80,
                )
              : ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.loadingADrComunications.value
                      ? 5
                      : controller.comunicationsToShowInHome.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        if (controller.loadingADrComunications.value) return;
                        Get.find<StudentComunicationsController>()
                            .onTapComunication(
                          comunication:
                              controller.comunicationsToShowInHome[index],
                        );
                      },
                      child: Container(
                        margin: const EdgeInsets.only(right: 15),
                        color: Colors.transparent,
                        child: CardGenericWidget(
                          child: StudentNewComunicationWidget(
                            comunication: controller
                                    .loadingADrComunications.value
                                ? null
                                : controller.comunicationsToShowInHome[index],
                            loading: controller.loadingADrComunications.value,
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ),
      SizedBox(
        height: Get.height < 750 ? 7 : 10,
      )
    ];
  }
}
