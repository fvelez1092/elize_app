import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/personal/home-personal/widgets/activity_pending_widget.dart';
import 'package:elize/app/modules/personal/home-personal/widgets/my_info_personal_widget.dart';
import 'package:elize/app/modules/personal/home-personal/widgets/send_activities_widget.dart';
import 'package:elize/app/modules/personal/home-personal/widgets/send_comunications_widget.dart';
import 'package:elize/app/modules/widgets/card_generic_widget.dart';
import 'package:elize/app/modules/widgets/row_see_more_widget.dart';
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
      Obx(
        () => MyInfoPersonalWidget(
          loadingTotal: controller.isLoading.value,
          totalActivities: controller.data?.aula.actividadesActivas ?? 0,
          // totalComunications: controller.data?.comunicaciones.enviadas ?? 0,
          selectedPartial: controller.partialSelectedTexto,
          loadingActivePartial: controller.isLoadingDP,
          isHome: true,
        ),
      ),
      SizedBox(
        height: GlobalMemory.to.padding.right,
      ),
      RowSeeMoreWidget(title: "Comunicaciones enviadas", onPressed: () {}),
      SizedBox(
        height: GlobalMemory.to.padding.right,
      ),
      Row(
        children: [
          Expanded(
            child: CardGenericWidget(
              isExpanded: true,
              child: Obx(
                () => SendComunicationWidget(
                    percent: controller
                            .data?.comunicaciones.representanttes?.porcentaje ??
                        0.0,
                    totalRead: controller
                            .data?.comunicaciones.representanttes?.leidas ??
                        0,
                    totalSend: controller
                            .data?.comunicaciones.representanttes?.enviadas ??
                        0,
                    loading: controller.isLoading.value,
                    text: "Representantes"),
              ),
            ),
          ),
          SizedBox(
            width: GlobalMemory.to.padding.right,
          ),
          Expanded(
            child: CardGenericWidget(
              isExpanded: true,
              child: Obx(
                () => SendComunicationWidget(
                    percent:
                        controller.data?.comunicaciones.personal?.porcentaje ??
                            0.0,
                    totalRead:
                        controller.data?.comunicaciones.personal?.leidas ?? 0,
                    totalSend:
                        controller.data?.comunicaciones.personal?.enviadas ?? 0,
                    loading: controller.isLoading.value,
                    text: "Personal"),
              ),
            ),
          ),
        ],
      ),
      SizedBox(
        height: GlobalMemory.to.padding.right,
      ),
      RowSeeMoreWidget(title: "Aula de clases", onPressed: () {}),
      SizedBox(
        height: GlobalMemory.to.padding.right,
      ),
      CardGenericWidget(
          isExpanded: true,
          child: Obx(
            () => SendActivitiesWidget(
              activeActivities: controller.data?.aula.actividadesActivas ?? 0,
              // withoutQualification: controller.data?.aula.estudiantesSinCalificar ?? 0,
              // correctedActivities: controller.data?.aula.estudiantesConCorreccion ?? 0,
              // dontSendActivities: controller.data?.aula.estudiantesSinEntregar ?? 0,
              allActivities: controller.data?.aula.tareas ?? 0,
              incidents: controller.data?.aula.incidencias ?? 0,
              justifications: controller.data?.aula.justificaciones ?? 0,
              resources: controller.data?.aula.recursos ?? 0,
              loading: controller.isLoading.value,
            ),
          )),
      SizedBox(
        height: GlobalMemory.to.padding.right,
      ),
      SizedBox(
        height: 160,
        width: double.infinity,
        child: Obx(
          () => (controller.data?.aula.actividades.isEmpty ?? true) &&
                  !controller.isLoading.value
              ? DontDataWidget(
                  svgDir: 'assets/svgs/ballot-paper 1.svg',
                  textTitle: "Sin actividades pendientes",
                  textSubtitle: "¡Genial!, no tienes actividades por revisar",
                  height: Get.height < 750 ? 70 : 80,
                  width: Get.height < 750 ? 70 : 80,
                )
              : ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.isLoading.value
                      ? 5
                      : controller.data!.aula.actividades.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: const EdgeInsets.only(right: 15),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            splashColor: Colors.transparent,
                            onTap: () {
                              if (controller.isLoading.value) return;
                              modalBottomActions(context,
                                  controller.data!.aula.actividades[index]);
                            },
                            child: CardGenericWidget(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 14),
                              child: ActivityPendingWidget(
                                activity: controller.isLoading.value
                                    ? null
                                    : controller.data!.aula.actividades[index],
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
