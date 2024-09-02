import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/modules/personal/widgets/container_detail_comunication_widget.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/personal_comunication_detail_controller.dart';

class PersonalComunicationDetailView extends GetView<PersonalComunicationDetailController> {
  const PersonalComunicationDetailView({super.key});
  PersonalComunication get comunication => controller.comunication;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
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
            // child: ContainerDetailComunicationWidget(comunication: controller.comunication),
          ),
        ]),
      ),
    );
  }

  BodyWidget containerMain() {
    return BodyWidget(children: [
      ContainerDetailComunicationWidget(comunication: comunication, loading: controller.isLoading,),
    ]);
  }
}
