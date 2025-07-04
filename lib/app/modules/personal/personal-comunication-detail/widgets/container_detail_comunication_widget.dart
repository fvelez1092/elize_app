import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/modules/personal/personal-comunication-detail/controllers/personal_comunication_detail_controller.dart';
import 'package:elize/app/modules/personal/personal-comunication-detail/widgets/info_people_comunication_widget.dart';
import 'package:elize/app/modules/personal/personal-comunication/controllers/personal_comunication_controller.dart';
import 'package:elize/app/modules/personal/personal-comunication/widgets/tags_comunications_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/file_html_widget.dart';
import 'package:elize/app/modules/widgets/modal_botton_personal.dart';
import 'package:elize/app/themes/dark_theme.dart';
import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ContainerDetailComunicationWidget extends StatelessWidget {
  ContainerDetailComunicationWidget(
      {
      // super.key,
      super.key,
      // required this.comunication,
      required this.loading});

  // final PersonalComunication comunication;
  final RxBool loading;
  final PersonalComunicationDetailController pc = Get.find();

  final TextStyle style = TextStyle(
      fontSize: Get.height < 750 ? 12 : 14,
      fontWeight: FontWeight.normal,
      color: Get.theme.colorScheme.onSecondary);
  final TextStyle style2 = TextStyle(
      fontSize: Get.height < 750 ? 12 : 14,
      fontWeight: FontWeight.w700,
      color: Get.theme.colorScheme.primaryContainer);
  @override
  Widget build(BuildContext context) {
    // var tiempo = getTiempo(
    //     activity.detalleEntrega.habilitarPlazoExtendido
    //         ? activity.detalleEntrega.fechaDeberExtendido!
    //         : activity.detalleEntrega.fechaEntrega,
    //     activity.detalleEntrega.fechaActual);
    // var now = DateTime.now();
    // var tiempo = pc.getComunication.fechaCreacion != null
    //     ? getTiempo(pc.getComunication.fechaCreacion!, now)
    //     : {"time": 0, "strTime": "", "type": MyTime.days};
    return InteractiveViewer(
      boundaryMargin: const EdgeInsets.all(5.0),
      minScale: 0.5,
      maxScale: 4.0,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Get.theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(15),
        ),
        padding: EdgeInsets.symmetric(
            horizontal: GlobalMemory.to.padding.left,
            vertical: GlobalMemory.to.padding.left),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(pc.getComunication.tipoComunicacion ?? "Tipo de comunicación",
                style: style2),
            SizedBox(height: Get.height < 750 ? 7 : 10),
            TagComunicationWidget(
              com: pc.getComunication,
              showPrioComplete: true,
            ),
            // if (pc.getComunication.fechaCreacion != null) ...[
            //   Text("Fecha de creación:", style: style2),
            //   SizedBox(height: Get.height < 750 ? 3 : 5),
            //   Text(
            //       "${mapDays[pc.getComunication.fechaCreacion!.weekday]!} ${pc.getComunication.fechaCreacion!.day} de ${mapMonths[pc.getComunication.fechaCreacion!.month]} del ${pc.getComunication.fechaCreacion!.year}, ${DateFormat("HH:mm:ss ").format(pc.getComunication.fechaCreacion!)}",
            //       style: style),
            //   SizedBox(height: Get.height < 750 ? 7 : 10)
            // ],
            if ((pc.getComunication.programado ?? false)) ...[
              SizedBox(height: Get.height < 750 ? 7 : 10),
              Text("Fecha de programación:", style: style2),
              SizedBox(height: Get.height < 750 ? 3 : 5),
              Obx(
                () => Skeletonizer(
                  enabled: loading.value,
                  child: Text(
                      pc.getComunication.fechaProgramacion == null
                          ? "Sin fecha de programación"
                          : "${mapDays[pc.getComunication.fechaProgramacion!.weekday]!} ${pc.getComunication.fechaProgramacion!.day} de ${mapMonths[pc.getComunication.fechaProgramacion!.month]} del ${pc.getComunication.fechaProgramacion!.year}, ${DateFormat("HH:mm:ss ").format(pc.getComunication.fechaProgramacion!)}",
                      style: style),
                ),
              ),
            ],
            // ...itemValue(
            //     title: "Fecha de programación:",
            //     value: loading.value
            //         ? ""
            //         : "${mapDays[pc.getComunication.fechaActualizacionEncabezado!.weekday]!} ${pc.getComunication.fechaActualizacionEncabezado!.day} de ${mapMonths[pc.getComunication.fechaActualizacionEncabezado!.month]} del ${pc.getComunication.fechaActualizacionEncabezado!.year}, ${DateFormat("HH:mm:ss ").format(pc.getComunication.fechaActualizacionEncabezado!)}"),
            // ...itemValue(title: "Forma de envío:", value: pc.getComunication.forma?.name ?? "sin forma"),
            // cursos
            // SizedBox(height: Get.height < 750 ? 7 : 10),
            // Text("Cursos", style: style2),
            // SizedBox(height: Get.height < 750 ? 3 : 5),
            // Text("Octavo - A [Matutino]", style: style),
            // SizedBox(height: Get.height < 750 ? 3 : 5),
            // Text("Noveno - B [Matutino]", style: style),

            SizedBox(height: Get.height < 750 ? 7 : 10),

            Text("Personas:", style: style2),
            if (pc.getComunication.totalReceptores == 1)
              SizedBox(height: Get.height < 750 ? 3 : 5),
            Obx(
              () => Skeletonizer(
                enabled: loading.value,
                child: Row(
                  children: [
                    Text(
                        // pc.getComunication.totalReceptores == 1
                        //     ?
                        pc.getComunication.nombreReceptor ??
                            "Receptor desconocido",
                        // : 'Grupal (${pc.getComunication.totalReceptores ?? 0})',
                        style: style),
                    const SizedBox(width: 5),
                    if (pc.getComunication.totalVistos != null &&
                        pc.getComunication.totalVistos != 0)
                      Row(
                        children: [
                          if (pc.getComunication.totalReceptores != 1) ...[
                            Text(
                              pc.getComunication.totalVistos?.toString() ?? "5",
                              style: style2.copyWith(
                                  color:
                                      Get.theme.colorScheme.onPrimaryContainer),
                            ),
                            const SizedBox(width: 2),
                          ],
                          // Icon(
                          //   Icons.checklist_rtl_outlined,
                          //   color: Get.theme.colorScheme.onPrimaryContainer,
                          //   size: Get.height < 700
                          //       ? 12
                          //       : Get.height < 750
                          //           ? 14
                          //           : 16,
                          // ),
                          SvgPicture.asset(
                            "assets/svgs/icons/check.svg",
                            fit: BoxFit.contain,
                            height: 10,
                            width: 10,
                            // color: Get.theme.colorScheme.primary,
                            // color: ColorsApp.red,
                          ),
                        ],
                      ),
                    if (pc.getComunication.totalReceptores != 1) ...[
                      const SizedBox(width: 5),
                      // icon button por view students
                      SizedBox(
                        width: 150,
                        height: 35,
                        child: TextButton(
                          style: ButtonStyle(

                              // padding: MaterialStateProperty.all(const EdgeInsets.all(20)),
                              backgroundColor: WidgetStateProperty.all(
                                  Get.theme.colorScheme.onPrimaryContainer),
                              foregroundColor: WidgetStateProperty.all(
                                  Get.theme.colorScheme.surface)),
                          // backgroundColor: Get.theme.colorScheme.onPrimaryContainer,
                          onPressed: () => modalBottomViewStudents(context,
                              students:
                                  pc.getComunication.comunicacionesDetalle!,
                              info: InfoPeopleComunicationWidget(
                                  read: pc.getComunication.totalVistos ?? 0,
                                  movil: pc.getComunication.totalMovil ?? 0,
                                  web: pc.getComunication.totalWeb ?? 0,
                                  dontRead:
                                      pc.getComunication.totalNoVistos ?? 0)),
                          child: Text(pc.getComunication.isPersonal == null
                              ? Get.find<PersonalComunicationController>()
                                      .isPersonal
                                  ? "ver personal"
                                  : "ver estudiantes"
                              : pc.getComunication.isPersonal!
                                  ? "ver personal"
                                  : "ver estudiantes"),
                          // text: "ver personas",
                          // fontSize: 12,
                        ),
                      )
                    ]
                  ],
                ),
              ),
            ),
            ...itemValue(
                title: "Asunto:",
                value: pc.getComunication.asunto ?? "sin asunto"),
            // detalle
            // ...itemValue(title: "Detalle:", value: "Detalle de la comunicación"),

            SizedBox(height: Get.height < 750 ? 7 : 10),
            Text("Detalle:", style: style2),
            SizedBox(height: Get.height < 750 ? 3 : 5),
            Obx(
              () => Skeletonizer(
                  enabled: loading.value,
                  child: SelectionArea(
                    child: HtmlWidget(
                      pc.getComunication.detalle ?? "sin detalle",
                      textStyle: style,
                    ),
                  )),
            ),
            // archjivos
            // ...itemValue(title: "Archivos:", value: "Archivo de la comunicación"),
            if ((pc.getComunication.archivos ?? false)) ...[
              SizedBox(height: Get.height < 750 ? 7 : 10),
              Text("Archivos:", style: style2),
              SizedBox(height: Get.height < 750 ? 3 : 5),
              Obx(
                () => Skeletonizer(
                  enabled: loading.value,
                  child: pc.getComunication.archivosDetalle == null
                      ? Text("sin archivos", style: style)
                      : Wrap(
                          children: pc.getComunication.archivosDetalle!
                              .map(
                                (element) => FileHtmlWidget(
                                  name: element.nombre,
                                  urlFile: element.path,
                                  margin: const EdgeInsets.only(bottom: 10),
                                  isDark: true,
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
                    "${mapDays[pc.getComunication.fechaCreacion!.weekday]!} ${pc.getComunication.fechaCreacion!.day} de ${mapMonths[pc.getComunication.fechaCreacion!.month]} del ${pc.getComunication.fechaCreacion!.year}, ${DateFormat("HH:mm:ss ").format(pc.getComunication.fechaCreacion!)}"),

            if (pc.comunication.fechaCaducidad != null) ...[
              const SizedBox(height: 10),
              Text(
                formatDate(
                  initialText:
                      _getCloseMessageText(pc.comunication.fechaCaducidad!),
                  date: pc.comunication.fechaCaducidad!,
                ),
                style: TextStyle(
                    color: _isDatePast(pc.comunication.fechaCaducidad!)
                        ? ColorsApp.success
                        : Get.theme.colorScheme.primaryContainer,
                    fontStyle: FontStyle.italic),
              ),
            ]

            // modificacion
            // Obx(() => !loading.value && pc.getComunication.fechaActualizacionEncabezado != null
            //     ? Column(
            //         crossAxisAlignment: CrossAxisAlignment.start,
            //         children: [
            //           SizedBox(height: Get.height < 750 ? 7 : 10),
            //           Text("Modificado:", style: style2),
            //           SizedBox(height: Get.height < 750 ? 3 : 5),
            //           SelectableText(
            //               "${mapDays[pc.getComunication.fechaActualizacionEncabezado!.weekday]!} ${pc.getComunication.fechaActualizacionEncabezado!.day} de ${mapMonths[pc.getComunication.fechaActualizacionEncabezado!.month]} del ${pc.getComunication.fechaActualizacionEncabezado!.year}, ${DateFormat("HH:mm:ss ").format(pc.getComunication.fechaActualizacionEncabezado!)}",
            //               style: style),
            //         ],
            //       )
            //     : const SizedBox.shrink()),

            // estado
            // ...itemValue(title: "Estado:", value: "Estado de la comunicación"),
          ],
        ),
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
          child: SelectableText(value, style: style),
        ),
      ),
    ];
  }

  /// Determina si la fecha de caducidad ya pasó
  bool _isDatePast(DateTime fechaCaducidad) {
    return DateTime.now().isAfter(fechaCaducidad);
  }

  /// Obtiene el texto apropiado para el mensaje de cierre
  String _getCloseMessageText(DateTime fechaCaducidad) {
    bool isPast = _isDatePast(fechaCaducidad);

    if (isPast) {
      return "La comunicación se cerró el";
    } else {
      return "La comunicación se cerrará automáticamente el";
    }
  }
}
