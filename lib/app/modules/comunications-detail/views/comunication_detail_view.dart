import 'package:elize/app/data/helper.dart';
import 'package:elize/app/modules/class-activities/widgets/app_bar_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';

import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
// import 'package:flutter_html/flutter_html.dart';

import '../controllers/comunication_detail_controller.dart';

class ComunicationDetailView extends GetView<ComunicationDetailController> {
  const ComunicationDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(children: [
          // AppBarWidget(
          //   text: "Detalle de comunicación",
          //   onPressedBack: () {
          //     Get.find<ComunicationsController>().navigatorKey.currentState!.pop();
          //   },
          // ),
          AppBarWidget(
            onPressedBack: () => Get.back(),
            text: "Comunicación",
          ),
          const SizedBox(height: 10),
          Expanded(
            child: BodyWidget(children: [
              ContainerSectionWidget(
                children: [
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    controller.comunication.tipoComunicacion,
                    style: const TextStyle(
                      fontSize: 16,
                      color: ColorsApp.negroTitles,
                      fontWeight: FontWeight.bold,
                      // letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(
                    height: 3,
                  ),
                  const Text(
                    "REMITENTE: ",
                    style: TextStyle(
                      fontSize: 13,
                      color: ColorsApp.negroTitles,
                      fontWeight: FontWeight.bold,
                      // letterSpacing: 1,
                    ),
                  ),
                  Obx(
                    () => !controller.isLoading.value
                        ? Text(
                            controller.comunication.emisor ?? '',
                            style: const TextStyle(
                              fontSize: 13,
                              // letterSpacing: 1,
                              color: ColorsApp.titleDrawer,
                              // fontWeight: FontWeight.w600,
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                  const SizedBox(
                    height: 5,
                  ),

                  Text(
                    "${mapDays[controller.comunication.comunicado2?.weekday ?? controller.comunication.fechaComunicacion?.weekday]} ${controller.comunication.comunicado2?.day ?? controller.comunication.fechaComunicacion!.day} de ${mapMonths[controller.comunication.comunicado2?.month ?? controller.comunication.fechaComunicacion!.month]} del ${controller.comunication.comunicado2?.year ?? controller.comunication.fechaComunicacion!.year}, ${controller.comunication.comunicado2?.hour ?? controller.comunication.fechaComunicacion!.hour}:${controller.comunication.comunicado2?.minute ?? controller.comunication.fechaComunicacion!.minute}:${controller.comunication.comunicado2?.second ?? controller.comunication.fechaComunicacion!.second}",
                    style: const TextStyle(
                        fontSize: 13,
                        // letterSpacing: 1,
                        // fontWeight: FontWeight.w600,
                        color: ColorsApp.titleDrawer),
                  ),
                  // Divider(
                  //   color: Get.theme.colorScheme.onSurface,
                  //   thickness: 1,
                  // ),
                  const SizedBox(
                    height: 5,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      border:
                          Border.all(color: ColorsApp.titleDrawer, width: 0.6),
                    ),
                  ),
                  Container(
                    width: Get.size.width / 5,
                    height: 4,
                    color: Get.theme.colorScheme.primary,
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  const Text(
                    "Asunto:",
                    style: TextStyle(
                      fontSize: 15,
                      // letterSpacing: 1,
                      color: ColorsApp.negroTitles,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    controller.comunication.asunto,
                    style: const TextStyle(
                      fontSize: 14,
                      // letterSpacing: 1,
                      color: ColorsApp.titleDrawer,
                      // fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  const Text(
                    "Detalle:",
                    style: TextStyle(
                      fontSize: 15,
                      // letterSpacing: 1,
                      color: ColorsApp.negroTitles,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(
                    height: 5,
                  ),
                  // Text(
                  //   controller.comunication.detalle,
                  //   style: TextStyle(
                  //     fontSize: 16,
                  //     color: Get.theme.colorScheme.onSurface,
                  //     fontWeight: FontWeight.w600,
                  //   ),
                  // ),
                  // print html
                  // Html(data: controller.comunication.detalle),
                  Obx(() => controller.isLoading.value
                      ? const SizedBox.shrink()
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            HtmlWidget(controller.comunication.detalle ?? "",
                                //     onTapUrl: (url) async {
                                //   if (!await launchUrl(Uri.parse(url))) {
                                //     throw Exception('Could not launch $url');
                                //   }
                                //   return true;
                                // },
                                textStyle: const TextStyle(
                                  fontSize: 14,
                                  // letterSpacing: 1,
                                  color: ColorsApp.titleDrawer,
                                  // fontWeight: FontWeight.w600,
                                )),
                            const SizedBox(
                              height: 5,
                            ),
                            ...controller.files
                                .map((element) => GestureDetector(
                                    onTap: () async {
                                      try {
                                        _downloadFile(
                                            element["path"], element["nombre"]);
                                      } catch (e) {
                                        if (kDebugMode) {
                                          print(e);
                                        }
                                        showSnackBar(dontEthernet,
                                            type: TypeSnackBar.warning);
                                      }
                                    },
                                    child: shadeContainer(
                                      element["nombre"],
                                      style: TextStyle(
                                          fontSize:
                                              Get.size.width > 360 ? 14 : 10,
                                          fontWeight: FontWeight.w700,
                                          color: ColorsApp.titleDrawer),
                                    )))
                                .toList(),
                          ],
                        )),
                  const SizedBox(
                    height: 10,
                  ),
                ],
              ),
            ]),
          ),
        ]),
      ),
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
                : Get.theme.colorScheme.onBackground,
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

  Future<void> _downloadFile(String urlDown, String name) async {
    // final status = await Permission.storage.request();
    // loading
    showSnackBar("Descargando archivo", type: TypeSnackBar.info);

    // if (status.isGranted) {
    final externalDir = await getExternalStorageDirectory();
    await FlutterDownloader.enqueue(
      url: '$filesUrl/$urlDown',
      savedDir: externalDir!.path,
      fileName: name,
      showNotification: true,
      openFileFromNotification: true,
      timeout: 4000,
      allowCellular: true,
    );
    // } else {
    //   if (kDebugMode) {
    //     print("Permission deined");
    //   }
    //   // pedir permiso
    // }
  }
}
