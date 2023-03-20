import 'package:elize_app/app/data/models/activitie_response_model.dart';
import 'package:elize_app/app/modules/room-class/controllers/room_class_controller.dart';
import 'package:elize_app/app/modules/widgets/body_widget.dart';
import 'package:elize_app/app/modules/widgets/container_section_widget.dart';
import 'package:elize_app/app/modules/widgets/header_sub_section_widget.dart';
import 'package:elize_app/app/themes/light_theme.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../controllers/class_activity_detail_controller.dart';

class ClassActivityDetailView extends GetView<ClassActivityDetailController> {
  ClassActivityDetailView({
    super.key,
  });

  final isActivities = true.obs;
  final isActive = true.obs;

  final String subject = "Analisis Matematico 1";
  final String name = "Martin Luther king";
  final String period = "Primer quimestre -1p";
  final String course = "Octavo - a [matutino] basica superior";
  final String nameActivity = "Act/part. en clases";
  final String titleActivity = "resolver ejercisios de algebra en clases";
  final String descriptionActivity =
      "Realizar los ejercisios de la pagina 3 y 4 dek algebra y debe subir la tarea en archivo pdf";
  final String dateActivity = "lunes 22 de enero del 2022";
  final String timeActivity = "finaliza en 2 dias";

  late Activitie activitie;

  @override
  Widget build(BuildContext context) {
    activitie = ModalRoute.of(context)!.settings.arguments as Activitie;
    return Column(children: [
      HeaderSubSectionWidget(
        onTap: () {
          Get.find<RoomClassController>().navigatorKey.currentState!.pop();
        },
        isFirstActivate: isActivities,
        title: "Detalle de actividad",
        subTitle1: "Detalles",
        subTitle2: "Mesa de trabajo",
      ),
      Obx(() => isActivities.value ? _infoDetail() : _infoDesk())
    ]);
  }

  Widget _infoDetail() {
    return BodyWidget(children: [
      const SizedBox(height: 15),
      ContainerSectionWidget(children: [
        Text(
          activitie.detalle.clase,
          style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: ColorsApp.textAppBarSection),
        ),
        const SizedBox(height: 3),
        Text(
          activitie.detalle.docente,
          style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: ColorsApp.textAppBarSection),
        ),
        const SizedBox(height: 2),
        Text(
          activitie.detalle.parcial,
          style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: ColorsApp.titleDrawer),
        ),
        const SizedBox(height: 2),
        Text(
          activitie.detalle.cursoParalelo,
          style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: ColorsApp.titleDrawer),
        ),
        const SizedBox(height: 3),
        const Divider(
          color: ColorsApp.titleDrawer,
          thickness: 1,
        ),
        const SizedBox(height: 3),
        Row(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                  color:
                      // CONVERT '#696554' TO COLOR
                      Color(
                    int.parse(
                          activitie.detalle.color.replaceAll('#', ''),
                          radix: 16,
                        ) +
                        0xFF000000,
                  ),
                  borderRadius: BorderRadius.circular(10)),
            ),
            const SizedBox(width: 4),
            Text(
              activitie.detalle.parametroCalificacion,
              style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: ColorsApp.textAppBarSection),
            ),
          ],
        ),
        const SizedBox(height: 10),
        _subContainer(),
      ]),
    ]);
  }

  Widget _subContainer() {
    const TextStyle style = TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: ColorsApp.titleDrawer);
    const TextStyle style2 = TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: ColorsApp.textAppBarSection);
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.onBackground,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Título", style: style2),
            Text("${activitie.detalle.nombre} (${activitie.detalle.alias})",
                style: style),
            const SizedBox(height: 5),
            const Text("Descripción", style: style2),
            Text(activitie.detalle.instrucciones, style: style),
            const SizedBox(height: 5),
            const Text("Fecha de entrega", style: style2),
            Text(
                DateFormat('dd/MM/yyyy')
                    .format(activitie.fechaEntrega.fechaEntrega),
                style: style),
            Text(timeActivity,
                style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    fontStyle: FontStyle.italic,
                    color: Get.theme.colorScheme.primary)),
            const SizedBox(height: 5),
            const Text("Archivo adjunto", style: style2),
            const SizedBox(height: 3),
            Container(
              // width: double.infinity,
              // height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 2),
              decoration: BoxDecoration(
                  color: Get.theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(25)),
              child: const Text(
                "archivo.pdf",
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: ColorsApp.titleDrawer),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _infoDesk() {
    const style = TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: ColorsApp.textAppBarSection);
    return BodyWidget(children: [
      const SizedBox(height: 15),
      ContainerSectionWidget(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("ACTIVIDAD", style: style),
              const SizedBox(width: 4),
              shadeContainer("Ver historial"),
            ],
          ),
          const SizedBox(height: 10),
          const Text("Mis archivos", style: style),
          const SizedBox(height: 10),
          shadeContainer("trabajo de investigacion.pdf".toUpperCase(),
              style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: ColorsApp.titleDrawer)),
          const SizedBox(height: 10),
          const Text("Observaciones establecidas:", style: style),
          const SizedBox(height: 10),
        ],
      ),
    ]);
  }

  Container shadeContainer(String text, {TextStyle? style}) {
    return Container(
        // width: 10,
        // height: 10,
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 3),
        decoration: BoxDecoration(
            color: Get.theme.colorScheme.onBackground,
            borderRadius: BorderRadius.circular(25)),
        child: Text(
          text,
          style: style ??
              const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: ColorsApp.titleDrawer),
        ));
  }
}
