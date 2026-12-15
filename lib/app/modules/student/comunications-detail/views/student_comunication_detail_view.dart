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
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';

// import 'package:flutter_html/flutter_html.dart';

import '../controllers/student_comunication_detail_controller.dart';

class StudentComunicationDetailView
    extends GetView<StudentComunicationDetailController> {
  const StudentComunicationDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return PopScope(
      canPop: false,
      onPopInvoked: (value) {
        if (value) return;
        !controller.isLoading.value ? Get.back() : null;
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: Colors.transparent,
        floatingActionButton: (controller.comunication.respuesta ?? false) &&
                (controller.comunication.enviarRespuesta ?? false)
            ? FloatingActionButton(
                onPressed: () => Get.toNamed(
                  Routes.comunicationChat,
                  arguments: controller.comunication,
                ),
                backgroundColor: Get.theme.colorScheme.primary,
                child: Icon(
                  Icons.chat_outlined,
                  color: Get.theme.colorScheme.surface,
                ),
              )
            : null,
        body: SafeArea(
          child: Column(
            children: [
              MyAppBarWidget(
                onPressedBack: () => Get.back(),
                text: "Comunicación",
                showChangeRepresentative: false,
              ),
              Expanded(child: containerMain()),
            ],
          ),
        ),
      ),
    );
  }

  BodyWidget containerMain() {
    return BodyWidget(
      children: [
        widgetDetail(),
      ],
    );
  }

  ContainerSectionWidget widgetDetail() {
    return ContainerSectionWidget(
      children: [
        Text(
          controller.comunication.tipoComunicacion!,
          style: TextStyle(
            fontSize: Get.height < 750 ? 14 : 16,
            color: Get.theme.colorScheme.primaryContainer,
            fontWeight: FontWeight.bold,
            // letterSpacing: 1,
          ),
        ),
        SizedBox(height: Get.height < 750 ? 5 : 7),
        Text(
          "REMITENTE: ",
          style: TextStyle(
            fontSize: Get.height < 750 ? 11 : 13,
            color: Get.theme.colorScheme.primaryContainer,
            fontWeight: FontWeight.bold,
            // letterSpacing: 1,
          ),
        ),
        SizedBox(height: Get.height < 750 ? 5 : 7),
        Obx(
          () => controller.isLoading.value
              ? Skeletonizer(
                  enabled: true,
                  child: Container(
                    height: Get.height < 750 ? 11 : 13,
                    width: Get.width * 0.6,
                    color: Colors.grey,
                  ),
                )
              : controller.comunication.emisor != null
                  ? Text(
                      controller.comunication.emisor ?? '',
                      style: TextStyle(
                        fontSize: Get.height < 750 ? 11 : 13,
                        color: Get.theme.colorScheme.onSurface,
                      ),
                    )
                  : const SizedBox.shrink(),
        ),
        SizedBox(height: Get.height < 750 ? 5 : 7),

        Text(
          // "${mapDays[controller.comunication.comunicado2?.weekday ?? controller.comunication.fechaComunicacion?.weekday]} ${controller.comunication.comunicado2?.day ?? controller.comunication.fechaComunicacion!.day} de ${mapMonths[controller.comunication.comunicado2?.month ?? controller.comunication.fechaComunicacion!.month]} del ${controller.comunication.comunicado2?.year ?? controller.comunication.fechaComunicacion!.year}, ${DateFormat("hh:mm a").format(controller.comunication.comunicado2 ?? controller.comunication.fechaComunicacion!)}",
          "${mapDays[controller.comunication.fechaComunicacion?.weekday]} ${controller.comunication.fechaComunicacion!.day} de ${mapMonths[controller.comunication.fechaComunicacion!.month]} del ${controller.comunication.fechaComunicacion!.year}, ${DateFormat("HH:mm:ss ").format(controller.comunication.fechaComunicacion!)}",
          style: TextStyle(
            fontSize: Get.height < 750 ? 12 : 14,
            // letterSpacing: 1,
            // fontWeight: FontWeight.w600,
            color: Get.theme.colorScheme.onSurface,
          ),
        ),
        // Divider(
        //   color: Get.theme.colorScheme.onSurface,
        //   thickness: 1,
        // ),
        SizedBox(height: Get.height < 750 ? 7 : 10),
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
        SizedBox(height: Get.height < 750 ? 5 : 7),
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
          SizedBox(height: Get.height < 750 ? 3 : 5),
          Text(
            controller.comunication.asunto!,
            style: TextStyle(
              fontSize: Get.height < 750 ? 12 : 14,
              // letterSpacing: 1,
              color: Get.theme.colorScheme.onSurface,
              // fontWeight: FontWeight.w600,
            ),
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
                        SizedBox(height: Get.height < 750 ? 12 : 15),
                      Text(
                        "Archivos adjuntos:",
                        style: TextStyle(
                          fontSize: Get.height < 750 ? 12 : 14,
                          // letterSpacing: 1,
                          color: Get.theme.colorScheme.primaryContainer,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: Get.height < 750 ? 10 : 12),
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
                initialText: !(controller.comunication.enviarRespuesta ?? true)
                    ? "La comunicación se cerró"
                    : "La comunicación se cerrará automáticamente el",
                date: controller.comunication.fechaCaducidad!,
              ),
              style: TextStyle(
                color: !(controller.comunication.enviarRespuesta ?? true)
                    ? ColorsApp.success
                    : Get.theme.colorScheme.primaryContainer,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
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
          SizedBox(height: Get.height < 750 ? 12 : 15),
          Text(
            "Detalle:",
            style: TextStyle(
              fontSize: Get.height < 750 ? 12 : 14,
              // letterSpacing: 1,
              color: Get.theme.colorScheme.primaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: Get.height < 750 ? 3 : 5),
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

  Container shadeContainer(
    String text, {
    TextStyle? style,
    correction = false,
  }) {
    return Container(
      // width: 10,
      // height: 10,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: correction
            ? Get.theme.colorScheme.primary
            : Get.theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Text(
        text,
        style: style ??
            TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Get.theme.colorScheme.onSurface,
            ),
      ),
    );
  }
}
