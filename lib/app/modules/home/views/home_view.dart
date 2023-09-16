import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/home/controllers/home_controller.dart';
import 'package:elize/app/modules/home/widgets/activitie_pending_widget.dart';
import 'package:elize/app/modules/home/widgets/card_generic_widget.dart';
import 'package:elize/app/modules/home/widgets/comunication_widget2.dart';
import 'package:elize/app/modules/home/widgets/my_info_widget.dart';
import 'package:elize/app/modules/home/widgets/personal/send_activities_widget.dart';
import 'package:elize/app/modules/home/widgets/personal/send_comunications_widget.dart';
import 'package:elize/app/modules/home/widgets/row_see_more_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
// import 'package:elize/app/modules/widgets/refresh_widget.dart';
// import flutter_svg

import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (_) => RefreshIndicator(
        // controller: controller.refreshController,
        onRefresh: controller.onRefreshData,
        child: BodyWidget(
          // crossAxisAlignment: CrossAxisAlignment.end,
          children: GlobalMemory.to.isPersonal ? homePersonal() : homeRepresentative(),
        ),
      ),
    );
  }

  List<Widget> homeRepresentative() {
    return [
      MyInfoWidget(),
      SizedBox(
        height: Get.height < 750 ? 7 : 10,
      ),
      RowSeeMoreWidget(
        title: "Actividades pendientes",
        onPressed: () {
          // ir a actividades pendientes 22
          dashboardController.onItemTappedDrawer(dashboardController.modules.modulos.firstWhere((element) =>
              // url de aula virtual
              element.url == "aula_virtual"));
        },
      ),
      SizedBox(
        height: Get.height < 750 ? 7 : 10,
      ),
      SizedBox(
        height: Get.height < 750 ? 130 : 150,
        child: Obx(
          () => controller.pendingActivity.isEmpty && !controller.loadingActivities.value
              ? DontDataWidget(
                  svgDir: 'assets/svgs/ballot-paper 1.svg',
                  textTitle: "No hay actividades",
                  textSubtitle: "¡Genial!, no tienes actividades pendientes por hacer",
                  height: Get.height < 750 ? 70 : 80,
                  width: Get.height < 750 ? 70 : 80,
                )
              : ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.loadingActivities.value ? 5 : controller.pendingActivity.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        if (!controller.loadingActivities.value) {
                          Get.toNamed(Routes.classActivityDetail, arguments: controller.pendingActivity[index]);
                        }
                      },
                      child: CardGenericWidget(
                        margin: const EdgeInsets.only(right: 15),
                        child: ActivityPendingWidget(
                          activity: controller.loadingActivities.value ? null : controller.pendingActivity[index],
                          loading: controller.loadingActivities.value,
                        ),
                      ),
                    );
                  },
                ),
        ),
      ),
      SizedBox(
        height: Get.height < 750 ? 7 : 10,
      ),
      RowSeeMoreWidget(
        title: "Comunicaciones no leídas",
        onPressed: () {
          // ir a comunicaciones 20
          dashboardController.onItemTappedDrawer(dashboardController.modules.modulos.firstWhere((element) =>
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
          () => controller.dontReadComunications.isEmpty && !controller.loadingADrComunications.value
              ? DontDataWidget(
                  svgDir: 'assets/svgs/si-comunication.svg',
                  textTitle: "No hay comunicaciones no leídas",
                  textSubtitle: "¡Genial!, no tienes comunicaciones por leer",
                  height: Get.height < 750 ? 70 : 80,
                  width: Get.height < 750 ? 70 : 80,
                )
              : ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.loadingADrComunications.value ? 5 : controller.dontReadComunications.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        if (controller.loadingADrComunications.value) return;
                        Get.find<ComunicationsController>().onTapComunication(
                          controller.dontReadComunications[index],
                        );
                      },
                      child: CardGenericWidget(
                        margin: const EdgeInsets.only(right: 15),
                        child: NewComunicationWidget(
                          comunication:
                              controller.loadingADrComunications.value ? null : controller.dontReadComunications[index],
                          loafing: controller.loadingADrComunications.value,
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

  List<Widget> homePersonal() {
    return [
      MyInfoWidget(),
      SizedBox(
        height: Get.height < 750 ? 7 : 10,
      ),
      RowSeeMoreWidget(
        title: "Comunicaciones",
        onPressed: () {
          // ir a actividades pendientes 22
          // dashboardController.onItemTappedDrawer(dashboardController.modules.modulos.firstWhere((element) =>
          //     // url de aula virtual
          //     element.url == "aula_virtual"));
        },
      ),
      SizedBox(
        height: Get.height < 750 ? 7 : 10,
      ),
      SizedBox(
        height: Get.height < 750 ? 125 : 135,
        child: const CardGenericWidget(
            isExpanded: true,
            child: SendComunicationWidget(
              percent: 51.0,
              totalRead: 100,
              totalSend: 120,
            )),
      ),
      SizedBox(
        height: Get.height < 750 ? 7 : 10,
      ),
      RowSeeMoreWidget(title: "Actividades activas", onPressed: () {}),
      SizedBox(
        height: Get.height < 750 ? 7 : 10,
      ),
      SizedBox(
        height: Get.height < 750 ? 130 : 140,
        child: const CardGenericWidget(
            isExpanded: true,
            child: SendActivitiesWidget(
              activeActivities: 10,
              withoutQualification: 5,
              correctedActivities: 3,
              dontSendActivities: 2,
            )),
      ),
      SizedBox(
        height: Get.height < 750 ? 7 : 10,
      ),
    ];
  }
}
