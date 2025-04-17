import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/file_html_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/modules/widgets/my_button_widget.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
// ignore: depend_on_referenced_packages
import 'package:intl/intl.dart';

// import 'package:flutter_html/flutter_html.dart';

import '../controllers/comunication_detail_controller.dart';

class ComunicationDetailView extends GetView<ComunicationDetailController> {
  ComunicationDetailView({super.key});

  final showTextArea = false.obs;
  final scrollcontroller = ScrollController();
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (value) {
        if (value) return;
        !controller.isLoading.value ? Get.back() : null;
      },
      child: SafeArea(
        child: Scaffold(
            // resizeToAvoidBottomInset: true,
            backgroundColor: Get.theme.colorScheme.background,
            body: Column(children: [
              MyAppBarWidget(
                onPressedBack: () => Get.back(),
                text: "Comunicación",
                showChangeRepresentative: false,
              ),
              // const SizedBox(height: 10),
              Expanded(
                child: containerMain(),
              ),
            ]),
            floatingActionButton: Obx(
              () => !showTextArea.value && controller.comunication.respuesta
                  ? FloatingActionButton(
                      onPressed: () async {
                        showTextArea.value = true;
                        await 0.1.delay();
                        scrollcontroller.animateTo(
                            scrollcontroller.position.maxScrollExtent,
                            duration: const Duration(milliseconds: 200),
                            curve: Curves.ease);
                      },
                      child: Icon(
                        Icons.edit_outlined,
                        color: Get.theme.primaryColor,
                      ),
                    )
                  : const SizedBox.shrink(),
            )),
      ),
    );
  }

  BodyWidget containerMain() {
    return BodyWidget(
      sc: scrollcontroller,
      children: [
        ContainerSectionWidget(
          children: [
            Text(
              controller.comunication.tipoComunicacion,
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
              "REMITENTE: ",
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
                      controller.comunication.emisor ?? '',
                      style: TextStyle(
                        fontSize: Get.height < 750 ? 11 : 13,
                        // letterSpacing: 1,
                        color: ColorsApp.titleDrawer,
                        // fontWeight: FontWeight.w600,
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
            SizedBox(
              height: Get.height < 750 ? 5 : 7,
            ),

            Text(
              // "${mapDays[controller.comunication.comunicado2?.weekday ?? controller.comunication.fechaComunicacion?.weekday]} ${controller.comunication.comunicado2?.day ?? controller.comunication.fechaComunicacion!.day} de ${mapMonths[controller.comunication.comunicado2?.month ?? controller.comunication.fechaComunicacion!.month]} del ${controller.comunication.comunicado2?.year ?? controller.comunication.fechaComunicacion!.year}, ${DateFormat("hh:mm a").format(controller.comunication.comunicado2 ?? controller.comunication.fechaComunicacion!)}",

              "${mapDays[controller.comunication.fechaComunicacion?.weekday]} ${controller.comunication.fechaComunicacion!.day} de ${mapMonths[controller.comunication.fechaComunicacion!.month]} del ${controller.comunication.fechaComunicacion!.year}, ${DateFormat("HH:mm:ss ").format(controller.comunication.fechaComunicacion!)}",
              style: TextStyle(
                  fontSize: Get.height < 750 ? 12 : 14,
                  // letterSpacing: 1,
                  // fontWeight: FontWeight.w600,
                  color: ColorsApp.titleDrawer),
            ),
            // Divider(
            //   color: Get.theme.colorScheme.onSurface,
            //   thickness: 1,
            // ),
            SizedBox(
              height: Get.height < 750 ? 7 : 10,
            ),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: ColorsApp.titleDrawer, width: 0.6),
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
            subContainer(),
          ],
        ),
        Obx(() => controller.isLoading.value &&
                controller.comunication.respuestas.isEmpty
            ? const SizedBox.shrink()
            : Column(
                children: controller.comunication.respuestas
                    .map(
                      (e) => ContainerSectionWidget(
                        margin: const EdgeInsets.only(top: 10),
                        children: [Text(e.comentario)],
                      ),
                    )
                    .toList())),
        Obx(() => showTextArea.value
            ? Column(
                // mainAxisSize: MainAxisSize.max,
                // mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    "Escribe tu respuesta:",
                    style: TextStyle(
                      fontSize: Get.height < 750 ? 12 : 14,
                      // letterSpacing: 1,
                      color: Get.theme.colorScheme.primaryContainer,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Container(
                    width: double.infinity,
                    height: 150,
                    decoration: BoxDecoration(
                      color: Get.theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(10),
                      // boxShadow: [
                      //   BoxShadow(
                      //     color: Colors.black.withOpacity(0.1),
                      //     spreadRadius: 5,
                      //     blurRadius: 7,
                      //     offset:
                      //         const Offset(0, 3), // changes position of shadow
                      //   ),
                      // ],
                    ),
                    child: TextFormField(
                      onTap: () async {
                        0.5.delay(() => scrollcontroller.animateTo(
                            scrollcontroller.position.maxScrollExtent,
                            duration: const Duration(milliseconds: 200),
                            curve: Curves.ease));
                      },
                      controller: controller.textResponseController,
                      // focusNode: focusNode,
                      maxLines: 5,
                      decoration: const InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.all(10)),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    // mainAxisSize: MainAxisSize.max,
                    children: [
                      MyButtonWidget(
                        onPressed: () {
                          controller.textResponseController.clear();
                          showTextArea.value = false;
                        },
                        text: "cancelar",
                        width: Get.width / 3,
                      ),
                      MyButtonWidget(
                        onPressed: controller.sentComunication,
                        text: "enviar",
                        width: Get.width / 3,
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 80,
                  ),
                ],
              )
            : const SizedBox.shrink())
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
        color: Get.theme.colorScheme.background,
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
          Text(
            controller.comunication.asunto,
            style: TextStyle(
              fontSize: Get.height < 750 ? 12 : 14,
              // letterSpacing: 1,
              color: ColorsApp.titleDrawer,
              // fontWeight: FontWeight.w600,
            ),
          ),
          Obx(
            () => controller.isLoading.value
                ? const SizedBox.shrink()
                : detallesText(),
          ),
          Obx(
            () => controller.isLoading.value
                ? const SizedBox.shrink()
                : detallesText(),
          ),
          Obx(
            () => controller.isLoading.value
                ? const SizedBox.shrink()
                : detallesText(),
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
                                isDark: false,
                              ),
                            )
                            .toList(),
                      )
                    ],
                  )
                : const SizedBox.shrink(),
          )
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
          HtmlWidget(
            controller.comunication.detalle ?? "",
            // "<a href:'https://www.google.com'>google</a><h1>hola</h1>",
            // textStyle: TextStyle(
            //   fontSize: Get.height < 750 ? 12 : 14,
            //   // letterSpacing: 1,
            //   color: ColorsApp.titleDrawer,
            //   // fontWeight: FontWeight.w600,
            // ),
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
              const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: ColorsApp.titleDrawer),
        ));
  }

  // Future<void> _downloadFile(String urlDown, String name) async {
  //   final status = await Permission.storage.request();
  //   // loading
  //   showSnackBar("Descargando archivo", type: TypeSnackBar.info);

  //   if (status.isGranted) {
  //     final externalDir = await getExternalStorageDirectory();
  //     await FlutterDownloader.enqueue(
  //       url: '$filesUrl/$urlDown',
  //       savedDir: externalDir!.path,
  //       fileName: name,
  //       showNotification: true,
  //       openFileFromNotification: true,
  //       timeout: 4000,
  //       allowCellular: true,
  //     );
  //   } else {
  //     if (kDebugMode) {
  //       print("Permission deined");
  //     }
  //   }
  // }
}
