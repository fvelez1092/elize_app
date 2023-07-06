// ignore: depend_on_referenced_packages
import 'package:elize/app/modules/widgets/file_html_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';

import 'package:get/get.dart';

import '../controllers/class_activity_resourse_detail_controller.dart';

class ClassActivityResourseDetailView
    extends GetView<ClassActivityResourseDetailController> {
  const ClassActivityResourseDetailView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Get.theme.colorScheme.background,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyAppBarWidget(
              onPressedBack: () => Get.back(),
              text: "Detalle del recurso",
            ),
            // _infoDetail(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: _infoDetail(),
            ),
            // const Spacer()
          ],
        ),
      ),
    );
  }

  Widget _infoDetail() {
    return ContainerSectionWidget(
      children: [
        Text(
          controller.resourse.clase,
          style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: ColorsApp.textAppBarSection),
        ),
        const SizedBox(height: 3),
        Text(
          controller.resourse.docente,
          style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: ColorsApp.textAppBarSection),
        ),
        const SizedBox(height: 2),
        Text(
          controller.resourse.parcial,
          style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: ColorsApp.titleDrawer),
        ),
        const SizedBox(height: 2),
        Text(
          controller.resourse.cursoParalelo,
          style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: ColorsApp.titleDrawer),
        ),
        const SizedBox(height: 3),
        const Divider(
          color: ColorsApp.titleDrawer,
          thickness: 1,
        ),
        const SizedBox(height: 3),
        Text(
          controller.resourse.nombre,
          style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: ColorsApp.textAppBarSection),
          // maxLines: 1,
          // overflow: TextOverflow.fade,
          // softWrap: false,
        ),
        // const SizedBox(height: 1),
        Text(
          controller.resourse.creado,
          style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              fontStyle: FontStyle.italic,
              color: ColorsApp.titleDrawer),
        ),
        const SizedBox(height: 5),
        HtmlWidget(controller.resourse.detalles),
        const SizedBox(height: 5),
        if (controller.resourse.archivos != null)
          ...controller.resourse.archivos!
              .map(
                (element) => FileHtmlWidget(
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    name: element["nombre"],
                    urlFile: element["path"]),
              )
              //  GestureDetector(
              //     onTap: () async =>
              //         _downloadFile(element["path"], element["nombre"]),
              //     child: shadeContainer(element["nombre"])))
              .toList(),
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
  //         url: '$filesUrl/$urlDown',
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
  //       print(e);
  //     }
  //   }
  // }

  Container shadeContainer(String text, {TextStyle? style}) {
    return Container(
        // width: 10,
        // height: 10,
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
        margin: const EdgeInsets.symmetric(
          vertical: 5,
        ),
        decoration: BoxDecoration(
            color: Get.theme.colorScheme.onBackground,
            borderRadius: BorderRadius.circular(25)),
        child: Text(
          text,
          style: style ??
              const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: ColorsApp.titleDrawer),
        ));
  }
}
