import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/class-activity-detail/widgets/shade_container_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/themes/dark_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../controllers/justification_detail_controller.dart';

class JustificationDetailView extends GetView<JustificationDetailController> {
  JustificationDetailView({super.key});

  final date = DateTime.now();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Get.theme.colorScheme.background,
        body: Column(children: [
          MyAppBarWidget(
            onPressedBack: () => Get.back(),
            text: "Comunicación",
            showChangeRepresentative: false,
          ),
          // const SizedBox(height: 10),
          Expanded(
            child: containerMain(),
          ),
        ]),
      ),
    );
  }

  BodyWidget containerMain() {
    return BodyWidget(children: [
      ContainerSectionWidget(
        padding: EdgeInsets.symmetric(
          horizontal: GlobalMemory.to.padding.left,
          vertical: GlobalMemory.to.padding.left,
        ),
        children: [
          ShadeContainerWidget(
            text: "Aprobado",
            style:
                TextStyle(fontSize: Get.height < 750 ? 12 : 14, fontWeight: FontWeight.w600, color: ColorsApp.success),
          ),
          SizedBox(
            height: Get.height < 750 ? 15 : 17,
          ),
          Text(
            "Justificación por clase",
            style: TextStyle(
              fontSize: Get.height < 750 ? 17 : 20,
              color: Get.theme.colorScheme.primaryContainer,
              fontWeight: FontWeight.w600,
              // letterSpacing: 1,
            ),
          ),
          SizedBox(
            height: Get.height < 750 ? 3 : 4,
          ),
          Text(
            "Enviada el ${mapDays[date.weekday]!.toLowerCase()} ${date.day} de ${mapMonths[date.month]} del ${date.year}, ${DateFormat("HH:mm ").format(date)} ",
            style: TextStyle(
              fontSize: Get.height < 750 ? 10 : 12,
              // letterSpacing: 1,
              color: ColorsApp.titleDrawer,
              fontWeight: FontWeight.w400,
            ),
          ),

          // Divider(
          //   color: Get.theme.colorScheme.onSurface,
          //   thickness: 1,
          // ),
          SizedBox(
            height: Get.height < 750 ? 15 : 17,
          ),

          subContainer(),
        ],
      ),
    ]);
  }

  Widget subContainer() {
    return Container(
      width: Get.width,
      padding: EdgeInsets.symmetric(
        horizontal: GlobalMemory.to.padding.left,
        vertical: GlobalMemory.to.padding.left,
      ),
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.background,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Fecha de revisión:",
            style: TextStyle(
              fontSize: Get.height < 750 ? 12 : 14,
              // letterSpacing: 1,
              color: Get.theme.colorScheme.primaryContainer,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(
            height: Get.height < 750 ? 2 : 3,
          ),
          Text(
            "${mapDays[date.weekday]!.toLowerCase()} ${date.day} de ${mapMonths[date.month]} del ${date.year}, ${DateFormat("HH:mm ").format(date)} ",
            style: TextStyle(
              fontSize: Get.height < 750 ? 12 : 14,
              // letterSpacing: 1,
              color: ColorsApp.titleDrawer,
              // fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(
            height: Get.height < 750 ? 7 : 10,
          ),
          Text(
            "Clases:",
            style: TextStyle(
              fontSize: Get.height < 750 ? 12 : 14,
              // letterSpacing: 1,
              color: Get.theme.colorScheme.primaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(
            height: Get.height < 750 ? 2 : 3,
          ),
          Text(
            "Justificación médica",
            style: TextStyle(
              fontSize: Get.height < 750 ? 12 : 14,
              // letterSpacing: 1,
              color: ColorsApp.titleDrawer,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(
            height: Get.height < 750 ? 2 : 3,
          ),
          ShadeContainerWidget(
              text: "Álgebra",
              color: ColorsApp.titles2,
              style: TextStyle(
                fontSize: Get.height < 750 ? 10 : 12,
                // letterSpacing: 1,
                color: ColorsApp.lightGrey,
                fontWeight: FontWeight.w500,
              )),
          SizedBox(
            height: Get.height < 750 ? 7 : 10,
          ),
          Text(
            "Descripción:",
            style: TextStyle(
              fontSize: Get.height < 750 ? 12 : 14,
              // letterSpacing: 1,
              color: Get.theme.colorScheme.primaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(
            height: Get.height < 750 ? 2 : 3,
          ),
          Text(
            "Realizar los ejercicios de la página 3 y 4 del álgebra y debe subir la tarea en archivo PDF.",
            style: TextStyle(
              fontSize: Get.height < 750 ? 12 : 14,
              // letterSpacing: 1,
              color: ColorsApp.titleDrawer,
              // fontWeight: FontWeight.w600,
            ),
            // textAlign: TextAlign.justify,
          ),
          SizedBox(
            height: Get.height < 750 ? 7 : 10,
          ),
          Text(
            "Archivos adjuntos:",
            style: TextStyle(
              fontSize: Get.height < 750 ? 12 : 14,
              // letterSpacing: 1,
              color: Get.theme.colorScheme.primaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(
            height: Get.height < 750 ? 7 : 10,
          ),
          Wrap(
            spacing: 10,
            children: controller.files
                .map((element) =>
                    // FileHtmlWidget(
                    //   name: element.nombre,
                    //   urlFile: element.path,
                    //   margin: const EdgeInsets.only(bottom: 10),
                    //   isDark: false,
                    // ),
                    ShadeContainerWidget(
                        text: element,
                        color: Get.theme.colorScheme.surface,
                        style: TextStyle(
                          fontSize: Get.height < 750 ? 10 : 12,
                          // letterSpacing: 1,
                          color: ColorsApp.blue,
                          fontWeight: FontWeight.w500,
                        )))
                .toList(),
          )
        ],
      ),
    );
  }
}
