import 'package:elize_app/app/modules/class-activities/widgets/app_bar_widget.dart';
import 'package:elize_app/app/modules/comunications/controllers/comunications_controller.dart';
import 'package:elize_app/app/modules/widgets/header_sub_section_widget.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/comunications_detail_controller.dart';

class ComunicationsDetailView extends GetView<ComunicationsDetailController> {
  const ComunicationsDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      AppBarWidget(
        text: "Detalle de comunicación",
        onPressedBack: () {
          Get.find<ComunicationsController>().navigatorKey.currentState!.pop();
        },
      ),
    ]);
  }
}
