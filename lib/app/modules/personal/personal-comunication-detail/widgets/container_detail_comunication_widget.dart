import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/modules/personal/personal-comunication-detail/controllers/personal_comunication_detail_controller.dart';
import 'package:elize/app/modules/personal/personal-comunication-detail/widgets/info_people_comunication_widget.dart';
import 'package:elize/app/modules/personal/personal-comunication/controllers/personal_comunication_controller.dart';
import 'package:elize/app/modules/personal/personal-comunication/widgets/tags_comunications_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/file_html_widget.dart';
import 'package:elize/app/modules/widgets/modal_botton_personal.dart';
import 'package:elize/app/themes/dark_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ContainerDetailComunicationWidget extends StatelessWidget {
  ContainerDetailComunicationWidget({
    super.key,
    required this.loading,
    required this.controller, // Recibir controller como parámetro
  });

  final RxBool loading;
  final PersonalComunicationDetailController
      controller; // Controller pasado como parámetro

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
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    var esEnviado =
        controller.getComunication.categoria?.toLowerCase() == "enviados";
    var totalVistos = controller.getComunication.totalVistos ?? 0;

    bool mostrarTotalVistos = totalVistos != 0 && esEnviado;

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
            Text(
                controller.getComunication.tipoComunicacion ??
                    "Tipo de comunicación",
                style: style2),
            SizedBox(height: Get.height < 750 ? 7 : 10),
            Obx(() => Skeletonizer(
                  enabled: loading.value,
                  child: TagComunicationWidget(
                    com: controller.getComunication,
                    showPrioComplete: true,
                  ),
                )),
            //TagComunicationWidget(
            //  com: controller.getComunication,
            //  showPrioComplete: true,
            //),
            // if (controller.getComunication.fechaCreacion != null) ...[
            //   Text("Fecha de creación:", style: style2),
            //   SizedBox(height: Get.height < 750 ? 3 : 5),
            //   Text(
            //       "${mapDays[controller.getComunication.fechaCreacion!.weekday]!} ${controller.getComunication.fechaCreacion!.day} de ${mapMonths[controller.getComunication.fechaCreacion!.month]} del ${controller.getComunication.fechaCreacion!.year}, ${DateFormat("HH:mm:ss ").format(controller.getComunication.fechaCreacion!)}",
            //       style: style),
            //   SizedBox(height: Get.height < 750 ? 7 : 10)
            // ],
            if ((controller.getComunication.programado ?? false)) ...[
              SizedBox(height: Get.height < 750 ? 7 : 10),
              Text("Fecha de programación:", style: style2),
              SizedBox(height: Get.height < 750 ? 3 : 5),
              Obx(
                () => Skeletonizer(
                  enabled: loading.value,
                  child: Text(
                      controller.getComunication.fechaProgramacion == null
                          ? "Sin fecha de programación"
                          : "${mapDays[controller.getComunication.fechaProgramacion!.weekday]!} ${controller.getComunication.fechaProgramacion!.day} de ${mapMonths[controller.getComunication.fechaProgramacion!.month]} del ${controller.getComunication.fechaProgramacion!.year}, ${DateFormat("HH:mm:ss ").format(controller.getComunication.fechaProgramacion!)}",
                      style: style),
                ),
              ),
            ],
            // ...itemValue(
            //     title: "Fecha de programación:",
            //     value: loading.value
            //         ? ""
            //         : "${mapDays[controller.getComunication.fechaActualizacionEncabezado!.weekday]!} ${controller.getComunication.fechaActualizacionEncabezado!.day} de ${mapMonths[controller.getComunication.fechaActualizacionEncabezado!.month]} del ${controller.getComunication.fechaActualizacionEncabezado!.year}, ${DateFormat("HH:mm:ss ").format(controller.getComunication.fechaActualizacionEncabezado!)}"),
            // ...itemValue(title: "Forma de envío:", value: controller.getComunication.forma?.name ?? "sin forma"),
            // cursos
            // SizedBox(height: Get.height < 750 ? 7 : 10),
            // Text("Cursos", style: style2),
            // SizedBox(height: Get.height < 750 ? 3 : 5),
            // Text("Octavo - A [Matutino]", style: style),
            // SizedBox(height: Get.height < 750 ? 3 : 5),
            // Text("Noveno - B [Matutino]", style: style),

            SizedBox(height: Get.height < 750 ? 7 : 10),

            Text("Personas:", style: style2),
            // if (controller.getComunication.totalReceptores == 1)
            if (controller.getComunication.totalReceptores == 1)
              SizedBox(height: Get.height < 750 ? 3 : 5),

            Obx(
              () => Skeletonizer(
                enabled: loading.value,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start, // nuevo
                  children: [
                    // Contiene el nombre del receptor
                    Row(children: [
                      Wrap(spacing: 8, runSpacing: 4, children: [
                        // Espacio limitado para el nombre
                        ConstrainedBox(
                          constraints: BoxConstraints(
                            maxWidth: Get.width * 0.7, // Limitar el ancho
                          ),
                          child: Text(
                              controller.getComunication.nombreReceptor ??
                                  "Receptor desconocido",
                              style: style,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 2),
                        ),
                      ]),
                      // Mostrar las estadísticas de la comunicación
                      if (mostrarTotalVistos) ...[
                        const SizedBox(width: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          // Conjunto de número de vistos + el símbolo de doble check
                          children: [
                            if (controller.getComunication.totalReceptores !=
                                1) ...[
                              Text(
                                controller.getComunication.totalVistos
                                        ?.toString() ??
                                    "5",
                                style: style2.copyWith(
                                    color: Get
                                        .theme.colorScheme.onPrimaryContainer),
                              ),
                              const SizedBox(width: 2),
                            ],
                            SvgPicture.asset(
                              "assets/svgs/icons/check.svg",
                              fit: BoxFit.contain,
                              height: 10,
                              width: 10,
                            ),
                            SizedBox(width: 4),
                            if (controller.getComunication.totalReceptores !=
                                1) ...[
                              const SizedBox(width: 12),
                              // Botón para ver estadísticas detalladas
                              esEnviado
                                  ? SizedBox(
                                      width: 150,
                                      height: 35,
                                      child: getButtonViewStudents(context),
                                    )
                                  : const SizedBox.shrink(),
                            ],
                          ],
                        ),
                      ],
                    ]),
                    if (mostrarTotalVistos &&
                        controller.getComunication.totalReceptores == 1) ...[
                      const SizedBox(width: 12),
                      // Botón para ver estadísticas detalladas
                      esEnviado
                          ? Column(children: [
                              SizedBox(
                                height: 8,
                              ),
                              SizedBox(
                                width: 150,
                                height: 35,
                                child: getButtonViewStudents(context),
                              )
                            ])
                          : const SizedBox.shrink(),
                    ],
                  ],
                ),
              ),
            ),
            ...itemValue(
                title: "Asunto:",
                value: controller.getComunication.asunto ?? "sin asunto"),

            SizedBox(height: Get.height < 750 ? 7 : 10),
            Text("Detalle:", style: style2),
            SizedBox(height: Get.height < 750 ? 3 : 5),
            Obx(
              () => Skeletonizer(
                enabled: loading.value,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: Get.height < 750 ? 16 : 18, // Altura mínima igual a una línea de texto
                  ),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: loading.value
                        ? Text(
                            "Cargando detalle de la comunicación...", // Texto para que el skeleton sea visible
                            style: style,
                          )
                        : (controller.getComunication.detalle == null ||
                                controller.getComunication.detalle!.trim().isEmpty)
                            ? SizedBox(
                                height: Get.height < 750 ? 16 : 18, // Espacio mínimo si no hay detalle
                              )
                            : SelectionArea(
                                child: HtmlWidget(
                                  controller.getComunication.detalle!,
                                  textStyle: style,
                                ),
                              ),
                  ),
                ),
              ),
            ),
                
            if ((controller.getComunication.tieneArchivos ?? false)) ...[
              SizedBox(height: Get.height < 750 ? 7 : 10),
              Text("Archivos:", style: style2),
              SizedBox(height: Get.height < 750 ? 3 : 5),
              Obx(
                () => Skeletonizer(
                  enabled: loading.value,
                  child: controller.getComunication.archivos == null
                      ? Text("sin archivos", style: style)
                      : Wrap(
                          children: controller.getComunication.archivos!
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
                    "${mapDays[controller.getComunication.fechaCreacion!.weekday]!} ${controller.getComunication.fechaCreacion!.day} de ${mapMonths[controller.getComunication.fechaCreacion!.month]} del ${controller.getComunication.fechaCreacion!.year}, ${DateFormat("HH:mm:ss ").format(controller.getComunication.fechaCreacion!)}"),

            if (controller.comunication.fechaCaducidad != null) ...[
              const SizedBox(height: 10),
              Text(
                formatDate(
                  initialText: _getCloseMessageText(
                      controller.comunication.fechaCaducidad!),
                  date: controller.comunication.fechaCaducidad!,
                ),
                style: TextStyle(
                    color: _isDatePast(controller.comunication.fechaCaducidad!)
                        ? ColorsApp.success
                        : Get.theme.colorScheme.primaryContainer,
                    fontStyle: FontStyle.italic),
              ),
            ]

            // modificacion
            // Obx(() => !loading.value && controller.getComunication.fechaActualizacionEncabezado != null
            //     ? Column(
            //         crossAxisAlignment: CrossAxisAlignment.start,
            //         children: [
            //           SizedBox(height: Get.height < 750 ? 7 : 10),
            //           Text("Modificado:", style: style2),
            //           SizedBox(height: Get.height < 750 ? 3 : 5),
            //           SelectableText(
            //               "${mapDays[controller.getComunication.fechaActualizacionEncabezado!.weekday]!} ${controller.getComunication.fechaActualizacionEncabezado!.day} de ${mapMonths[controller.getComunication.fechaActualizacionEncabezado!.month]} del ${controller.getComunication.fechaActualizacionEncabezado!.year}, ${DateFormat("HH:mm:ss ").format(controller.getComunication.fechaActualizacionEncabezado!)}",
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

  TextButton getButtonViewStudents(BuildContext context) {
    return TextButton(
      style: ButtonStyle(
          backgroundColor:
              WidgetStateProperty.all(Get.theme.colorScheme.onPrimaryContainer),
          foregroundColor:
              WidgetStateProperty.all(Get.theme.colorScheme.surface)),
      onPressed: () => modalBottomViewStudents(context,
          students: controller.getComunication.comunicacionesDetalle ?? [],
          info: InfoPeopleComunicationWidget(
              read: controller.getComunication.totalVistos ?? 0,
              movil: controller.getComunication.totalMovil ?? 0,
              web: controller.getComunication.totalWeb ?? 0,
              dontRead: controller.getComunication.totalNoVistos ?? 0)),
      child: Text(controller.getComunication.totalReceptores == 1
          ? "ver estado"
          : controller.getComunication.isPersonal == null
              ? Get.find<PersonalComunicationController>().isPersonal
                  ? "ver personal"
                  : "ver estudiantes"
              : controller.getComunication.isPersonal!
                  ? "ver personal"
                  : "ver estudiantes"),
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
