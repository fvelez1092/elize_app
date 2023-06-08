import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/themes/light_theme.dart';

import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/activity_history_controller.dart';

class ActivityHistoryView extends GetView<ActivityHistoryController> {
  const ActivityHistoryView({super.key});
  @override
  Widget build(BuildContext context) {
    TextStyle style = const TextStyle(fontSize: 12);
    style = MediaQuery.of(context).size.width > 375
        ? const TextStyle(fontSize: 14)
        : const TextStyle(fontSize: 12);
    return Scaffold(
      backgroundColor: Get.theme.colorScheme.background,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(50 + MediaQuery.of(context).padding.top),
        child: Container(
            height: 50 + MediaQuery.of(context).padding.top,
            alignment: Alignment.bottomCenter,
            child: MyAppBarWidget(
                text: "Historial", onPressedBack: () => Get.back())),
      ),
      body: BodyWidget(children: [
        myRow("Enviado", controller.activitie.detalleEntrega.entregado, style: style),
        myRow("Calificado", controller.activitie.detalleCalificacion.calificado, style: style),
        myRowCalificated(style: style),
        myRowCorreccion(style: style),
        myRowFileSendFileCorrections(style: style),
        myRowComentSendComentCorrections(style: style)
      ]),
    );
  }

  Widget myRowCorreccion({TextStyle? style}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: ContainerSectionWidget(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Habilitado para corregir", style: style),
              Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(5)),
                  color: Get.theme.colorScheme.onBackground,
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                child: Text(
                  controller.activitie.detalleEntrega.habilitarDeber ? "Si" : "No",
                  style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: ColorsApp.titleDrawer),
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Habilitado con plazo", style: style),
              Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(5)),
                  color:
                      controller.activitie.detalleEntrega.habilitarPlazoExtendido
                          ? Get.theme.colorScheme.primary
                          : Get.theme.colorScheme.onBackground,
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                child: Text(
                  controller.activitie.detalleEntrega.habilitarPlazoExtendido
                      ? "Si"
                      : "No",
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: controller
                              .activitie.detalleEntrega.habilitarPlazoExtendido
                          ? Get.theme.colorScheme.onBackground
                          : Get.theme.colorScheme.primary),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget myRow(String text, bool value, {TextStyle? style}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: ContainerSectionWidget(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(text, style: style),
              Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(5)),
                  color: value
                      ? Get.theme.colorScheme.primary
                      : Get.theme.colorScheme.onBackground,
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                child: Text(
                  value ? "Si" : "No",
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: value
                          ? Get.theme.colorScheme.onBackground
                          : Get.theme.colorScheme.primary),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget myRowDate(String text, String value, {TextStyle? style}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: ContainerSectionWidget(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(text, style: style),
              Text(value, style: style),
            ],
          ),
        ],
      ),
    );
  }

  Widget myRowCalificated({TextStyle? style}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: ContainerSectionWidget(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Calificación", style: style),
              if (controller.activitie.detalleCalificacion.mostrarCalificacion &&
                  !controller.activitie.detalleEntrega.habilitarPlazoExtendido &&
                  controller.activitie.detalleEntrega.entregado)
                controller.activitie.detalleCalificacion.modoCalificacion ==
                        "CUMPLIMIENTO"
                    ? Container(
                        decoration: BoxDecoration(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(5)),
                          color: Get.theme.colorScheme.onBackground,
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 2),
                        child: Icon(
                          controller.activitie.detalleCalificacion.calificacion
                              ? Icons.check
                              : Icons.close,
                          color: controller.activitie.detalleCalificacion.calificacion
                              ? Colors.green
                              : Colors.red,
                        ),
                      )
                    : Container(
                        decoration: BoxDecoration(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(5)),
                          color: Get.theme.colorScheme.onBackground,
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 2),
                        child: Text(
                          controller.activitie.detalleCalificacion.calificacion ?? "",
                          style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: ColorsApp.titleDrawer),
                        ),
                      ),
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Calificado el", style: style),
              if (controller.activitie.detalleCalificacion.mostrarCalificacion &&
                  !controller.activitie.detalleEntrega.habilitarPlazoExtendido &&
                  controller.activitie.detalleEntrega.entregado)
                Text(controller.activitie.detalleMesaTrabajo.fechaDeberCalificado),
            ],
          ),
        ],
      ),
    );
  }

  Widget myRowFileSendFileCorrections({TextStyle? style}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: ContainerSectionWidget(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Archivo enviado", style: style),
              Text(controller.activitie.detalleMesaTrabajo.fechaArchivoSubida.toString(),
                  style: style),
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Correcciones realizadas", style: style),
              // split controller.activitie.aulaVirtual.fechaArchivoSubidaModificacion ","
              controller
                      .activitie.detalleMesaTrabajo.fechaArchivoSubidaModificacion!=null?
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                // mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  for (var item in controller
                      .activitie.detalleMesaTrabajo.fechaArchivoSubidaModificacion)
                    Text(item, style: style),
                ],
              ): const SizedBox(),
            ],
          ),
        ],
      ),
    );
  }

  Widget myRowComentSendComentCorrections({TextStyle? style}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: ContainerSectionWidget(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Comentario enviado", style: style),
              Text(controller.activitie.detalleMesaTrabajo.fechaComentarioSubida.toString(),
                  style: style),
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Correcciones realizadas", style: style),
              // split controller.activitie.aulaVirtual.fechaComentarioSubidaModificacion ","
              controller
                      .activitie.detalleMesaTrabajo.fechaComentarioSubidaModificacion!=null?
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                // mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  for (var item in controller
                      .activitie.detalleMesaTrabajo.fechaComentarioSubidaModificacion)
                    Text(item, style: style),
                ],
              )
              : const SizedBox(),
            ],
          ),
        ],
      ),
    );
  }
}
