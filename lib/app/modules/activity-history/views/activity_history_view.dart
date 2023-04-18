import 'package:elize/app/modules/class-activities/widgets/app_bar_widget.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/themes/light_theme.dart';

import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/activity_history_controller.dart';

class ActivityHistoryView extends GetView<ActivityHistoryController> {
  const ActivityHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(50 + MediaQuery.of(context).padding.top),
        child: Container(
            height: 50 + MediaQuery.of(context).padding.top,
            alignment: Alignment.bottomCenter,
            child: AppBarWidget(
                text: "Historial", onPressedBack: () => Get.back())),
      ),
      body: BodyWidget(children: [
        myRow("Enviado", controller.activitie.aulaVirtual.entregado),
        myRow("calificado", controller.activitie.aulaVirtual.calificado),
        myRowCalificated(),
        myRowCorreccion(),
        myRowFileSendFileCorrections(),
        myRowComentSendComentCorrections()
      ]),
    );
  }

  Widget myRowCorreccion() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: ContainerSectionWidget(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Habilitado para corregir"),
              Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(5)),
                  color: Get.theme.colorScheme.onBackground,
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                child: Text(
                  controller.activitie.aulaVirtual.habilitarDeber ? "Si" : "No",
                  style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: ColorsApp.titleDrawer),
                ),
              ),
            ],
          ),
          const SizedBox(
            height:10,
          
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Habilitado con plazo"),
              Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(5)),
                  color:
                      controller.activitie.aulaVirtual.habilitarPlazoExtendido
                          ? Get.theme.colorScheme.primary
                          : Get.theme.colorScheme.onBackground,
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                child: Text(
                  controller.activitie.aulaVirtual.habilitarPlazoExtendido
                      ? "Si"
                      : "No",
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: controller
                              .activitie.aulaVirtual.habilitarPlazoExtendido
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

  Widget myRow(String text, bool value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: ContainerSectionWidget(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(text),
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

  Widget myRowDate(String text, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: ContainerSectionWidget(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(text),
              Text(value),
            ],
          ),
        ],
      ),
    );
  }

  Widget myRowCalificated() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: ContainerSectionWidget(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Calificación"),
              if (controller.activitie.calificacion.mostrarCalificacion && !controller.activitie.aulaVirtual.habilitarPlazoExtendido && controller.activitie.aulaVirtual.entregado) 
                controller.activitie.calificacion.modoCalificacion ==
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
                          controller.activitie.calificacion.calificacion
                              ? Icons.check
                              : Icons.close,
                          color: controller.activitie.calificacion.calificacion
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
                          controller.activitie.calificacion.calificacion ?? "",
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
              const Text("calificado el"),
               if (controller.activitie.calificacion.mostrarCalificacion && !controller.activitie.aulaVirtual.habilitarPlazoExtendido && controller.activitie.aulaVirtual.entregado) 
            
              Text(controller.activitie.aulaVirtual.fechaDeberCalificado),
            ],
          ),
        ],
      ),
    );
  }

  Widget myRowFileSendFileCorrections() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: ContainerSectionWidget(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Archivo enviado"),
              Text(controller.activitie.aulaVirtual.fechaArchivoSubida),
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Correcciones realizadas"),
              // split controller.activitie.aulaVirtual.fechaArchivoSubidaModificacion ","
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                // mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  for (var item in controller
                      .activitie.aulaVirtual.fechaArchivoSubidaModificacion)
                    Text(item),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget myRowComentSendComentCorrections() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: ContainerSectionWidget(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Comentario enviado"),
              Text(controller.activitie.aulaVirtual.fechaComentarioSubida),
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Correcciones realizadas"),
              // split controller.activitie.aulaVirtual.fechaComentarioSubidaModificacion ","
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                // mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  for (var item in controller
                      .activitie.aulaVirtual.fechaComentarioSubidaModificacion)
                    Text(item),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }
}
