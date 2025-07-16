import 'package:elize/app/modules/personal/personal-comunication-detail/widgets/container_detail_comunication_widget.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

import '../controllers/personal_comunication_detail_controller.dart';

Logger _logger = Logger(
  printer: PrettyPrinter(
    methodCount: 0, // No mostrar el número de métodos
    errorMethodCount: 0, // No mostrar el número de métodos de error
    colors: true, // Colores en la consola
    printEmojis: true, // Mostrar emojis
  ),
);

class PersonalComunicationDetailView
    extends GetView<PersonalComunicationDetailController> {
  const PersonalComunicationDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    _logger.w(
        "Pues, estas son las variables: ${controller.comunication.respuesta} y ${controller.comunication.enviarRespuesta}");
    return Scaffold(
      backgroundColor: Get.theme.colorScheme.inverseSurface,
      floatingActionButton: (controller.comunication.respuesta ?? false) &&
              (controller.comunication.enviarRespuesta ?? false)
          ? FloatingActionButton(
              onPressed: () =>
                  Get.toNamed(Routes.personalIndividualChats, arguments: {
                'source': 'communication_detail',
                'comunicacion':
                    controller.comunication, // Pasar comunicación completa
                'comunicacion_id': controller.comunication.idEncabezado,
              }),
              backgroundColor: Get.theme.colorScheme.primary,
              child: Icon(
                Icons.chat_outlined,
                color: Get.theme.colorScheme.surface,
              ),
            )
          : null,
      body: SafeArea(
        child: Column(children: [
          MyAppBarWidget(
            onPressedBack: () => Get.back(),
            text: "Comunicación",
            showChangeRepresentative: false,
          ),

          // const SizedBox(height: 10),

          Expanded(child: containerMain())
        ]),
      ),
    );
  }

  BodyWidget containerMain() {
    return BodyWidget(children: [
      ContainerDetailComunicationWidget(loading: controller.isLoading),
    ]);
  }
}
