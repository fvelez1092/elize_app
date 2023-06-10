import 'package:elize/app/data/global_memory.dart';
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
    return SafeArea(
      child: Scaffold(
        backgroundColor: Get.theme.colorScheme.background,
        body: Column(
          children: [
            MyAppBarWidget(
              text: "Historial",
              onPressedBack: () => Get.back(),
              showChangeRepresentative: false,
            ),
            Expanded(
              child: BodyWidget(children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  child: ContainerSectionWidget(
                    children: [
                      row(
                          text: "Enviado",
                          value: controller.activitie.detalleEntrega.entregado,
                          style: style),
                      SizedBox(
                        height: GlobalMemory.to.height < 750 ? 7 : 10,
                      ),
                      row(
                          text: "Calificado",
                          value: controller
                              .activitie.detalleCalificacion.calificado,
                          style: style),
                      SizedBox(
                        height: GlobalMemory.to.height < 750 ? 7 : 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Calificación", style: style),
                          if (controller.activitie.detalleCalificacion
                                  .mostrarCalificacion &&
                              controller
                                  .activitie.detalleCalificacion.calificado
                          //  &&
                          // !controller
                          // .activitie.detalleEntrega.habilitarPlazoExtendido
                          //  &&
                          // controller.activitie.detalleEntrega.entregado
                          )
                            controller.activitie.detalleCalificacion
                                        .modoCalificacion ==
                                    "CUMPLIMIENTO"
                                ? Container(
                                    // decoration: BoxDecoration(
                                    //   borderRadius:
                                    //       const BorderRadius.all(Radius.circular(5)),
                                    //   // color: Get.theme.colorScheme.onBackground,
                                    // ),
                                    width: 40,
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 5, vertical: 2),
                                    child: Icon(
                                      controller.activitie.detalleCalificacion
                                              .calificacion
                                          ? Icons.task_alt
                                          : Icons.unpublished_outlined,
                                      color: controller.activitie
                                              .detalleCalificacion.calificacion
                                          ? Colors.green
                                          : Colors.red,
                                    ),
                                  )
                                : Text(
                                    controller.activitie.detalleCalificacion
                                            .calificacion ??
                                        "",
                                    style: TextStyle(
                                        fontSize: GlobalMemory.to.height < 750
                                            ? 14
                                            : 16,
                                        fontWeight: FontWeight.w900,
                                        color:
                                            Get.theme.colorScheme.onSecondary),
                                  ),
                        ],
                      ),
                      SizedBox(
                        height: GlobalMemory.to.height < 750 ? 7 : 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Calificado el", style: style),
                          if (controller
                              .activitie.detalleCalificacion.mostrarCalificacion
                          //     &&
                          // !controller.activitie.detalleEntrega
                          //     .habilitarPlazoExtendido &&
                          // controller.activitie.detalleEntrega.entregado
                          )
                            Text(controller.activitie.detalleMesaTrabajo
                                    .fechaDeberCalificado ??
                                ""),
                        ],
                      ),
                    ],
                  ),
                ),
                // myRowCalificated(style: style),
                myRowCorreccion(style: style),
                myRowFileSendFileCorrections(style: style),
                myRowComentSendComentCorrections(style: style),
              ]),
            ),
          ],
        ),
      ),
    );
  }

  Widget myRowCorreccion({TextStyle? style}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: ContainerSectionWidget(
        children: [
          row(
              text: "Habilitado para corregir",
              value: controller.activitie.detalleEntrega.habilitarDeber),
          SizedBox(
            height: GlobalMemory.to.height < 750 ? 7 : 10,
          ),
          row(
              text: "Habilitado con plazo",
              value:
                  controller.activitie.detalleEntrega.habilitarPlazoExtendido),
        ],
      ),
    );
  }

  Widget row({
    TextStyle? style,
    required String text,
    required bool value,
  }) {
    return Row(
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
          width: 40,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
          child: Text(
            value ? "Si" : "No",
            style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: value
                    ? Get.theme.colorScheme.surface
                    : Get.theme.colorScheme.onSecondary),
            textAlign: TextAlign.center,
          ),
        ),
      ],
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

  // Widget myRowCalificated({TextStyle? style}) {
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(vertical: 3),
  //     child: ContainerSectionWidget(
  //       children: [
  //         Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           children: [
  //             Text("Calificación", style: style),
  //             if (controller.activitie.detalleCalificacion.mostrarCalificacion
  //             //  &&
  //             // !controller
  //             // .activitie.detalleEntrega.habilitarPlazoExtendido
  //             //  &&
  //             // controller.activitie.detalleEntrega.entregado
  //             )
  //               controller.activitie.detalleCalificacion.modoCalificacion ==
  //                       "CUMPLIMIENTO"
  //                   ? Container(
  //                       // decoration: BoxDecoration(
  //                       //   borderRadius:
  //                       //       const BorderRadius.all(Radius.circular(5)),
  //                       //   // color: Get.theme.colorScheme.onBackground,
  //                       // ),
  //                       padding: const EdgeInsets.symmetric(
  //                           horizontal: 5, vertical: 2),
  //                       child: Icon(
  //                         controller.activitie.detalleCalificacion.calificacion
  //                             ? Icons.task_alt
  //                             : Icons.unpublished,
  //                         color: controller
  //                                 .activitie.detalleCalificacion.calificacion
  //                             ? Colors.green
  //                             : Colors.red,
  //                       ),
  //                     )
  //                   : Container(
  //                       decoration: BoxDecoration(
  //                         borderRadius:
  //                             const BorderRadius.all(Radius.circular(5)),
  //                         color: Get.theme.colorScheme.onBackground,
  //                       ),
  //                       padding: const EdgeInsets.symmetric(
  //                           horizontal: 10, vertical: 2),
  //                       child: Text(
  //                         controller
  //                                 .activitie.detalleCalificacion.calificacion ??
  //                             "",
  //                         style: const TextStyle(
  //                             fontSize: 12,
  //                             fontWeight: FontWeight.w600,
  //                             color: ColorsApp.titleDrawer),
  //                       ),
  //                     ),
  //           ],
  //         ),
  //         const SizedBox(
  //           height: 10,
  //         ),
  //         Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           children: [
  //             Text("Calificado el", style: style),
  //             if (controller.activitie.detalleCalificacion.mostrarCalificacion &&
  //                 !controller
  //                     .activitie.detalleEntrega.habilitarPlazoExtendido &&
  //                 controller.activitie.detalleEntrega.entregado)
  //               Text(controller
  //                   .activitie.detalleMesaTrabajo.fechaDeberCalificado),
  //           ],
  //         ),
  //       ],
  //     ),
  //   );
  // }

  Widget myRowFileSendFileCorrections({TextStyle? style}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: ContainerSectionWidget(
        children: [
          Text("Archivo enviado:",
              style: style?.copyWith(
                fontWeight: FontWeight.bold,
              )),
          SizedBox(
            height: GlobalMemory.to.height < 750 ? 4 : 7,
          ),
          Text(
              controller.activitie.detalleMesaTrabajo.fechaArchivoSubida ??
                  "".toString(),
              style: style),

          SizedBox(
            height: GlobalMemory.to.height < 750 ? 9 : 12,
          ),

          Text("Correcciones realizadas:",
              style: style?.copyWith(
                fontWeight: FontWeight.bold,
              )),
          // split controller.activitie.aulaVirtual.fechaArchivoSubidaModificacion ","
          if (controller.activitie.detalleMesaTrabajo
              .fechaArchivoSubidaModificacion.isNotEmpty)
            SizedBox(
              height: GlobalMemory.to.height < 750 ? 4 : 7,
            ),

          if (controller.activitie.detalleMesaTrabajo
              .fechaArchivoSubidaModificacion.isNotEmpty)
            for (var item in controller
                .activitie.detalleMesaTrabajo.fechaArchivoSubidaModificacion)
              Text(item, style: style)
        ],
      ),
    );
  }

  Widget myRowComentSendComentCorrections({TextStyle? style}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: ContainerSectionWidget(
        children: [
          Text("Comentario enviado:",
              style: style?.copyWith(
                fontWeight: FontWeight.bold,
              )),
          SizedBox(
            height: GlobalMemory.to.height < 750 ? 4 : 7,
          ),
          Text(
              controller.activitie.detalleMesaTrabajo.fechaComentarioSubida ??
                  "".toString(),
              style: style),
          SizedBox(
            height: GlobalMemory.to.height < 750 ? 9 : 12,
          ),

          Text("Correcciones realizadas:",
              style: style?.copyWith(
                fontWeight: FontWeight.bold,
              )),

          if (controller.activitie.detalleMesaTrabajo
              .fechaComentarioSubidaModificacion.isNotEmpty)
            SizedBox(
              height: GlobalMemory.to.height < 750 ? 4 : 7,
            ),
          // split controller.activitie.aulaVirtual.fechaComentarioSubidaModificacion ","
          if (controller.activitie.detalleMesaTrabajo
              .fechaComentarioSubidaModificacion.isNotEmpty)
            for (var item in controller
                .activitie.detalleMesaTrabajo.fechaComentarioSubidaModificacion)
              Text(item, style: style)
        ],
      ),
    );
  }
}
