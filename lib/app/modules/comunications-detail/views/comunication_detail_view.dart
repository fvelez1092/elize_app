import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/file_html_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
// ignore: depend_on_referenced_packages
import 'package:intl/intl.dart';
// import 'package:flutter_html/flutter_html.dart';

import '../controllers/comunication_detail_controller.dart';

class ComunicationDetailView extends GetView<ComunicationDetailController> {
  const ComunicationDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => !controller.isLoading.value,
      child: SafeArea(
        child: Scaffold(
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
        ),
      ),
    );
  }

  BodyWidget containerMain() {
    return BodyWidget(children: [
      ContainerSectionWidget(
        children: [
          Text(
            controller.comunication.tipoComunicacion,
            style: TextStyle(
              fontSize: GlobalMemory.to.height < 750 ? 14 : 16,
              color: Get.theme.colorScheme.primaryContainer,
              fontWeight: FontWeight.bold,
              // letterSpacing: 1,
            ),
          ),
          SizedBox(
            height: GlobalMemory.to.height < 750 ? 5 : 7,
          ),
          Text(
            "REMITENTE: ",
            style: TextStyle(
              fontSize: GlobalMemory.to.height < 750 ? 11 : 13,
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
                      fontSize: GlobalMemory.to.height < 750 ? 11 : 13,
                      // letterSpacing: 1,
                      color: ColorsApp.titleDrawer,
                      // fontWeight: FontWeight.w600,
                    ),
                  )
                : const SizedBox.shrink(),
          ),
          SizedBox(
            height: GlobalMemory.to.height < 750 ? 5 : 7,
          ),

          Text(
            // "${mapDays[controller.comunication.comunicado2?.weekday ?? controller.comunication.fechaComunicacion?.weekday]} ${controller.comunication.comunicado2?.day ?? controller.comunication.fechaComunicacion!.day} de ${mapMonths[controller.comunication.comunicado2?.month ?? controller.comunication.fechaComunicacion!.month]} del ${controller.comunication.comunicado2?.year ?? controller.comunication.fechaComunicacion!.year}, ${DateFormat("hh:mm a").format(controller.comunication.comunicado2 ?? controller.comunication.fechaComunicacion!)}",

            "${mapDays[controller.comunication.fechaComunicacion?.weekday]} ${controller.comunication.fechaComunicacion!.day} de ${mapMonths[controller.comunication.fechaComunicacion!.month]} del ${controller.comunication.fechaComunicacion!.year}, ${DateFormat("HH:mm ").format(controller.comunication.fechaComunicacion!)}",
            style: TextStyle(
                fontSize: GlobalMemory.to.height < 750 ? 12 : 14,
                // letterSpacing: 1,
                // fontWeight: FontWeight.w600,
                color: ColorsApp.titleDrawer),
          ),
          // Divider(
          //   color: Get.theme.colorScheme.onSurface,
          //   thickness: 1,
          // ),
          SizedBox(
            height: GlobalMemory.to.height < 750 ? 7 : 10,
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
            height: GlobalMemory.to.height < 750 ? 5 : 7,
          ),
          subContainer(),
        ],
      ),
    ]);
  }

  Widget subContainer() {
    return Container(
      width: Get.width,
      padding: EdgeInsets.symmetric(
        horizontal: GlobalMemory.to.height < 750 ? 10 : 15,
        vertical: GlobalMemory.to.height < 750 ? 10 : 15,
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
              fontSize: GlobalMemory.to.height < 750 ? 12 : 14,
              // letterSpacing: 1,
              color: Get.theme.colorScheme.primaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(
            height: GlobalMemory.to.height < 750 ? 3 : 5,
          ),
          Text(
            controller.comunication.asunto,
            style: TextStyle(
              fontSize: GlobalMemory.to.height < 750 ? 12 : 14,
              // letterSpacing: 1,
              color: ColorsApp.titleDrawer,
              // fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(
            height: GlobalMemory.to.height < 750 ? 12 : 15,
          ),
          Text(
            "Detalle:",
            style: TextStyle(
              fontSize: GlobalMemory.to.height < 750 ? 12 : 14,
              // letterSpacing: 1,
              color: Get.theme.colorScheme.primaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(
            height: GlobalMemory.to.height < 750 ? 3 : 5,
          ),
          Obx(
            () => controller.isLoading.value
                ? const SizedBox.shrink()
                : detalleFiles(),
          ),
        ],
      ),
    );
  }

  Column detalleFiles() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HtmlWidget(
          controller.comunication.detalle ?? "",
          // "<a href:'https://www.google.com'>google</a><h1>hola</h1>",
          // textStyle: TextStyle(
          //   fontSize: GlobalMemory.to.height < 750 ? 12 : 14,
          //   // letterSpacing: 1,
          //   color: ColorsApp.titleDrawer,
          //   // fontWeight: FontWeight.w600,
          // ),
        ),
        if (controller.files.isNotEmpty)
          SizedBox(
            height: GlobalMemory.to.height < 750 ? 12 : 15,
          ),
        if (controller.files.isNotEmpty)
          Text(
            "Archivos adjuntos:",
            style: TextStyle(
              fontSize: GlobalMemory.to.height < 750 ? 12 : 14,
              // letterSpacing: 1,
              color: Get.theme.colorScheme.primaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
        if (controller.files.isNotEmpty)
          SizedBox(
            height: GlobalMemory.to.height < 750 ? 12 : 14,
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

              //    GestureDetector(
              //     onTap: () async {
              //       try {
              //         final conecction =
              //             ConnectionSubscriptionController.to.status.value;
              //         if (conecction == ConnecctionStatus.offline) {
              //           showSnackBar('¡No tienes conexión a internet!',
              //               type: TypeSnackBar.warning);
              //           // refreshController.refreshCompleted();
              //           return;
              //         }
              //         _downloadFile(element.path, element.nombre);
              //       } catch (e) {
              //         if (kDebugMode) {
              //           print(e);
              //         }
              //         showSnackBar(unexpectedError, type: TypeSnackBar.error);
              //       }
              //     },
              //     child: shadeContainer(
              //       element.nombre,
              //       style: TextStyle(
              //           fontSize: GlobalMemory.to.height < 750 ? 10 : 14,
              //           fontWeight: FontWeight.w700,
              //           color: ColorsApp.blue),
              //     ),
              //   ),
              // )
              .toList(),
        )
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
