import 'package:elize/app/modules/representative/class-activity-detail/widgets/indo_detail_widget.dart';
import 'package:elize/app/modules/representative/class-activity-detail/widgets/info_desk_widget.dart';
import 'package:elize/app/modules/widgets/header_sub_section_widget.dart';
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
    return SafeArea(
      child: Scaffold(
          backgroundColor: Get.theme.colorScheme.inverseSurface,
          body: Column(children: [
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
          floatingActionButton:
               Obx(() => indexTab.value == 1 &&
                      controller.activitie.finalizado == false &&
                      (controller.activitie.detalleActividad.archivos || controller.activitie.detalleActividad.comentarios)
                  ?
              myFloatingActionButton(
            files: controller.activitie.detalleActividad.archivos,
            coment: controller.activitie.detalleActividad.comentarios,
          )
          : const SizedBox.shrink()),
          ),
    );
  }

  Widget myFloatingActionButton({required bool files, required bool coment}) {
    return SpeedDial(
      // animatedIcon: AnimatedIcons.menu_close,
      icon: Icons.add, // cambiar el icono de hamburguesa
      activeIcon: Icons.close, // cambiar el icono de cerrar
      animatedIconTheme: const IconThemeData(size: 22.0),
      closeManually: false,
      spacing: 15,
      curve: Curves.bounceIn,
      overlayColor: Colors.white,
      overlayOpacity: 0.53,
      onOpen: () {}, //print('OPENING DIAL'),
      onClose: () {}, //print('DIAL CLOSED'),
      tooltip: 'Speed Dial',
      heroTag: 'speed-dial-hero-tag',
      backgroundColor: Get.theme.colorScheme.primary,
      foregroundColor: Colors.white,
      elevation: 8.0,
      // childPadding: const EdgeInsets.all(0),
      // shape: const CircleBorder(),
      children: [
        if (coment)
          SpeedDialChild(
            child: const Icon(Icons.comment, size: 20),
            backgroundColor: Get.theme.colorScheme.onInverseSurface,
            labelWidget: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              margin: const EdgeInsets.only(right: 15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Get.theme.colorScheme.inverseSurface,
              ),
              child: const Text(
                'Agregar comentario',
                style: TextStyle(fontSize: 15.0),
              ),
            ),
            onTap: () => Get.toNamed(Routes.addFiles, arguments: {"isFile": false, "activitie": controller.activitie}),
          ),
        if (files)
          SpeedDialChild(
            child: Transform.rotate(
              angle: 90 * 3.1416 / 180,
              child: const Icon(Icons.attach_file, size: 20),
            ),
            backgroundColor: Get.theme.colorScheme.onInverseSurface,
            labelWidget: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              margin: const EdgeInsets.only(right: 15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Get.theme.colorScheme.inverseSurface,
              ),
              child: const Text(
                'Actualizar archivos',
                style: TextStyle(fontSize: 15.0),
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
