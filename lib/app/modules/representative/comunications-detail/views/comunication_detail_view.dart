import 'package:elize/app/helper.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/file_html_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
// ignore: depend_on_referenced_packages
import 'package:intl/intl.dart';

// import 'package:flutter_html/flutter_html.dart';

import '../controllers/comunication_detail_controller.dart';

class ComunicationDetailView extends GetView<ComunicationDetailController> {
  const ComunicationDetailView({super.key});

  // void _loadHistory() async {
  //   final history = controller.comunication.respuestas!.map((m) => ChatMessage(
  //       fn: controller.fn,
  //       idMessage: m.id!,
  //       nombre: m.nombres ?? "desconocido",
  //       isMyMessage: m.respuestaDocente == true ? false : true,
  //       text: m.comentario ?? "no se encontro el mensaje",
  //       animationController: AnimationController(vsync: this, duration: const Duration(milliseconds: 300))..forward()));
  //   // setState(() {
  //   // messagesWidget.insertAll(0, history);
  //   for (var element in history) {
  //     controller.messagesWidget.insert(0, element);
  //   }
  //   // });
  // }

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    // final controller =
    //     Get.put<ComunicationDetailController>(ComunicationDetailController());
    return PopScope(
      canPop: false,
      onPopInvoked: (value) {
        if (value) return;
        !controller.isLoading.value ? Get.back() : null;
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: Colors.transparent,
        floatingActionButton: Obx(() {
          // Todo se maneja en el controlador
          bool shouldShow = controller.shouldShowFloatingButton();
          bool isLoadingState = controller.isLoading.value;

          if (!shouldShow) return const SizedBox.shrink();

          return FloatingActionButton(
            onPressed: isLoadingState
                ? null
                : () => Get.toNamed(Routes.comunicationChat,
                    arguments: controller.comunication),
            backgroundColor: Get.theme.colorScheme.primary,
            child: Icon(
              Icons.chat_outlined,
              color: Get.theme.colorScheme.surface,
            ),
          );
        }),
        body: SafeArea(
          child: Column(children: [
            MyAppBarWidget(
              onPressedBack: () => Get.back(),
              text: "Comunicación",
              showChangeRepresentative: false,
            ),
            // const SizedBox(height: 10),
            // !(controller.comunication.respuesta ?? false)
            // ?
            Expanded(child: containerMain())
            // : Container(
            //     margin: EdgeInsets.symmetric(horizontal: GlobalMemory.to.padding.left),
            //     // height: Get.height - 180,
            //     child: ExpansionTile(
            //         // maintainState: false,
            //         initiallyExpanded: true,
            //         // controller: controller.controllerExpantioTile,
            //         title: Text(
            //             'tipo: ${controller.comunication.tipoComunicacion} asunto : ${controller.comunication.asunto!}'),
            //         children: [
            //           Container(
            //               constraints:
            //                   BoxConstraints(maxHeight: Get.height < 730 ? Get.height / 4 : Get.height / 3),
            //               child: SingleChildScrollView(child: widgetDetail()))
            //         ]),
            //   ),
            // Expanded(
            //   child: Obx(
            //     () => !controller.isLoading.value && controller.messagesWidget.isNotEmpty
            //         ? ListView.builder(
            //             physics: const BouncingScrollPhysics(),
            //             itemCount: controller.messagesWidget.length,
            //             reverse: true,
            //             itemBuilder: (_, i) => controller.messagesWidget[i],
            //           )
            //         : const SizedBox.shrink(),
            //   ),
            // ),

            // controller.comunication.respuesta!
            //     ? InputBoxChatWidget(
            //         onTap: () {
            //           controller.controllerExpantioTile.collapse();
            //         },
            //         focusNode: controller.fn,
            //         handleSubmitted: (value) async {
            //           controller.fn.unfocus();
            //           controller.messagesWidget.insert(
            //               0,
            //               ChatMessage(
            //                   fn: controller.fn,
            //                   idMessage: 0,
            //                   nombre: dashboardController.modules.nombresUsuario,
            //                   isMyMessage: true,
            //                   text: value,
            //                   animationController:
            //                       AnimationController(vsync: this, duration: const Duration(milliseconds: 300))
            //                         ..forward()));
            //           var valid = await controller.sendComunication(value);
            //           if (!valid) {
            //             controller.messagesWidget.removeAt(0);
            //             // messagesWidget.refresh();
            //           }
            //         })
            //     : const SizedBox.shrink()
          ]),
        ),
        // floatingActionButton: Obx(
        //   () => !controller.showTextArea.value &&
        //           controller.comunication.respuesta
        //       ? FloatingActionButton(
        //           onPressed: () async {
        //             controller.showTextArea.value = true;
        //             await 0.1.delay();
        //             scrollcontroller.animateTo(
        //                 scrollcontroller.position.maxScrollExtent,
        //                 duration: const Duration(milliseconds: 200),
        //                 curve: Curves.ease);
        //           },
        //           child: Icon(
        //             Icons.edit_outlined,
        //             color: Get.theme.primaryColor,
        //           ),
        //         )
        //       : const SizedBox.shrink(),
        // ),
      ),
    );
  }

  BodyWidget containerMain() {
    return BodyWidget(
      // sc: scrollcontroller,
      // reverse: true,
      children: [
        widgetDetail(),

        // Obx(() => controller.showTextArea.value
        //     ? Column(
        //         // mainAxisSize: MainAxisSize.max,
        //         // mainAxisAlignment: MainAxisAlignment.start,
        //         crossAxisAlignment: CrossAxisAlignment.start,
        //         children: [
        //           const SizedBox(
        //             height: 10,
        //           ),
        //           Text(
        //             "Escribe tu respuesta:",
        //             style: TextStyle(
        //               fontSize: Get.height < 750 ? 12 : 14,
        //               // letterSpacing: 1,
        //               color: Get.theme.colorScheme.primaryContainer,
        //               fontWeight: FontWeight.w700,
        //             ),
        //           ),
        //           const SizedBox(
        //             height: 10,
        //           ),

        //           const SizedBox(
        //             height: 10,
        //           ),
        //           Row(
        //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //             // mainAxisSize: MainAxisSize.max,
        //             children: [
        //               MyButtonWidget(
        //                 onPressed: () {
        //                   controller.textResponseController.clear();
        //                   controller.showTextArea.value = false;
        //                 },
        //                 text: "cancelar",
        //                 width: Get.width / 3,
        //               ),
        //               MyButtonWidget(
        //                 onPressed: controller.sentComunication,
        //                 text: "enviar",
        //                 width: Get.width / 3,
        //               ),
        //             ],
        //           ),
        //           const SizedBox(
        //             height: 20,
        //           ),
        //         ],
        //       )
        //     : const SizedBox.shrink())
      ],
    );
  }

  ContainerSectionWidget widgetDetail() {
    bool soyEmisor = controller.comunication.idEmisor ==
        dashboardController.modules.idpersonaEstudiante;

    return ContainerSectionWidget(
      children: [
        Text(
          controller.comunication.tipo!,
          style: TextStyle(
            fontSize: Get.height < 750 ? 14 : 16,
            color: Get.theme.colorScheme.primaryContainer,
            fontWeight: FontWeight.bold,
            // letterSpacing: 1,
          ),
        ),
        SizedBox(
          height: Get.height < 750 ? 5 : 7,
        ),
        Text(
          soyEmisor ? "DESTINATARIO: " : "REMITENTE: ",
          style: TextStyle(
            fontSize: Get.height < 750 ? 11 : 13,
            color: Get.theme.colorScheme.primaryContainer,
            fontWeight: FontWeight.bold,
            // letterSpacing: 1,
          ),
        ),
        Obx(
          () => !controller.isLoading.value &&
                  controller.comunication.emisor != null
              ? Text(
                  controller.comunication.idEmisor ==
                          dashboardController.modules.idpersonaEstudiante
                      ? controller.comunication.nombreReceptor ?? ''
                      : controller.comunication.emisor ?? '',
                  style: TextStyle(
                    fontSize: Get.height < 750 ? 11 : 13,
                    // letterSpacing: 1,
                    color: Get.theme.colorScheme.onSurface,
                    // fontWeight: FontWeight.w600,
                  ),
                )
              : Skeletonizer(
                  enabled: true,
                  child: Text(
                    'Cargando nombre...',
                    style: TextStyle(
                      fontSize: Get.height < 750 ? 11 : 13,
                      color: Get.theme.colorScheme.onSurface,
                    ),
                  ),
                ),
        ),
        SizedBox(
          height: Get.height < 750 ? 5 : 7,
        ),
        // if (!soyEmisor) ...[
        //   Text(
        //     "DESTINATARIO: ",
        //     style: TextStyle(
        //       fontSize: Get.height < 750 ? 11 : 13,
        //       color: Get.theme.colorScheme.primaryContainer,
        //       fontWeight: FontWeight.bold,
        //       // letterSpacing: 1,
        //     ),
        //   ),
        //   Obx(
        //     () => !controller.isLoading.value &&
        //             controller.comunication.emisor != null
        //         ? Text(
        //             controller.comunication.nombreReceptor!,
        //             style: TextStyle(
        //               fontSize: Get.height < 750 ? 11 : 13,
        //               // letterSpacing: 1,
        //               color: ColorsApp.titleDrawer,
        //               // fontWeight: FontWeight.w600,
        //             ),
        //           )
        //         : const SizedBox.shrink(),
        //   ),
        //   SizedBox(
        //     height: Get.height < 750 ? 5 : 7,
        //   ),
        // ],

        Text(
          // La fecha de la comunicación
          "${mapDays[controller.comunication.fechaComunicacion?.weekday]} ${controller.comunication.fechaComunicacion!.day} de ${mapMonths[controller.comunication.fechaComunicacion!.month]} del ${controller.comunication.fechaComunicacion!.year}, ${DateFormat("HH:mm:ss ").format(controller.comunication.fechaComunicacion!)}",
          style: TextStyle(
              fontSize: Get.height < 750 ? 12 : 14,
              color: Get.theme.colorScheme.onSurface),
        ),
        SizedBox(
          height: Get.height < 750 ? 7 : 10,
        ),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Get.theme.colorScheme.onSurface, width: 0.6),
          ),
        ),
        Container(
          width: Get.size.width / 5,
          height: 4,
          color: Get.theme.colorScheme.primary,
        ),
        SizedBox(
          height: Get.height < 750 ? 5 : 7,
        ),
        // Aquí va la parte del asunto y detalle
        subContainer(),
      ],
    );
  }

  Widget subContainer() {
    return Container(
      width: Get.width,
      padding: EdgeInsets.symmetric(
        horizontal: Get.height < 750 ? 10 : 15,
        vertical: Get.height < 750 ? 10 : 15,
      ),
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Asunto:",
            style: TextStyle(
              fontSize: Get.height < 750 ? 12 : 14,
              // letterSpacing: 1,
              color: Get.theme.colorScheme.primaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(
            height: Get.height < 750 ? 3 : 5,
          ),
          Obx(
            () => controller.isLoading.value
                ? Skeletonizer(
                    enabled: true,
                    child: Container(
                      height: 16,
                      width: Get.width * 0.6,
                      color: Colors.grey,
                    ),
                  )
                : Text(controller.comunication.asunto!,
                    style: TextStyle(
                      fontSize: Get.height < 750 ? 12 : 14,
                      // letterSpacing: 1,
                      color: Get.theme.colorScheme.onSurface,
                      // fontWeight: FontWeight.w600,
                    )),
          ),
          SizedBox(
            height: Get.height < 750 ? 12 : 15,
          ),
          Text(
            "Detalle:",
            style: TextStyle(
              fontSize: Get.height < 750 ? 12 : 14,
              // letterSpacing: 1,
              color: Get.theme.colorScheme.primaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(
            height: Get.height < 750 ? 3 : 5,
          ),
          Obx(
            () => controller.isLoading.value
                ? const SizedBox.shrink()
                : detallesText(),
          ),
          Obx(
            () => !controller.isLoading.value && controller.files.isNotEmpty
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (controller.files.isNotEmpty)
                        SizedBox(
                          height: Get.height < 750 ? 12 : 15,
                        ),
                      Text(
                        "Archivos adjuntos:",
                        style: TextStyle(
                          fontSize: Get.height < 750 ? 12 : 14,
                          // letterSpacing: 1,
                          color: Get.theme.colorScheme.primaryContainer,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(
                        height: Get.height < 750 ? 10 : 12,
                      ),
                      Wrap(
                        children: controller.files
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
                    ],
                  )
                : const SizedBox.shrink(),
          ),
          if (controller.comunication.fechaCaducidad != null) ...[
            const SizedBox(height: 10),
            Text(
              formatDate(
                initialText: _getCloseMessageText(),
                date: controller.comunication.fechaCaducidad!,
              ),
              style: TextStyle(
                  color: _isDatePast()
                      ? ColorsApp.success
                      : Get.theme.colorScheme.primaryContainer,
                  fontStyle: FontStyle.italic),
            ),
          ]
        ],
      ),
    );
  }

  Column detallesText() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (controller.comunication.detalle != null &&
            controller.comunication.detalle!.isNotEmpty) ...[
          Obx(
            () => controller.isLoading.value
                ? Skeletonizer(
                    enabled: true,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 16,
                          width: double.infinity,
                          color: Colors.grey,
                        ),
                        const SizedBox(height: 8),
                        Container(
                          height: 16,
                          width: Get.width * 0.8,
                          color: Colors.grey,
                        ),
                        const SizedBox(height: 8),
                        Container(
                          height: 16,
                          width: Get.width * 0.6,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  )
                : HtmlWidget(
                    controller.comunication.detalle ?? "",
                  ),
          ),
        ],
      ],
    );
  }

  Container shadeContainer(String text,
      {TextStyle? style, correction = false}) {
    return Container(
        // width: 10,
        // height: 10,
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
            color: correction
                ? Get.theme.colorScheme.primary
                : Get.theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(25)),
        child: Text(
          text,
          style: style ??
              TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Get.theme.colorScheme.onSurface),
        ));
  }

  /// Determina si la fecha de caducidad ya pasó
  bool _isDatePast() {
    if (controller.comunication.fechaCaducidad == null) return false;
    return DateTime.now().isAfter(controller.comunication.fechaCaducidad!);
  }

  /// Obtiene el texto apropiado para el mensaje de cierre
  String _getCloseMessageText() {
    if (controller.comunication.fechaCaducidad == null) {
      return "La comunicación";
    }

    bool isPast = _isDatePast();

    if (isPast) {
      return "La comunicación se cerró el";
    } else {
      return "La comunicación se cerrará automáticamente el";
    }
  }
}
