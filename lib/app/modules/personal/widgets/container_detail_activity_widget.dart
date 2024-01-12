import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/personal/activity_response_model.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/file_html_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class ContainerDetailActivityWidget extends StatelessWidget {
  const ContainerDetailActivityWidget({super.key, required this.activity});
  final Activity activity;

  @override
  Widget build(BuildContext context) {
    TextStyle style = TextStyle(
        fontSize: Get.height < 750 ? 12 : 14, fontWeight: FontWeight.normal, color: Get.theme.colorScheme.onSecondary);
    TextStyle style2 = TextStyle(
        fontSize: Get.height < 750 ? 12 : 14,
        fontWeight: FontWeight.w700,
        color: Get.theme.colorScheme.primaryContainer);
    // var tiempo = getTiempo(
    //     activity.detalleEntrega.habilitarPlazoExtendido
    //         ? activity.detalleEntrega.fechaDeberExtendido!
    //         : activity.detalleEntrega.fechaEntrega,
    //     activity.detalleEntrega.fechaActual);
    var tiempo = getTiempo( activity.fechaActualizacion != null
            ? activity.fechaEntrega!
            : activity.fechaEntrega!,
        activity.fechaActual!);
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.onBackground,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: EdgeInsets.all(Get.height < 750 ? 15 : 17),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (activity.fechaCreacion != null) Text("Fecha de creación:", style: style2),
            if (activity.fechaCreacion != null) SizedBox(height: Get.height < 750 ? 3 : 5),
            if (activity.fechaCreacion != null)
              Text(
                  "${mapDays[activity.fechaCreacion!.weekday]!} ${activity.fechaCreacion!.day} de ${mapMonths[activity.fechaCreacion!.month]} del ${activity.fechaCreacion!.year}, ${DateFormat("HH:mm ").format(activity.fechaCreacion!)}",
                  style: style),
            if (activity.fechaCreacion != null)
              SizedBox(height: Get.height < 750 ? 7 : 10),
            Text("Título:", style: style2),
            SizedBox(height: Get.height < 750 ? 3 : 5),
            Text("${activity.nombre} (${activity.alias})",
                style: style),
            SizedBox(height: Get.height < 750 ? 7 : 10),
            Text("Descripción:", style: style2),
            SizedBox(height: Get.height < 750 ? 3 : 5),

            HtmlWidget(activity.instrucciones??"sin instrucciones", textStyle: style),
            if (activity.entregar ??false) SizedBox(height: Get.height < 750 ? 7 : 10),
            if (activity.entregar??false) Text("Fecha de entrega:", style: style2),
            if (activity.entregar??false) SizedBox(height: Get.height < 750 ? 3 : 5),

            if (activity.entregar??false)
              Text(
                  "${activity.fechaEntrega!.day} de ${mapMonths[activity.fechaEntrega!.month]} del ${activity.fechaEntrega!.year}, ${DateFormat('HH:mm ').format(activity.fechaEntrega!)} ",

                  // DateFormat('dd/MM/yyyy, hh:mm:ss a', 'es').format(controller
                  //         .activitie.detalleEntrega.habilitarPlazoExtendido
                  //     ? activity.detalleEntrega.fechaDeberExtendido!
                  //     : activity.detalleEntrega.fechaEntrega),
                  style: style),
            if (activity.entregar??false) SizedBox(height: Get.height < 750 ? 3 : 5),
            if (activity.entregar??false)
              Text(
                  "${tiempo["strTime"]} ${tiempo["time"]} ${timeValues[tiempo["type"]]!.substring(0, timeValues[tiempo["type"]]!.length - ((tiempo["time"]) == 1 ? tiempo["type"] == MyTime.months ? 2 : 1 : 0))}",
                  style: TextStyle(
                      fontSize: Get.height < 750 ? 10 : 12,
                      fontWeight: FontWeight.normal,
                      fontStyle: FontStyle.normal,
                      color: Get.theme.colorScheme.primary)),
            if (activity.instruccionesArchivo != null)
              SizedBox(height: Get.height < 750 ? 7 : 10),
            if (activity.instruccionesArchivo != null)
              Text("Archivo adjunto:", style: style2),
            if (activity.instruccionesArchivo != null)
              SizedBox(height: Get.height < 750 ? 6 : 8),
            if (activity.instruccionesArchivo != null)
              // GestureDetector(
              //   onTap: () async => downloadFile(
              //       activity.detalleActividad
              //           .instruccionesArchivo["path"],
              //       activity.detalleActividad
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
              //       activity.detalleActividad
              //           .instruccionesArchivo["nombre"],
              //       style: const TextStyle(
              //           fontSize: 12,
              //           fontWeight: FontWeight.normal,
              //           color: ColorsApp.blue),
              //     ),
              //   ),
              // ),
              FileHtmlWidget(
                name: activity.instruccionesArchivo!.nombre,
                urlFile: activity.instruccionesArchivo!.path,
                isDark: false,
              )
            // if (activity.detalle.instruccionesArchivo != null)
          ],
        ),
      ),
    );
  }
}
