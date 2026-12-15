import 'package:elize/app/modules/representative/class-activity-detail/widgets/indo_detail_widget.dart';
import 'package:elize/app/modules/representative/class-activity-detail/widgets/info_desk_widget.dart';
import 'package:elize/app/modules/widgets/header_sub_section_widget.dart';
import 'package:elize/app/modules/widgets/elize_surface.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:get/get.dart';

// import 'package:permission_handler/permission_handler.dart';

import '../controllers/class_activity_detail_controller.dart';

class ClassActivityDetailView extends GetView<ClassActivityDetailController> {
  ClassActivityDetailView({
    super.key,
  });

  final indexTab = 0.obs;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(children: [
          HeaderSubSectionWidget(
            onTap: () {
              // showNotification();
              Get.back();
            },
            isFirstActivate: indexTab,
            title: "Detalle de actividad",
            subTitle1: "Detalle",
            subTitle2: "Mesa de trabajo",
          ),
          Expanded(
              child: Obx(() => indexTab.value == 0
                  ? InfoDetailWidget(
                      controller: controller,
                    )
                  : InfoDeskWidget(controller: controller)))
        ]),
      ),
      floatingActionButton: Obx(() => indexTab.value == 1 &&
              controller.activitie.finalizado == false &&
              (controller.activitie.detalleActividad.archivos ||
                  controller.activitie.detalleActividad.comentarios)
          ? myFloatingActionButton(
              files: controller.activitie.detalleActividad.archivos,
              coment: controller.activitie.detalleActividad.comentarios,
            )
          : const SizedBox.shrink()),
    );
  }

  Widget myFloatingActionButton({required bool files, required bool coment}) {
    final scheme = Get.theme.colorScheme;
    final dark = Get.theme.brightness == Brightness.dark;
    final childBackground =
        dark ? scheme.surfaceContainerHigh : const Color(0xFFFFF5E9);
    return SpeedDial(
      // animatedIcon: AnimatedIcons.menu_close,
      icon: Icons.add, // cambiar el icono de hamburguesa
      activeIcon: Icons.close, // cambiar el icono de cerrar
      animatedIconTheme: const IconThemeData(size: 22.0),
      closeManually: false,
      spacing: 15,
      curve: Curves.bounceIn,
      overlayColor: Colors.black,
      overlayOpacity: 0.32,
      onOpen: () {}, //print('OPENING DIAL'),
      onClose: () {}, //print('DIAL CLOSED'),
      tooltip: 'Speed Dial',
      heroTag: 'speed-dial-hero-tag',
      backgroundColor: Get.theme.colorScheme.primary,
      foregroundColor: scheme.onPrimary,
      elevation: 8.0,
      // childPadding: const EdgeInsets.all(0),
      // shape: const CircleBorder(),
      children: [
        if (coment)
          SpeedDialChild(
            child: Icon(Icons.comment, size: 20, color: scheme.onSurface),
            backgroundColor: childBackground,
            labelWidget: Container(
              margin: const EdgeInsets.only(right: 15),
              child: ElizeGlass(
                blur: true,
                highContrast: true,
                radius: 12,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Text(
                  'Agregar comentario',
                  style: TextStyle(
                      fontSize: 15.0,
                      color: scheme.onSurface,
                      fontWeight: FontWeight.w600),
                ),
              ),
            ),
            onTap: () => Get.toNamed(Routes.addFiles, arguments: {
              "isFile": false,
              "activitie": controller.activitie
            }),
          ),
        if (files)
          SpeedDialChild(
            child: Transform.rotate(
              angle: 90 * 3.1416 / 180,
              child: Icon(Icons.attach_file, size: 20, color: scheme.onSurface),
            ),
            backgroundColor: childBackground,
            labelWidget: Container(
              margin: const EdgeInsets.only(right: 15),
              child: ElizeGlass(
                blur: true,
                highContrast: true,
                radius: 12,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Text(
                  'Actualizar archivos',
                  style: TextStyle(
                      fontSize: 15.0,
                      color: scheme.onSurface,
                      fontWeight: FontWeight.w600),
                ),
              ),
            ),
            // remove padding
            // labelBackgroundColor: Colors.transparent,

            onTap: () => Get.toNamed(
              Routes.addFiles,
              arguments: {
                "isFile": true,
                "activitie": controller.activitie,
                "files": controller.activitie.detalleMesaTrabajo.archivo
              },
            ),
          ),
      ],
      child: const Icon(Icons.add),
    );
  }
}
