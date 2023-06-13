import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/modules/class-activity-detail/controllers/class_activity_detail_controller.dart';
import 'package:elize/app/modules/class-activity-detail/widgets/shade_container_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InfoDeskWidget extends StatelessWidget {
  const InfoDeskWidget({super.key, required this.controller});
  final ClassActivityDetailController controller;

  @override
  Widget build(BuildContext context) {
    var style = TextStyle(
        fontSize: GlobalMemory.to.height < 750 ? 14 : 16,
        fontWeight: FontWeight.w700,
        color: Get.theme.colorScheme.onPrimary);
    return BodyWidget(children: [
      const SizedBox(height: 15),
      ContainerSectionWidget(
        children: [
          GestureDetector(
            onTap: () => Get.toNamed(Routes.activityHistory,
                arguments: controller.activitie),
            child: ShadeContainerWidget(
                text: "Ver historial",
                style: TextStyle(
                    color: Get.theme.colorScheme.primary,
                    fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
                    fontWeight: FontWeight.w700)),
          ),
          const SizedBox(height: 10),
          Text("Mi comentario:", style: style),
          const SizedBox(height: 10),
          controller.activitie.detalleActividad.comentarios &&
                  (controller.activitie.detalleMesaTrabajo.comentario
                          ?.isNotEmpty ??
                      false)
              ? ShadeContainerWidget(
                  text: controller.activitie.detalleMesaTrabajo.comentario!,
                  style: TextStyle(
                      fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
                      fontWeight: FontWeight.normal,
                      color: ColorsApp.blue))
              : !controller.activitie.detalleActividad.comentarios
                  ? ShadeContainerWidget(
                      text: "Esta actividad no permite comentarios",
                      style: TextStyle(
                          fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
                          fontWeight: FontWeight.normal,
                          color: Get.theme.colorScheme.onSecondary))
                  : const SizedBox(),
          const SizedBox(height: 10),
          Text("Mis archivos:", style: style),
          const SizedBox(height: 10),
          // if (controller.activitie.detalleActividad.archivos)
          ...controller.activitie.detalleMesaTrabajo.archivo
              .map((element) => Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: GestureDetector(
                        onTap: () async {
                          try {
                            final conecction = ConnectionSubscriptionController
                                .to.status.value;
                            if (conecction == ConnecctionStatus.offline) {
                              showSnackBar('¡No tienes conexión a internet!',
                                  type: TypeSnackBar.warning);
                              // refreshController.refreshCompleted();
                              return;
                            }
                            downloadFile(element.path, element.nombre);
                          } catch (e) {
                            if (kDebugMode) {
                              print(e);
                            }
                            showSnackBar(unexpectedError,
                                type: TypeSnackBar.error);
                          }
                        },
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: ShadeContainerWidget(
                                text: element.nombre,
                                correction: element.correccion != null &&
                                    element.correccion != 0,
                                style: TextStyle(
                                    fontSize:
                                        GlobalMemory.to.height < 750 ? 10 : 12,
                                    fontWeight: FontWeight.normal,
                                    color: element.correccion != null &&
                                            element.correccion != 0
                                        ? Get.theme.colorScheme.surface
                                        : ColorsApp.blue),
                              ),
                            ),
                            const SizedBox(width: 10),
                            if (element.correccion != null &&
                                element.correccion != 0 &&
                                element.comentario != null &&
                                element.comentario != "")
                              IconButton(
                                onPressed: () => showModal(
                                  "Comentario",
                                  element.comentario!,
                                  styleTilte: const TextStyle(
                                    fontSize: 25,
                                    fontWeight: FontWeight.w700,
                                  ),
                                  styleMessage: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                                icon: const Icon(Icons.info_outline),
                                // Icons.info_outline,
                              )
                          ],
                        )),
                  ))
              .toList(),
          if (!controller.activitie.detalleActividad.archivos)
            ShadeContainerWidget(
                text: "Esta actividad no permite archivos",
                style: TextStyle(
                    fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
                    fontWeight: FontWeight.normal,
                    color: Get.theme.colorScheme.onSecondary)),
          const SizedBox(height: 10),
          Text("Observaciones establecidas:", style: style),
          const SizedBox(height: 10),
          Text(controller.activitie.detalleActividad.observacion ?? "",
              style: TextStyle(
                  fontSize: GlobalMemory.to.height < 750 ? 12 : 14,
                  fontWeight: FontWeight.normal,
                  color: Get.theme.colorScheme.onSecondary)),
        ],
      ),
    ]);
  }
}
