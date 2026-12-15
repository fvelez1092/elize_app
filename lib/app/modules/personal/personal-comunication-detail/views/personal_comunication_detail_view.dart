import 'package:elize/app/modules/personal/personal-comunication-detail/widgets/container_detail_comunication_widget.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/personal_comunication_detail_controller.dart';

class PersonalComunicationDetailView
    extends GetView<PersonalComunicationDetailController> {
  const PersonalComunicationDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: GetBuilder<PersonalComunicationDetailController>(
        builder: (controller) => (controller.comunication.respuesta ?? false)
            ? FloatingActionButton(
                onPressed: () =>
                    Get.toNamed(Routes.personalIndividualChats, arguments: {
                  'source': 'communication_detail',
                  'comunicacion': controller.comunication,
                  'comunicacion_id': controller.comunication.idEncabezado,
                }),
                backgroundColor: Get.theme.colorScheme.primary,
                child: Icon(
                  Icons.chat_outlined,
                  color: Get.theme.colorScheme.surface,
                ),
              )
            : const SizedBox.shrink(),
      ),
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
      GetBuilder<PersonalComunicationDetailController>(
        builder: (controller) => ContainerDetailComunicationWidget(
          loading: controller.isLoading,
          controller: controller,
        ),
      ),
    ]);
  }
}
