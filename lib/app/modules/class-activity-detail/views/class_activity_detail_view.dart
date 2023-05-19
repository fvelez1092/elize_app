import 'package:elize/app/data/helper.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/header_sub_section_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';

import 'package:get/get.dart';
import 'package:intl/intl.dart';
// ignore: depend_on_referenced_packages
import 'package:path_provider/path_provider.dart';
// import 'package:permission_handler/permission_handler.dart';

import '../controllers/class_activity_detail_controller.dart';

class ClassActivityDetailView extends GetView<ClassActivityDetailController> {
  ClassActivityDetailView({
    super.key,
  });

  final isActivities = true.obs;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(children: [
          HeaderSubSectionWidget(
            onTap: () {
              // showNotification();
              Get.back();
            },
            isFirstActivate: isActivities,
            title: "Detalle de actividad",
            subTitle1: "Detalles",
            subTitle2: "Mesa de trabajo",
          ),
          Expanded(
              child:
                  Obx(() => isActivities.value ? _infoDetail() : _infoDesk()))
        ]),
        floatingActionButton: Obx(() => !isActivities.value &&
                controller.activitie.aulaVirtual.botonTrabajar
            ? myFloatingActionButton(
                files: controller.activitie.detalle.archivos,
                coment: controller.activitie.detalle.comentarios,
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
            backgroundColor: Get.theme.colorScheme.onBackground,
            labelWidget: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              margin: const EdgeInsets.only(right: 15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Get.theme.colorScheme.background,
              ),
              child: const Text(
                'Agregar comentario',
                style: TextStyle(fontSize: 15.0),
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
              child: const Icon(Icons.attach_file, size: 20),
            ),
            backgroundColor: Get.theme.colorScheme.onBackground,
            labelWidget: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              margin: const EdgeInsets.only(right: 15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Get.theme.colorScheme.background,
              ),
              child: const Text(
                'Agregar archivos',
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
                "files": controller.activitie.detalle.archivo
              },
            ),
          ),
      ],
      child: const Icon(Icons.add),
    );
  }

  Widget _infoDetail() {
    return BodyWidget(children: [
      const SizedBox(height: 15),
      ContainerSectionWidget(children: [
        Text(
          controller.activitie.detalle.clase,
          style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: ColorsApp.textAppBarSection),
        ),
        const SizedBox(height: 3),
        Text(
          controller.activitie.detalle.docente,
          style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: ColorsApp.textAppBarSection),
        ),
        const SizedBox(height: 2),
        Text(
          controller.activitie.detalle.parcial,
          style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: ColorsApp.titleDrawer),
        ),
        const SizedBox(height: 2),
        Text(
          controller.activitie.detalle.cursoParalelo,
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
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 10,
              height: 10,
              // padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                  color:
                      // CONVERT '#696554' TO COLOR
                      Color(
                    int.parse(
                          controller.activitie.detalle.color
                              .replaceAll('#', ''),
                          radix: 16,
                        ) +
                        0xFF000000,
                  ),
                  borderRadius: BorderRadius.circular(10)),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                controller.activitie.detalle.parametroCalificacion,
                style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: ColorsApp.textAppBarSection),
                // maxLines: 1,
                // overflow: TextOverflow.fade,
                // softWrap: false,
              ),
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
            const SizedBox(height: 2),
            Text(
                "${controller.activitie.detalle.nombre} (${controller.activitie.detalle.alias})",
                style: style),
            const SizedBox(height: 5),
            const Text("Descripción", style: style2),
            const SizedBox(height: 2),
            Text(controller.activitie.detalle.instrucciones, style: style),
            const SizedBox(height: 5),
            const Text("Fecha de entrega", style: style2),
            const SizedBox(height: 2),

            Text(
                DateFormat('dd/MM/yyyy, hh:mm:ss a', 'es')
                    .format( controller.activitie.aulaVirtual.habilitarPlazoExtendido
            ? controller.activitie.aulaVirtual.fechaDeberExtendido!
            : controller.activitie.fechaEntrega.fechaEntrega),
                style: style),
            const SizedBox(height: 2),
            Text(
                "${controller.tiempo["strTime"]} ${controller.tiempo["time"]} ${timeValues[controller.tiempo["type"]]!.substring(0, timeValues[controller.tiempo["type"]]!.length - ((controller.tiempo["time"]) == 1 ? controller.tiempo["type"] == MyTime.months ? 2 : 1 : 0))}",
                style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    fontStyle: FontStyle.italic,
                    color: Get.theme.colorScheme.primary)),
            if (controller.activitie.detalle.instruccionesArchivo != null)
              const SizedBox(height: 5),
            if (controller.activitie.detalle.instruccionesArchivo != null)
              const Text("Archivo adjunto", style: style2),
            if (controller.activitie.detalle.instruccionesArchivo != null)
              const SizedBox(height: 3),
            if (controller.activitie.detalle.instruccionesArchivo != null)
              GestureDetector(
                onTap: () async => _downloadFile(
                    controller.activitie.detalle.instruccionesArchivo["path"],
                    controller
                        .activitie.detalle.instruccionesArchivo["nombre"]),
                child: Container(
                  // width: double.infinity,
                  // height: 50,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 2),
                  decoration: BoxDecoration(
                      color: Get.theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(25)),
                  child: Text(
                    controller.activitie.detalle.instruccionesArchivo["nombre"],
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: ColorsApp.titleDrawer),
                  ),
                ),
              ),
            // if (controller.activitie.detalle.instruccionesArchivo != null)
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
              const Text("Mis Respuestas", style: style),
              const SizedBox(width: 4),
              GestureDetector(
                onTap: () => Get.toNamed(Routes.activityHistory,
                    arguments: controller.activitie),
                child: shadeContainer("Ver historial"),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text("Mis comentarios:", style: style),
          const SizedBox(height: 10),
          controller.activitie.detalle.comentarios &&
                  controller.activitie.detalle.comentario.isNotEmpty
              ? shadeContainer(
                  controller.activitie.detalle.comentario.toUpperCase(),
                  style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: ColorsApp.titleDrawer))
              : !controller.activitie.detalle.comentarios
                  ? shadeContainer(
                      "Esta actividad no permite comentarios".toUpperCase(),
                      style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: ColorsApp.titleDrawer))
                  : const SizedBox(),
          const SizedBox(height: 10),
          const Text("Mis archivos:", style: style),
          const SizedBox(height: 10),
          if (controller.activitie.detalle.archivos)
            ...controller.activitie.detalle.archivo!
                .map((element) => GestureDetector(
                    onTap: () async {
                      try {
                        _downloadFile(element.path, element.nombre);
                      } catch (e) {
                        if (kDebugMode) {
                          print(e);
                        }
                        showSnackBar(dontEthernet, type: TypeSnackBar.warning);
                      }
                    },
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: shadeContainer(
                            element.nombre,
                            correction: element.correccion != null &&
                                element.correccion != 0,
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: element.correccion != null &&
                                        element.correccion != 0
                                    ? Get.theme.colorScheme.surface
                                    : ColorsApp.titleDrawer),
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
                    )))
                .toList(),
          if (!controller.activitie.detalle.archivos)
            shadeContainer("Esta actividad no permite archivos".toUpperCase()),
          const SizedBox(height: 10),
          const Text("Observaciones establecidas:", style: style),
          const SizedBox(height: 10),
        ],
      ),
    ]);
  }

  Container shadeContainer(String text,
      {TextStyle? style, correction = false}) {
    return Container(
        // width: 10,
        // height: 10,
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        decoration: BoxDecoration(
            color: correction
                ? Get.theme.colorScheme.primary
                : Get.theme.colorScheme.onBackground,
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

  Future<void> _downloadFile(String urlDown, String name) async {
    // final status = await Permission.storage.request();
    // loading
    showSnackBar("Descargando archivo", type: TypeSnackBar.info);

    // if (status.isGranted) {
    final externalDir = await getExternalStorageDirectory();
    await FlutterDownloader.enqueue(
      url: '$filesUrl/$urlDown',
      savedDir: externalDir!.path,
      fileName: name,
      showNotification: true,
      openFileFromNotification: true,
      timeout: 4000,
      allowCellular: true,
    );
    // } else {
    //   if (kDebugMode) {
    //     print("Permission deined");
    //   }
    //   // pedir permiso
    // }
  }
}
