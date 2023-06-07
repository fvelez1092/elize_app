import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/home/widgets/activitie_pending_widget.dart';
import 'package:elize/app/modules/home/widgets/card_generic_widget.dart';
import 'package:elize/app/modules/home/widgets/comunication_widget2.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/refresh_widget.dart';
// import flutter_svg

import 'package:elize/app/routes/app_pages.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

import 'package:elize/app/modules/home/widgets/my_info_widget.dart';
import 'package:elize/app/modules/home/widgets/row_see_more_widget.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (_) => RefreshWidget(
        controller: controller.refreshController,
        onRefresh: controller.onRefreshData,
        child: BodyWidget(
          // crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const MyInfoWidget(),
            SizedBox(
              height: GlobalMemory.to.height < 750 ? 7 : 10,
            ),
            RowSeeMoreWidget(
              title: "Actividades pendientes",
              onPressed: () {
                dashboardController.onItemTapped(dashboardController
                    .modules.modulos
                    .indexOf(dashboardController.modules.modulos
                        .firstWhere((element) =>
                            // id de scool
                            element.id == 22)));
              },
            ),
            SizedBox(
              height: GlobalMemory.to.height < 750 ? 7 : 10,
            ),
            SizedBox(
              height: GlobalMemory.to.height < 750 ? 130 : 150,
              child: Obx(
                () => controller.pendingActivity.isEmpty
                    ? CardGenericWidget(
                        isExpanded: true,
                        child: DontDataWidget(
                          svgDir: 'assets/svgs/bill-receipt.svg',
                          textTitle: "No hay actividades",
                          textSubtitle:
                              "¡Genial!, no tienes actividades pendientes por hacer",
                          height: GlobalMemory.to.height < 750 ? 70 : 80,
                          width: GlobalMemory.to.height < 750 ? 70 : 80,
                        ),
                      )
                    : ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: controller.pendingActivity.length,
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              if (!controller.loadingADrComunications.value) {
                                Get.toNamed(Routes.comunicationDetail,
                                    arguments:
                                        controller.pendingActivity[index]);
                              }
                            },
                            child: CardGenericWidget(
                              margin: const EdgeInsets.only(right: 15),
                              child: ActivitiePendingWidget(
                                activity: controller.pendingActivity[index],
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
                dashboardController.onItemTapped(dashboardController
                    .modules.modulos
                    .indexOf(dashboardController.modules.modulos
                        .firstWhere((element) =>
                            // id de comunicaiones
                            element.id == 20)));
              },
            ),
            SizedBox(
              height: GlobalMemory.to.height < 750 ? 7 : 10,
            ),
            SizedBox(
              height: GlobalMemory.to.height < 750 ? 130 : 150,
              child: Obx(
                () => controller.dontReadComunications.isEmpty
                    ? CardGenericWidget(
                        isExpanded: true,
                        child: DontDataWidget(
                          svgDir: 'assets/svgs/file-folder.svg',
                          textTitle: "No hay comunicaciones no leídas",
                          // textSubtitle:
                          //     "¡Genial!, no tienes actividades pendientes por hacer",
                          height: GlobalMemory.to.height < 750 ? 70 : 80,
                          width: GlobalMemory.to.height < 750 ? 70 : 80,
                        ),
                      )
                    : ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: controller.dontReadComunications.length,
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              if (controller.loadingActivities.value) return;
                              Get.find<ComunicationsController>()
                                  .onTapComunication(
                                      controller.dontReadComunications[index],
                                      fromHome: true);
                            },
                            child: CardGenericWidget(
                              margin: const EdgeInsets.only(right: 15),
                              child: NewComunicationWidget(
                                comunication:
                                    controller.dontReadComunications[index],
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


