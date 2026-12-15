import 'package:elize/app/modules/representative/class-activity-detail/controllers/class_activity_detail_controller.dart';
import 'package:elize/app/modules/representative/class-activity-detail/widgets/shade_container_widget.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/file_html_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InfoDeskWidget extends StatelessWidget {
  const InfoDeskWidget({super.key, required this.controller});
  final ClassActivityDetailController controller;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    var style = TextStyle(
        fontSize: Get.height < 700
            ? 12
            : Get.height < 750
                ? 14
                : 16,
        fontWeight: FontWeight.w700,
        color: Get.theme.colorScheme.onPrimary);
    return BodyWidget(children: [
      SizedBox(height: Get.height < 750 ? 10 : 15),
      ContainerSectionWidget(
        children: [
          GestureDetector(
            onTap: () => Get.toNamed(Routes.activityHistory,
                arguments: controller.activitie),
            child: ShadeContainerWidget(
                text: "Ver historial",
                style: TextStyle(
                    color: Get.theme.colorScheme.primary,
                    fontSize: Get.height < 750 ? 10 : 12,
                    fontWeight: FontWeight.w700)),
          ),
          SizedBox(
            height: Get.height < 750 ? 7 : 10,
          ),
          Text("Mi comentario:", style: style),
          SizedBox(
            height: Get.height < 750 ? 7 : 10,
          ),
          controller.activitie.detalleActividad.comentarios &&
                  (controller.activitie.detalleMesaTrabajo.comentario
                          ?.isNotEmpty ??
                      false)
              ? ShadeContainerWidget(
                  text: controller.activitie.detalleMesaTrabajo.comentario!,
                  style: TextStyle(
                      fontSize: Get.height < 750 ? 10 : 12,
                      fontWeight: FontWeight.normal,
                      color: ColorsApp.blue))
              : !controller.activitie.detalleActividad.comentarios
                  ? ShadeContainerWidget(
                      text: "Esta actividad no permite comentarios",
                      style: TextStyle(
                          fontSize: Get.height < 750 ? 10 : 12,
                          fontWeight: FontWeight.normal,
                          color: Get.theme.colorScheme.onSecondary))
                  : const SizedBox(),
          SizedBox(
            height: Get.height < 750 ? 7 : 10,
          ),
          Text("Mis archivos:", style: style),
          SizedBox(
            height: Get.height < 750 ? 7 : 10,
          ),
          // if (controller.activitie.detalleActividad.archivos)
          ...controller.activitie.detalleMesaTrabajo.archivo
              .map((element) => Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: FileHtmlWidget(
                              name: element.nombre, urlFile: element.path),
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
                    ),
                  ))
              ,
          if (!controller.activitie.detalleActividad.archivos) ...[
            ShadeContainerWidget(
                text: "Esta actividad no permite archivos",
                style: TextStyle(
                    fontSize: Get.height < 750 ? 10 : 12,
                    fontWeight: FontWeight.normal,
                    color: Get.theme.colorScheme.onSecondary)),
            SizedBox(
              height: Get.height < 750 ? 7 : 10,
            ),
          ],

          if (controller.activitie.detalleActividad.observacion != null &&
              controller.activitie.detalleActividad.observacion != "") ...[
            Text("Observaciones establecidas:", style: style),
            SizedBox(
              height: Get.height < 750 ? 7 : 10,
            ),
            Text(controller.activitie.detalleActividad.observacion ?? "",
                style: TextStyle(
                    fontSize: Get.height < 750 ? 12 : 14,
                    fontWeight: FontWeight.normal,
                    color: Get.theme.colorScheme.onSecondary)),
          ]
        ],
      ),
    ]);
  }
}
