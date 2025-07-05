import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/personal/activity_response_model.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/container_tag_widget.dart';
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
        fontSize: Get.height < 750 ? 12 : 14,
        fontWeight: FontWeight.normal,
        color: Get.theme.colorScheme.onSecondary);
    TextStyle style2 = TextStyle(
        fontSize: Get.height < 750 ? 12 : 14,
        fontWeight: FontWeight.w700,
        color: Get.theme.colorScheme.primaryContainer);
    // var tiempo = getTiempo(
    //     activity.detalleEntrega.habilitarPlazoExtendido
    //         ? activity.detalleEntrega.fechaDeberExtendido!
    //         : activity.detalleEntrega.fechaEntrega,
    //     activity.detalleEntrega.fechaActual);
    var tiempo = activity.entregar
        ? getTiempo(
            activity.fechaActualizacion != null
                ? activity.fechaEntrega!
                : activity.fechaEntrega!,
            activity.fechaActual!)
        : {"time": 0, "strTime": "", "type": MyTime.days};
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
            if (activity.fechaCreacion != null) ...[
              Text("Fecha de creación:", style: style2),
              SizedBox(height: Get.height < 750 ? 3 : 5),
              Text(
                  "${mapDays[activity.fechaCreacion!.weekday]!} ${activity.fechaCreacion!.day} de ${mapMonths[activity.fechaCreacion!.month]} del ${activity.fechaCreacion!.year}, ${DateFormat("HH:mm:ss ").format(activity.fechaCreacion!)}",
                  style: style),
              SizedBox(height: Get.height < 750 ? 7 : 10)
            ],
            Text("Nombre:", style: style2),
            SizedBox(height: Get.height < 750 ? 3 : 5),
            Text("${activity.nombre}", style: style),
            SizedBox(height: Get.height < 750 ? 7 : 10),

            if (activity.instrucciones != null &&
                    activity.instrucciones!.isNotEmpty ||
                activity.instruccionesArchivo != null) ...[
              Text("Instrucciones:", style: style2),
              if (activity.instrucciones != null &&
                  activity.instrucciones!.isNotEmpty) ...[
                SizedBox(height: Get.height < 750 ? 3 : 5),
                HtmlWidget(activity.instrucciones ?? "sin instrucciones",
                    textStyle: style),
              ],
              if (activity.instruccionesArchivo != null) ...[
                SizedBox(height: Get.height < 750 ? 7 : 10),
                // if (activity.instruccionesArchivo != null) Text("Archivo adjunto:", style: style2),
                // if (activity.instruccionesArchivo != null) SizedBox(height: Get.height < 750 ? 6 : 8),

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
              ],
            ],

            ...itemYesNo(
                title: "Mostrar en la agenda virtual:",
                value:
                    (activity.mostrarAgenda != null && activity.mostrarAgenda!),
                style: style,
                style2: style2),

            ...itemYesNoWithDate(
              title: "Comunicación:",
              value: activity.comunicar ?? false,
              dateTextPrev: "Comunicado el",
              date: activity.fechaComunicacion,
              style: style,
              style2: style2,
            ),

            SizedBox(height: Get.height < 750 ? 7 : 10),
            Text("Estudiantes:", style: style2),
            SizedBox(height: Get.height < 750 ? 3 : 5),
            Text(
                activity.estudiantes != null && activity.estudiantes!.isNotEmpty
                    ? "${activity.estudiantes!.length} estudiante${activity.estudiantes!.length == 1 ? "" : "s"}"
                    : "Todos(as)",
                style: style.copyWith(
                    color: Get.theme.colorScheme.onPrimaryContainer)),

            ...itemYesNoWithDate(
              title: "Los estudiantes entregan:",
              value: activity.entregar,
              date: activity.fechaEntrega,
              style: style,
              style2: style2,
            ),
            if (activity.entregar) ...[
              SizedBox(height: Get.height < 750 ? 3 : 5),
              Text(
                  "${tiempo["strTime"]} ${tiempo["time"]} ${timeValues[tiempo["type"]]!.substring(0, timeValues[tiempo["type"]]!.length - ((tiempo["time"]) == 1 ? tiempo["type"] == MyTime.months ? 2 : 1 : 0))}",
                  style: TextStyle(
                      fontSize: Get.height < 750 ? 10 : 12,
                      fontWeight: FontWeight.normal,
                      fontStyle: FontStyle.normal,
                      color: Get.theme.colorScheme.primary))
            ],

            ...itemYesNoWithDate(
              title: "La actividad se programa:",
              value: activity.programar,
              date: activity.fechaProgramacion,
              style: style,
              style2: style2,
            ),

            ...itemYesNo(
                title: "La actividad se califica:",
                value: activity.calificable,
                style: style,
                style2: style2),

            SizedBox(height: Get.height < 750 ? 7 : 10),
            Text("Modo de calificación:", style: style2),
            SizedBox(height: Get.height < 750 ? 3 : 5),

            Text(activity.modoCalificacion ?? "", style: style),

            ...itemYesNo(
                title: "Permitir subir archivos:",
                value: activity.archivos,
                style: style,
                style2: style2),
            ...itemYesNo(
                title: "Permitir realizar comentarios:",
                value: activity.comentarios,
                style: style,
                style2: style2),

            if (!(activity.estado ?? true)) ...[
              SizedBox(
                height: Get.height < 750 ? 7 : 10,
              ),
              ContainerTag(
                color: Get.theme.colorScheme.surface,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                child: Text(
                  "Inactiva",
                  style: TextStyle(
                      color: Get.theme.colorScheme.primaryContainer,
                      fontSize: Get.height < 750 ? 10 : 12),
                ),
              ),
            ]

            // if (activity.detalle.instruccionesArchivo != null)
          ],
        ),
      ),
    );
  }

  List<Widget> itemYesNo(
      {required String title,
      required bool value,
      required TextStyle style,
      required TextStyle style2}) {
    return [
      SizedBox(height: Get.height < 750 ? 7 : 10),
      Text(title, style: style2),
      SizedBox(height: Get.height < 750 ? 3 : 5),
      Text(value ? "Sí" : "No", style: style),
    ];
  }

  List<Widget> itemYesNoWithDate(
      {required String title,
      required bool value,
      String dateTextPrev = "",
      required DateTime? date,
      required TextStyle style,
      required TextStyle style2}) {
    return [
      SizedBox(height: Get.height < 750 ? 7 : 10),
      Text(title, style: style2),
      SizedBox(height: Get.height < 750 ? 3 : 5),
      Wrap(
        spacing: 5,
        children: [
          Text(value ? "Sí" : "No", style: style),
          if (value)
            Text(
                date != null
                    ? "($dateTextPrev ${date.day} de ${mapMonths[date.month]} del ${date.year} - ${DateFormat('HH:mm').format(date)})"
                    : "( Sin fecha de entrega )",
                style: style.copyWith(
                    color: Get.theme.colorScheme.onPrimaryContainer)),
        ],
      ),
    ];
  }
}
