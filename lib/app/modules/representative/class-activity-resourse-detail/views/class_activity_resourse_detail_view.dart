import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
// ignore: depend_on_referenced_packages
import 'package:elize/app/modules/widgets/file_html_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';

import '../controllers/class_activity_resourse_detail_controller.dart';

class ClassActivityResourseDetailView extends GetView<ClassActivityResourseDetailController> {
  const ClassActivityResourseDetailView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyAppBarWidget(
              onPressedBack: () => Get.back(),
              text: "Detalle del recurso",
            ),
            // _infoDetail(),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: GlobalMemory.to.padding,
                  child: _infoDetail(),
                ),
              ),
            ),
            // const Spacer()
          ],
        ),
      ),
    );
  }

  Widget _infoDetail() {
    TextStyle style = TextStyle(
        fontSize: Get.height < 750 ? 12 : 14, fontWeight: FontWeight.normal, color: Get.theme.colorScheme.onSecondary);
    TextStyle style2 = TextStyle(
        fontSize: Get.height < 750 ? 12 : 14,
        fontWeight: FontWeight.w700,
        color: Get.theme.colorScheme.primaryContainer);
    return ContainerSectionWidget(
      padding: const EdgeInsets.all(0),
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 20, left: 20, top: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(controller.resourse.clase, style: style2
                  //  TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: ColorsApp.textAppBarSection),
                  ),
              SizedBox(height: Get.height < 750 ? 7 : 10),
              Text(controller.resourse.docente,
                  style: style2.copyWith(fontWeight: FontWeight.w600, fontSize: Get.height < 750 ? 10 : 12)
                  // const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: ColorsApp.textAppBarSection),
                  ),
              SizedBox(height: Get.height < 750 ? 7 : 10),
              Text(
                controller.resourse.parcial,
                style: style,
              ),
              SizedBox(height: Get.height < 750 ? 7 : 10),
              Text(
                controller.resourse.cursoParalelo,
                style: style,
              ),
            ],
          ),
        ),
        SizedBox(height: Get.height < 750 ? 12 : 15),
        Divider(
          color: Get.theme.colorScheme.inverseSurface,
          thickness: 2,
          height: 2,
        ),
        SizedBox(height: Get.height < 750 ? 12 : 15),
        Padding(
          padding: const EdgeInsets.only(right: 20, left: 20, bottom: 20),
          child: Container(
            decoration: BoxDecoration(
              color: Get.theme.colorScheme.onInverseSurface,
              borderRadius: BorderRadius.circular(10),
            ),
            padding: EdgeInsets.all(Get.height < 750 ? 15 : 17),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Título",
                  style: style2,
                ),
                SizedBox(height: Get.height < 750 ? 3 : 5),
                Text(controller.resourse.nombre, style: style
                    //  const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: ColorsApp.textAppBarSection),
                    // maxLines: 1,
                    // overflow: TextOverflow.fade,
                    // softWrap: false,
                    ),
                // const SizedBox(height: 1),
                SizedBox(height: Get.height < 750 ? 7 : 10),
                Text(
                  "Descripción:",
                  style: style2,
                ),
                if (controller.resourse.detalles != null && controller.resourse.detalles!.isNotEmpty) ...[
                  SizedBox(height: Get.height < 750 ? 3 : 5),
                  HtmlWidget(controller.resourse.detalles!, textStyle: style),
                ],
                SizedBox(height: Get.height < 750 ? 7 : 10),
                Text(
                  "Fecha de creación:",
                  style: style2,
                ),
                SizedBox(height: Get.height < 750 ? 3 : 5),
                Text(
                  controller.resourse.creado,
                  style: style,
                ),
                if (controller.resourse.archivos != null) ...[
                  SizedBox(height: Get.height < 750 ? 7 : 10),
                  Text(
                    "Archivos adjuntos:",
                    style: style2,
                  ),
                  SizedBox(height: Get.height < 750 ? 3 : 5),
                  if (controller.resourse.archivos != null)
                    Wrap(
                      spacing: 5,
                      runSpacing: 5,
                      children: controller.resourse.archivos!
                          .map(
                            (element) => FileHtmlWidget(
                                isDark: Get.isDarkMode,
                                margin: const EdgeInsets.symmetric(vertical: 5),
                                name: element.nombre,
                                urlFile: element.path),
                          )
                          //  GestureDetector(
                          //     onTap: () async =>
                          //         _downloadFile(element["path"], element["nombre"]),
                          //     child: shadeContainer(element["nombre"])))
                          .toList(),
                    )
                ]
              ],
            ),
          ),
        ),
        // _subContainer(now, isActive),
      ],
    );
  }

  // Future<void> _downloadFile(String urlDown, String name) async {
  //   try {
  //     final status = await Permission.storage.request();
  //     // loading
  //     showSnackBar("Descargando archivo", type: TypeSnackBar.info);

  //     if (status.isGranted) {
  //       final externalDir = await getExternalStorageDirectory();
  //       await FlutterDownloader.enqueue(
  //         url: '${ApiConfig.filesUrl}/$urlDown',
  //         savedDir: externalDir!.path,
  //         fileName: name,
  //         showNotification: true,
  //         openFileFromNotification: true,
  //         timeout: 4000,
  //         allowCellular: true,
  //       );
  //     } else {
  //       if (kDebugMode) {
  //         print("Permission deined");
  //       }
  //       // pedir permiso
  //     }
  //   } catch (e) {
  //     if (kDebugMode) {
  //       print("Error al descargar el archivo");
  //       logger.e(e);
  //     }
  //   }
  // }
}
