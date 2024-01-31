import 'package:elize/app/modules/personal/home-personal/widgets/activity_pending_widget.dart';
import 'package:elize/app/modules/personal/home-personal/widgets/my_info_personal_widget.dart';
import 'package:elize/app/modules/personal/home-personal/widgets/send_activities_widget.dart';
import 'package:elize/app/modules/personal/home-personal/widgets/send_comunications_widget.dart';
import 'package:elize/app/modules/personal/widgets/partial_selected_widget.dart';
import 'package:elize/app/modules/representative/home/widgets/card_generic_widget.dart';
import 'package:elize/app/modules/representative/home/widgets/row_see_more_widget.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/modal_botton_personal.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/home_personal_controller.dart';

class HomePersonalView extends GetView<HomePersonalController> {
  const HomePersonalView({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      // controller: controller.refreshController,
      onRefresh: controller.onRefreshData,
      child: BodyWidget(
        // crossAxisAlignment: CrossAxisAlignment.end,
        children: homePersonal(),
      ),
    );
  }

  List<Widget> homePersonal() {
    return [
      PartialSelectedWidget(
        selectedPartial: controller.partialSelectedTexto,
      ),
      SizedBox(
        height: Get.height < 750 ? 7 : 10,
      ),
      Obx(
        () => MyInfoPersonalWidget(
          loadingTotal: controller.isLoading.value,
          totalActivities: controller.data?.aula.actividadesActivas ?? 0,
          totalComunications: controller.data?.comunicaciones.enviadas ?? 0,
        ),
      ),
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
        child: CardGenericWidget(
            isExpanded: true,
            child: Obx(
              () => SendComunicationWidget(
                percent: controller.data?.comunicaciones.porcentaje ?? 0.0,
                totalRead: controller.data?.comunicaciones.leidas ?? 0,
                totalSend: controller.data?.comunicaciones.enviadas ?? 0,
                loading: controller.isLoading.value,
              ),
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
        child: CardGenericWidget(
            isExpanded: true,
            child: Obx(
              () => SendActivitiesWidget(
                activeActivities: controller.data?.aula.actividadesActivas ?? 0,
                withoutQualification: controller.data?.aula.estudiantesSinCalificar ?? 0,
                correctedActivities: controller.data?.aula.estudiantesConCorreccion ?? 0,
                dontSendActivities: controller.data?.aula.estudiantesSinEntregar ?? 0,
                loading: controller.isLoading.value,
              ),
            )),
      ),
      SizedBox(
        height: Get.height < 750 ? 7 : 10,
      ),
      SizedBox(
        height: Get.height < 750 ? 130 : 150,
        width: double.infinity,
        child: Obx(
          () => (controller.data?.aula.actividades.isEmpty ?? true) && !controller.isLoading.value
              ? DontDataWidget(
                  svgDir: 'assets/svgs/ballot-paper 1.svg',
                  textTitle: "Sin actividades pendientes",
                  textSubtitle: "¡Genial!, no tienes actividades por hacer",
                  height: Get.height < 750 ? 70 : 80,
                  width: Get.height < 750 ? 70 : 80,
                )
              : ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.isLoading.value ? 5 : controller.data!.aula.actividades.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: const EdgeInsets.only(right: 10),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () {
                              if (controller.isLoading.value) return;
                              modalBottomActions(context, controller.data!.aula.actividades[index]);
                            },
                            child: CardGenericWidget(
                              margin: const EdgeInsets.only(right: 15),
                              child: ActivityPendingWidget(
                                activity: controller.isLoading.value ? null : controller.data!.aula.actividades[index],
                                loading: controller.isLoading.value,
                              ),
                            ),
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
      ),
    ];
  }
}
