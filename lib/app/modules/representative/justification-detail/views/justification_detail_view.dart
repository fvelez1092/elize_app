import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/representative/class-activity-detail/widgets/shade_container_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/file_html_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/themes/dark_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../controllers/justification_detail_controller.dart';

class JustificationDetailView extends GetView<JustificationDetailController> {
  const JustificationDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(children: [
          MyAppBarWidget(
            onPressedBack: () => Get.back(),
            text: "Detalle de la justificación",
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
            text: controller.justi.estadojustificacion,
            borderRadios: BorderRadius.circular(100),
            style: TextStyle(
              fontSize: Get.height < 750 ? 12 : 14,
              fontWeight: FontWeight.w600,
              color: controller.justi.idestadojustificacion == 2
                  ? ColorsApp.success
                  : controller.justi.idestadojustificacion == 3
                      ? ColorsApp.red
                      : Get.theme.colorScheme.onPrimary,
            ),
          ),
          SizedBox(
            height: Get.height < 750 ? 12 : 15,
          ),
          Text(
            controller.justi.idtipojustificacion != justyClase
                ? "Justificación por día"
                : "Justificación por clase",
            style: TextStyle(
              fontSize: Get.height < 750 ? 17 : 20,
              color: Get.theme.colorScheme.primaryContainer,
              fontWeight: FontWeight.w600,
              // letterSpacing: 1,
            ),
          ),
          SizedBox(
            height: Get.height < 750 ? 7 : 10,
          ),
          Text(
            controller.justi.parcial,
            style: TextStyle(
                fontSize: Get.height < 750 ? 11 : 12,
                fontWeight: FontWeight.w700,
                color: Get.theme.colorScheme.onPrimary),
          ),
          SizedBox(
            height: Get.height < 750 ? 7 : 10,
          ),
          Text(
            "${mapDays[controller.justi.fechainicio.weekday]!} ${controller.justi.fechainicio.day} de ${mapMonths[controller.justi.fechainicio.month]} del ${controller.justi.fechainicio.year}, ${DateFormat("HH:mm:ss ").format(controller.justi.fechainicio)} ",
            style: TextStyle(
              fontSize: Get.height < 750 ? 10 : 12,
              // letterSpacing: 1,
              color: Get.theme.colorScheme.onSecondary,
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
        color: Get.theme.colorScheme.inverseSurface,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (controller.justi.fechaRevision != null)
            Text(
              "Fecha de revisión:",
              style: TextStyle(
                fontSize: Get.height < 750 ? 12 : 14,
                // letterSpacing: 1,
                color: Get.theme.colorScheme.primaryContainer,
                fontWeight: FontWeight.w600,
              ),
            ),
          if (controller.justi.fechaRevision != null)
            SizedBox(
              height: Get.height < 750 ? 5 : 7,
            ),
          if (controller.justi.fechaRevision != null)
            Text(
              "${mapDays[controller.justi.fechaRevision!.weekday]!.toLowerCase()} ${controller.justi.fechaRevision!.day} de ${mapMonths[controller.justi.fechaRevision!.month]} del ${controller.justi.fechaRevision!.year}, ${DateFormat("HH:mm:ss").format(controller.justi.fechaRevision!)} ",
              style: TextStyle(
                fontSize: Get.height < 750 ? 12 : 14,
                // letterSpacing: 1,
                color: Get.theme.colorScheme.onSurface,
                // fontWeight: FontWeight.w600,
              ),
            ),
          if (controller.justi.fechaRevision != null)
            SizedBox(
              height: Get.height < 750 ? 7 : 10,
            ),
          if (controller.justi.idtipojustificacion == justyClase)
            Text(
              "Clases:",
              style: TextStyle(
                fontSize: Get.height < 750 ? 12 : 14,
                // letterSpacing: 1,
                color: Get.theme.colorScheme.primaryContainer,
                fontWeight: FontWeight.w700,
              ),
            ),
          if (controller.justi.idtipojustificacion == justyClase)
            SizedBox(
              height: Get.height < 750 ? 5 : 7,
            ),
          if (controller.justi.idtipojustificacion == justyClase)
            Wrap(
                spacing: 10,
                runSpacing: 10,
                children: controller.justi.clases
                    .map(
                      (element) => ShadeContainerWidget(
                          text: element.asignatura,
                          color: Get.theme.colorScheme.onSecondary,
                          borderRadios: BorderRadius.circular(100),
                          style: TextStyle(
                            fontSize: Get.height < 750 ? 10 : 12,
                            // letterSpacing: 1,
                            color: ColorsApp.lightGrey,
                            fontWeight: FontWeight.w600,
                          )),
                    )
                    .toList()),
          if (controller.justi.idtipojustificacion == justyClase)
            SizedBox(
              height: Get.height < 750 ? 12 : 15,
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
            height: Get.height < 750 ? 5 : 7,
          ),
          Text(
            controller.justi.descripcion,
            style: TextStyle(
              fontSize: Get.height < 750 ? 12 : 14,
              // letterSpacing: 1,
              color: Get.theme.colorScheme.onSurface,
              // fontWeight: FontWeight.w600,
            ),
            // textAlign: TextAlign.justify,
          ),
          SizedBox(
            height: Get.height < 750 ? 12 : 15,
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
            children: controller.justi.archivo
                .map((element) => FileHtmlWidget(
                          name: element.nombre,
                          urlFile: element.path,
                          margin: EdgeInsets.only(
                            bottom: Get.height < 750 ? 7 : 10,
                          ),
                          isDark: Get.isDarkMode,
                        )
                    // ShadeContainerWidget(
                    //     text: element.nombre,
                    //     color: Get.theme.colorScheme.surface,
                    //     style: TextStyle(
                    //       fontSize: Get.height < 750 ? 10 : 12,
                    //       // letterSpacing: 1,
                    //       color: ColorsApp.blue,
                    //       fontWeight: FontWeight.w500,
                    //     )),
                    )
                .toList(),
          ),
          // if (controller.justi.observaciones != null)
          //   SizedBox(
          //     height: Get.height < 750 ? 7 : 10,
          //   ),
          if (controller.justi.observaciones != null)
            Text(
              "Observaciones:",
              style: TextStyle(
                fontSize: Get.height < 750 ? 12 : 14,
                // letterSpacing: 1,
                color: Get.theme.colorScheme.primaryContainer,
                fontWeight: FontWeight.w600,
              ),
            ),
          if (controller.justi.observaciones != null)
            SizedBox(
              height: Get.height < 750 ? 5 : 7,
            ),
          if (controller.justi.observaciones != null)
            Text(
              controller.justi.observaciones!,
              style: TextStyle(
                fontSize: Get.height < 750 ? 12 : 14,
                // letterSpacing: 1,
                color: Get.theme.colorScheme.onSurface,
                // fontWeight: FontWeight.w600,
              ),
            ),
        ],
      ),
    );
  }
}
