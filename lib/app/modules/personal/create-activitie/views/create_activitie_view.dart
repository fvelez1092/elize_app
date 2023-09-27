import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/input_form_field_1.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/modules/widgets/my_dropdown_filled_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/create_activitie_controller.dart';

class CreateActivitieView extends GetView<CreateActivitieController> {
  const CreateActivitieView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: WillPopScope(
        onWillPop: () async => !controller.isLoading.value,
        child: Scaffold(
          backgroundColor: Get.theme.colorScheme.background,
          body: Column(
            children: [
              MyAppBarWidget(
                text: "Registrar actividad",
                onPressedBack: () {
                  // if (controller.isLoading.value) return;
                  Get.back();
                },
                showChangeRepresentative: false,
              ),
              // const SizedBox(height: 15),
              Expanded(
                child: BodyWidget(crossAxisAlignment: CrossAxisAlignment.end, children: [
                  ContainerSectionWidget(
                    children: myChildren(),
                  )
                ]),
              )
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> myChildren() {
    return [
      MyDropDownFilledWidget(selected: controller.subjectSelected, list: controller.subjects, type: Map),
      MyDropDownFilledWidget(selected: controller.subjectSelected, list: controller.subjects, type: Map),
      SizedBox(height: Get.height < 750 ? 4 : 5),
      InputWidget(hintText: "Escribe el nombre de una actividad", controller: controller.nameActivitie),
      SizedBox(height: Get.height < 750 ? 4 : 5),
      MyDropDownFilledWidget(selected: controller.subjectSelected, list: controller.subjects, type: Map),
      
    ];
  }
}
