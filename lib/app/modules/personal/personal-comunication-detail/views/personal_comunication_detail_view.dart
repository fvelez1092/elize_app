import 'package:elize/app/modules/personal/personal-comunication-detail/widgets/container_detail_comunication_widget.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/personal_comunication_detail_controller.dart';

class PersonalComunicationDetailView extends GetView<PersonalComunicationDetailController> {
  const PersonalComunicationDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Get.theme.colorScheme.inverseSurface,
        floatingActionButton:
            (controller.comunication.respuesta ?? false) && (controller.comunication.enviarRespuesta ?? false)
                ? FloatingActionButton(
                    onPressed: () => Get.toNamed(Routes.personalComunicationChat, arguments: controller.comunication),
                    backgroundColor: Get.theme.colorScheme.primary,
                    child: Icon(
                      Icons.chat_outlined,
                      color: Get.theme.colorScheme.surface,
                    ),
                  )
                : null,
        body: Column(children: [
          MyAppBarWidget(
            onPressedBack: () => Get.back(),
            text: "Comunicación detalle",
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
