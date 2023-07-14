import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/home/controllers/home_controller.dart';
import 'package:elize/app/modules/home/widgets/activitie_pending_widget.dart';
import 'package:elize/app/modules/home/widgets/card_generic_widget.dart';
import 'package:elize/app/modules/home/widgets/comunication_widget2.dart';
import 'package:elize/app/modules/home/widgets/my_info_widget.dart';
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
          children: [
            MyInfoWidget(),
            SizedBox(
              height: GlobalMemory.to.height < 750 ? 7 : 10,
            ),
            RowSeeMoreWidget(
              title: "Actividades pendientes",
              onPressed: () {
                // ir a actividades pendientes 22
                dashboardController.onItemTapped(dashboardController.modules.modulos
                    .indexOf(dashboardController.modules.modulos.firstWhere((element) =>
                        // url de aula virtual
                        element.url == "aula_virtual")));
              },
            ),
            SizedBox(
              height: GlobalMemory.to.height < 750 ? 7 : 10,
            ),
            SizedBox(
              height: GlobalMemory.to.height < 750 ? 130 : 150,
              child: Obx(
                () => controller.pendingActivity.isEmpty && !controller.loadingActivities.value
                    ? DontDataWidget(
                        svgDir: 'assets/svgs/ballot-paper 1.svg',
                        textTitle: "No hay actividades",
                        textSubtitle: "¡Genial!, no tienes actividades pendientes por hacer",
                        height: GlobalMemory.to.height < 750 ? 70 : 80,
                        width: GlobalMemory.to.height < 750 ? 70 : 80,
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
              height: GlobalMemory.to.height < 750 ? 7 : 10,
            ),
            RowSeeMoreWidget(
              title: "Comunicaciones no leídas",
              onPressed: () {
                // ir a comunicaciones 20
                dashboardController.onItemTapped(dashboardController.modules.modulos
                    .indexOf(dashboardController.modules.modulos.firstWhere((element) =>
                        // url de comunicaiones
                        element.url == "mis_comunicaciones")));
              },
            ),
            SizedBox(
              height: GlobalMemory.to.height < 750 ? 7 : 10,
            ),
            SizedBox(
              height: GlobalMemory.to.height < 750 ? 130 : 150,
              child: Obx(
                () => controller.dontReadComunications.isEmpty && !controller.loadingADrComunications.value
                    ? DontDataWidget(
                        svgDir: 'assets/svgs/si-comunication.svg',
                        textTitle: "No hay comunicaciones no leídas",
                        textSubtitle: "¡Genial!, no tienes comunicaciones por leer",
                        height: GlobalMemory.to.height < 750 ? 70 : 80,
                        width: GlobalMemory.to.height < 750 ? 70 : 80,
                      )
                    : ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount:
                            controller.loadingADrComunications.value ? 5 : controller.dontReadComunications.length,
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
                                comunication: controller.loadingADrComunications.value
                                    ? null
                                    : controller.dontReadComunications[index],
                                loafing: controller.loadingADrComunications.value,
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ),
            SizedBox(
              height: GlobalMemory.to.height < 750 ? 7 : 10,
            ),
          ],
        ),
      ),
    );
  }
}
