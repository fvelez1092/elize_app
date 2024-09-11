import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/modules/personal/personal-comunication-detail/controllers/personal_comunication_detail_controller.dart';
import 'package:elize/app/modules/personal/personal-comunication-detail/widgets/info_people_comunication_widget.dart';
import 'package:elize/app/modules/personal/personal-comunication/widgets/tags_comunications_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/file_html_widget.dart';
import 'package:elize/app/modules/widgets/item_splash_widget.dart';
import 'package:elize/app/modules/widgets/modal_botton_personal.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ContainerDetailComunicationWidget extends StatelessWidget {
  ContainerDetailComunicationWidget({
    super.key,
    // super.key, required this.comunication, required this.loading
  });

  final PersonalComunicationDetailController pc = Get.find();

  final TextStyle style = TextStyle(
      fontSize: Get.height < 750 ? 12 : 14, fontWeight: FontWeight.normal, color: Get.theme.colorScheme.onSecondary);
  final TextStyle style2 = TextStyle(
      fontSize: Get.height < 750 ? 12 : 14, fontWeight: FontWeight.w700, color: Get.theme.colorScheme.primaryContainer);
  @override
  Widget build(BuildContext context) {
    final PersonalComunication comunication = pc.comunication;
    final RxBool loading = pc.isLoading;
    // var tiempo = getTiempo(
    //     activity.detalleEntrega.habilitarPlazoExtendido
    //         ? activity.detalleEntrega.fechaDeberExtendido!
    //         : activity.detalleEntrega.fechaEntrega,
    //     activity.detalleEntrega.fechaActual);
    // var now = DateTime.now();
    // var tiempo = comunication.fechaCreacion != null
    //     ? getTiempo(comunication.fechaCreacion!, now)
    //     : {"time": 0, "strTime": "", "type": MyTime.days};
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(15),
      ),
      padding: EdgeInsets.symmetric(horizontal: GlobalMemory.to.padding.left, vertical: GlobalMemory.to.padding.left),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(comunication.tipoComunicacion ?? "Tipo de comunicación", style: style2),
          SizedBox(height: Get.height < 750 ? 7 : 10),
          TagComunicationWidget(com: comunication),
          // if (comunication.fechaCreacion != null) ...[
          //   Text("Fecha de creación:", style: style2),
          //   SizedBox(height: Get.height < 750 ? 3 : 5),
          //   Text(
          //       "${mapDays[comunication.fechaCreacion!.weekday]!} ${comunication.fechaCreacion!.day} de ${mapMonths[comunication.fechaCreacion!.month]} del ${comunication.fechaCreacion!.year}, ${DateFormat("HH:mm:ss ").format(comunication.fechaCreacion!)}",
          //       style: style),
          //   SizedBox(height: Get.height < 750 ? 7 : 10)
          // ],
          if ((comunication.programado ?? false)) ...[
            SizedBox(height: Get.height < 750 ? 7 : 10),
            Text("Fecha de programación:", style: style2),
            SizedBox(height: Get.height < 750 ? 3 : 5),
            Obx(
              () => Skeletonizer(
                enabled: loading.value,
                child: Text(
                    comunication.fechaProgramacion == null
                        ? "Sin fecha de programación"
                        : "${mapDays[comunication.fechaProgramacion!.weekday]!} ${comunication.fechaProgramacion!.day} de ${mapMonths[comunication.fechaProgramacion!.month]} del ${comunication.fechaProgramacion!.year}, ${DateFormat("HH:mm:ss ").format(comunication.fechaProgramacion!)}",
                    style: style),
              ),
            ),
          ],
          // ...itemValue(
          //     title: "Fecha de programación:",
          //     value: loading.value
          //         ? ""
          //         : "${mapDays[comunication.fechaActualizacionEncabezado!.weekday]!} ${comunication.fechaActualizacionEncabezado!.day} de ${mapMonths[comunication.fechaActualizacionEncabezado!.month]} del ${comunication.fechaActualizacionEncabezado!.year}, ${DateFormat("HH:mm:ss ").format(comunication.fechaActualizacionEncabezado!)}"),
          // ...itemValue(title: "Forma de envío:", value: comunication.forma?.name ?? "sin forma"),
          // cursos
          // SizedBox(height: Get.height < 750 ? 7 : 10),
          // Text("Cursos", style: style2),
          // SizedBox(height: Get.height < 750 ? 3 : 5),
          // Text("Octavo - A [Matutino]", style: style),
          // SizedBox(height: Get.height < 750 ? 3 : 5),
          // Text("Noveno - B [Matutino]", style: style),

          SizedBox(height: Get.height < 750 ? 7 : 10),

          Text("Personas:", style: style2),
          SizedBox(height: Get.height < 750 ? 3 : 5),
          Row(
            children: [
              Text(
                  comunication.idforma == 2
                      ? comunication.nombreReceptor ?? "Receptor desconocido"
                      : 'Grupal (${comunication.totalReceptores ?? 0})',
                  style: style),
              const SizedBox(width: 5),
              if (comunication.totalVistos != null && comunication.totalVistos != 0)
                Row(
                  children: [
                    if (comunication.idforma != 2) ...[
                      Text(
                        comunication.totalVistos?.toString() ?? "5",
                        style: style2.copyWith(color: Get.theme.colorScheme.onPrimaryContainer),
                      ),
                      const SizedBox(width: 2),
                    ],
                    Icon(
                      Icons.checklist_rtl_outlined,
                      color: Get.theme.colorScheme.onPrimaryContainer,
                      size: Get.height < 700
                          ? 12
                          : Get.height < 750
                              ? 14
                              : 16,
                    ),
                  ],
                ),
              if (comunication.idforma != 2) ...[
                const SizedBox(width: 5),
                // icon button por view students
                ItemSplashWidget(
                  onTap: () => modalBottomViewStudents(context,
                      students: [], info: const InfoPeopleComunicationWidget(read: 12, movil: 1, web: 1, dontRead: 10)),
                  decoration: BoxDecoration(
                    color: Get.theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: Icon(
                      Icons.remove_red_eye_outlined,
                      color: Get.theme.colorScheme.onPrimaryContainer,
                      size: Get.height < 700
                          ? 14
                          : Get.height < 750
                              ? 15
                              : 16,
                    ),
                  ),
                ),
              ]
            ],
          ),
          ...itemValue(title: "Asunto:", value: comunication.asunto ?? "sin asunto"),
          // detalle
          // ...itemValue(title: "Detalle:", value: "Detalle de la comunicación"),

          SizedBox(height: Get.height < 750 ? 7 : 10),
          Text("Detalle:", style: style2),
          SizedBox(height: Get.height < 750 ? 3 : 5),
          Obx(
            () => Skeletonizer(
              enabled: loading.value,
              child: Text(comunication.detalle ?? "Sin detalle", style: style),
            ),
          ),
          // archjivos
          // ...itemValue(title: "Archivos:", value: "Archivo de la comunicación"),
          if ((comunication.archivos ?? false)) ...[
            SizedBox(height: Get.height < 750 ? 7 : 10),
            Text("Fecha de programación:", style: style2),
            SizedBox(height: Get.height < 750 ? 3 : 5),
            Obx(
              () => Skeletonizer(
                enabled: loading.value,
                child: comunication.archivosDetalle != null
                    ? Text("sin archivos", style: style)
                    : Wrap(
                        children: comunication.archivosDetalle!
                            .map(
                              (element) => FileHtmlWidget(
                                name: element.nombre,
                                urlFile: element.path,
                                margin: const EdgeInsets.only(bottom: 10),
                                isDark: false,
                              ),
                            )
                            .toList(),
                      ),
              ),
            ),
          ],

          // ccreado

          ...itemValue(
              title: "Creado:",
              value:
                  "${mapDays[comunication.fechaCreacion!.weekday]!} ${comunication.fechaCreacion!.day} de ${mapMonths[comunication.fechaCreacion!.month]} del ${comunication.fechaCreacion!.year}, ${DateFormat("HH:mm:ss ").format(comunication.fechaCreacion!)}"),
          // modificacion
          ...itemValue(title: "Modificado:", value: "Modificación de la comunicación"),
          // estado
          ...itemValue(title: "Estado:", value: "Estado de la comunicación"),

          //       , style: style, style2: style2),
          // Text("Nombre:", style: style2),
          // SizedBox(height: Get.height < 750 ? 3 : 5),
          // Text("${activity.nombre}", style: style),
          // SizedBox(height: Get.height < 750 ? 7 : 10),

          // if (activity.instrucciones != null && activity.instrucciones!.isNotEmpty ||
          //     activity.instruccionesArchivo != null) ...[
          //   Text("Instrucciones:", style: style2),
          //   if (activity.instrucciones != null && activity.instrucciones!.isNotEmpty) ...[
          //     SizedBox(height: Get.height < 750 ? 3 : 5),
          //     HtmlWidget(activity.instrucciones ?? "sin instrucciones", textStyle: style),
          //   ],
          //   if (activity.instruccionesArchivo != null) ...[
          //     SizedBox(height: Get.height < 750 ? 7 : 10),

          //     FileHtmlWidget(
          //       name: activity.instruccionesArchivo!.nombre,
          //       urlFile: activity.instruccionesArchivo!.path,
          //       isDark: false,
          //     )
          //   ],
          // ],

          // ...itemYesNo(
          //     title: "Mostrar en la agenda virtual:",
          //     value: (activity.mostrarAgenda != null && activity.mostrarAgenda!),
          //     style: style,
          //     style2: style2),

          // ...itemYesNoWithDate(
          //   title: "Comunicación:",
          //   value: activity.comunicar ?? false,
          //   dateTextPrev: "Comunicado el",
          //   date: activity.fechaComunicacion,
          //   style: style,
          //   style2: style2,
          // ),

          // SizedBox(height: Get.height < 750 ? 7 : 10),
          // Text("Estudiantes:", style: style2),
          // SizedBox(height: Get.height < 750 ? 3 : 5),
          // Text(
          //     activity.estudiantes != null && activity.estudiantes!.isNotEmpty
          //         ? "${activity.estudiantes!.length} estudiante${activity.estudiantes!.length == 1 ? "" : "s"}"
          //         : "Todos(as)",
          //     style: style.copyWith(color: Get.theme.colorScheme.onPrimaryContainer)),

          // ...itemYesNoWithDate(
          //   title: "Los estudiantes entregan:",
          //   value: activity.entregar,
          //   date: activity.fechaEntrega,
          //   style: style,
          //   style2: style2,
          // ),
          // if (activity.entregar) ...[
          //   SizedBox(height: Get.height < 750 ? 3 : 5),
          //   Text(
          //       "${tiempo["strTime"]} ${tiempo["time"]} ${timeValues[tiempo["type"]]!.substring(0, timeValues[tiempo["type"]]!.length - ((tiempo["time"]) == 1 ? tiempo["type"] == MyTime.months ? 2 : 1 : 0))}",
          //       style: TextStyle(
          //           fontSize: Get.height < 750 ? 10 : 12,
          //           fontWeight: FontWeight.normal,
          //           fontStyle: FontStyle.normal,
          //           color: Get.theme.colorScheme.primary))
          // ],

          // ...itemYesNoWithDate(
          //   title: "La actividad se programa:",
          //   value: activity.programar,
          //   date: activity.fechaProgramacion,
          //   style: style,
          //   style2: style2,
          // ),

          // ...itemYesNo(title: "La actividad se califica:", value: activity.calificable, style: style, style2: style2),

          // SizedBox(height: Get.height < 750 ? 7 : 10),
          // Text("Modo de calificación:", style: style2),
          // SizedBox(height: Get.height < 750 ? 3 : 5),

          // Text(activity.modoCalificacion ?? "", style: style),

          // ...itemYesNo(title: "Permitir subir archivos:", value: activity.archivos, style: style, style2: style2),
          // ...itemYesNo(
          //     title: "Permitir realizar comentarios:", value: activity.comentarios, style: style, style2: style2),

          // if (!(activity.estado ?? true)) ...[
          //   SizedBox(
          //     height: Get.height < 750 ? 7 : 10,
          //   ),
          //   ContainerTag(
          //     color: Get.theme.colorScheme.surface,
          //     padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          //     child: Text(
          //       "Inactiva",
          //       style: TextStyle(color: Get.theme.colorScheme.primaryContainer, fontSize: Get.height < 750 ? 10 : 12),
          //     ),
          //   ),
          // ]

          // if (activity.detalle.instruccionesArchivo != null)
        ],
      ),
    );
  }

  List<Widget> itemValue({
    required String title,
    required String value,
  }) {
    return [
      SizedBox(height: Get.height < 750 ? 7 : 10),
      Text(title, style: style2),
      SizedBox(height: Get.height < 750 ? 3 : 5),
      Obx(
        () => Skeletonizer(
          enabled: loading.value,
          child: Text(value, style: style),
        ),
      ),
    ];
  }
}
