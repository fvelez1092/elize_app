import 'package:elize/app/data/helper.dart';
import 'package:elize/app/modules/representative/class-activity-detail/controllers/class_activity_detail_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/file_html_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class InfoDetailWidget extends StatelessWidget {
  const InfoDetailWidget({super.key, required this.controller});
  final ClassActivityDetailController controller;

  @override
  Widget build(BuildContext context) {
    return BodyWidget(children: [
      SizedBox(
          height: Get.height < 700
              ? 8
              : Get.height < 750
                  ? 10
                  : 15),
      ContainerSectionWidget(padding: const EdgeInsets.all(0), children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: Get.height < 700 ? 15 : 20,
            vertical: Get.height < 700 ? 15 : 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                controller.activitie.detalleActividad.clase,
                style: TextStyle(
                    fontSize: Get.height < 700
                        ? 10
                        : Get.height < 750
                            ? 12
                            : 14,
                    fontWeight: FontWeight.w800,
                    color: Get.theme.colorScheme.primaryContainer),
              ),
              SizedBox(
                  height: Get.height < 700
                      ? 6
                      : Get.height < 750
                          ? 9
                          : 12),
              Text(
                controller.activitie.detalleActividad.docente,
                style: TextStyle(
                    fontSize: Get.height < 700
                        ? 8
                        : Get.height < 750
                            ? 10
                            : 12,
                    fontWeight: FontWeight.w600,
                    color: Get.theme.colorScheme.primaryContainer),
              ),
              SizedBox(height: Get.height < 750 ? 4 : 7),
              Text(
                controller.activitie.detalleActividad.parcial,
                style: TextStyle(
                    fontSize: Get.height < 700
                        ? 8
                        : Get.height < 750
                            ? 10
                            : 12,
                    fontWeight: FontWeight.normal,
                    color: Get.theme.colorScheme.onSecondary),
              ),
              SizedBox(height: Get.height < 750 ? 3 : 5),
              Text(
                controller.activitie.detalleActividad.cursoParalelo,
                style: TextStyle(
                    fontSize: Get.height < 700
                        ? 8
                        : Get.height < 750
                            ? 10
                            : 12,
                    fontWeight: FontWeight.normal,
                    color: Get.theme.colorScheme.onSecondary),
              ),
            ],
          ),
        ),
        // SizedBox(height: Get.height < 750 ? 12 : 15),
        Divider(
          color: Get.theme.colorScheme.inverseSurface,
          thickness: 3,
          height: 3,
        ),
        // SizedBox(height: Get.height < 750 ? 12 : 15),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: Get.height < 700 ? 15 : 20,
            vertical: Get.height < 700 ? 15 : 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
                                controller.activitie.detalleActividad.color
                                    .replaceAll('#', ''),
                                radix: 16,
                              ) +
                              0xFF000000,
                        ),
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  SizedBox(width: Get.height < 750 ? 5 : 8),
                  Expanded(
                    child: Text(
                      controller
                          .activitie.detalleActividad.parametroCalificacion,
                      style: TextStyle(
                          fontSize: Get.height < 700
                              ? 10
                              : Get.height < 750
                                  ? 12
                                  : 14,
                          fontWeight: FontWeight.w700,
                          color: Get.theme.colorScheme.primaryContainer),
                      // maxLines: 1,
                      // overflow: TextOverflow.fade,
                      // softWrap: false,
                    ),
                  ),
                ],
              ),
              SizedBox(height: Get.height < 750 ? 12 : 15),
              _subContainer(),
            ],
          ),
        ),
      ]),
    ]);
  }

  Widget _subContainer() {
    TextStyle style = TextStyle(
        fontSize: Get.height < 700
            ? 10
            : Get.height < 750
                ? 12
                : 14,
        fontWeight: FontWeight.normal,
        color: Get.theme.colorScheme.onSecondary);
    TextStyle style2 = TextStyle(
        fontSize: Get.height < 700
            ? 10
            : Get.height < 750
                ? 12
                : 14,
        fontWeight: FontWeight.w700,
        color: Get.theme.colorScheme.primaryContainer);
    // var tiempo = getTiempo(
    //     controller.activitie.detalleEntrega.habilitarPlazoExtendido
    //         ? controller.activitie.detalleEntrega.fechaDeberExtendido!
    //         : controller.activitie.detalleEntrega.fechaEntrega,
    //     controller.activitie.detalleEntrega.fechaActual);
    var mytime = controller.activitie.detalleEntrega.habilitarPlazoExtendido
        ? controller.activitie.detalleEntrega.fechaDeberExtendido!
        : controller.activitie.detalleEntrega.fechaEntrega;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.onInverseSurface,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: EdgeInsets.all(Get.height < 750 ? 15 : 17),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (controller.activitie.detalleActividad.fechaCreacion != null)
              Text("Fecha de creación:", style: style2),
            if (controller.activitie.detalleActividad.fechaCreacion != null)
              SizedBox(height: Get.height < 750 ? 3 : 5),
            if (controller.activitie.detalleActividad.fechaCreacion != null)
              Text(
                  "${mapDays[controller.activitie.detalleActividad.fechaCreacion!.weekday]!} ${controller.activitie.detalleActividad.fechaCreacion!.day} de ${mapMonths[controller.activitie.detalleActividad.fechaCreacion!.month]} del ${controller.activitie.detalleActividad.fechaCreacion!.year}, ${DateFormat("HH:mm:ss ").format(controller.activitie.detalleActividad.fechaCreacion!)}",
                  style: style),
            if (controller.activitie.detalleActividad.fechaCreacion != null)
              SizedBox(height: Get.height < 750 ? 7 : 10),
            Text("Título:", style: style2),
            SizedBox(height: Get.height < 750 ? 3 : 5),
            Text(
                "${controller.activitie.detalleActividad.nombre} (${controller.activitie.detalleActividad.alias})",
                style: style),
            SizedBox(height: Get.height < 750 ? 7 : 10),
            Text("Descripción:", style: style2),
            SizedBox(height: Get.height < 750 ? 3 : 5),

            HtmlWidget(controller.activitie.detalleActividad.instrucciones,
                textStyle: style),
            if (controller.activitie.detalleEntrega.entregar)
              SizedBox(height: Get.height < 750 ? 7 : 10),
            if (controller.activitie.detalleEntrega.entregar)
              Text("Fecha de entrega:", style: style2),
            if (controller.activitie.detalleEntrega.entregar)
              SizedBox(height: Get.height < 750 ? 3 : 5),

            if (controller.activitie.detalleEntrega.entregar)
              Text(
                  "${mytime.day} de ${mapMonths[mytime.month]} del ${mytime.year}, ${DateFormat('HH:mm ').format(mytime)} ",

                  // DateFormat('dd/MM/yyyy, hh:mm:ss a', 'es').format(controller
                  //         .activitie.detalleEntrega.habilitarPlazoExtendido
                  //     ? controller.activitie.detalleEntrega.fechaDeberExtendido!
                  //     : controller.activitie.detalleEntrega.fechaEntrega),
                  style: style),
            if (controller.activitie.detalleEntrega.entregar)
              SizedBox(height: Get.height < 750 ? 3 : 5),
            if (controller.activitie.detalleEntrega.entregar)
              Text(
                  "${controller.tiempo["strTime"]} ${controller.tiempo["time"]} ${timeValues[controller.tiempo["type"]]!.substring(0, timeValues[controller.tiempo["type"]]!.length - ((controller.tiempo["time"]) == 1 ? controller.tiempo["type"] == MyTime.months ? 2 : 1 : 0))}",
                  style: TextStyle(
                      fontSize: Get.height < 700
                          ? 8
                          : Get.height < 750
                              ? 10
                              : 12,
                      fontWeight: FontWeight.normal,
                      fontStyle: FontStyle.normal,
                      color: Get.theme.colorScheme.primary)),
            if (controller.activitie.detalleActividad.instruccionesArchivo !=
                null)
              SizedBox(height: Get.height < 750 ? 7 : 10),
            if (controller.activitie.detalleActividad.instruccionesArchivo !=
                null)
              Text("Archivos adjuntos:", style: style2),
            if (controller.activitie.detalleActividad.instruccionesArchivo !=
                null)
              SizedBox(height: Get.height < 750 ? 6 : 8),
            if (controller.activitie.detalleActividad.instruccionesArchivo !=
                null)
              // GestureDetector(
              //   onTap: () async => downloadFile(
              //       controller.activitie.detalleActividad
              //           .instruccionesArchivo["path"],
              //       controller.activitie.detalleActividad
              //           .instruccionesArchivo["nombre"]),
              //   child: Container(
              //     // width: double.infinity,
              //     // height: 50,
              //     padding:
              //         const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              //     decoration: BoxDecoration(
              //         color: Get.theme.colorScheme.surface,
              //         borderRadius: BorderRadius.circular(25)),
              //     child: Text(
              //       controller.activitie.detalleActividad
              //           .instruccionesArchivo["nombre"],
              //       style: const TextStyle(
              //           fontSize: 12,
              //           fontWeight: FontWeight.normal,
              //           color: ColorsApp.blue),
              //     ),
              //   ),
              // ),
              ...controller.activitie.detalleActividad.instruccionesArchivo!
                  .map(
                (file) => Padding(
                  padding: EdgeInsets.only(bottom: Get.height < 750 ? 8 : 10),
                  child: FileHtmlWidget(
                    name: file.nombre,
                    urlFile: file.path,
                    isDark: false,
                  ),
                ),
              )

            // if (controller.activitie.detalle.instruccionesArchivo != null)
          ],
        ),
      ),
    );
  }
}
