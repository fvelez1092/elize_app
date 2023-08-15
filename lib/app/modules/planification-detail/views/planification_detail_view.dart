import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/themes/dark_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../controllers/planification_detail_controller.dart';

class PlanificationDetailView extends GetView<PlanificationDetailController> {
  PlanificationDetailView({super.key});

  final date = DateTime.now();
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
          ),
        ]),
      ),
    );
  }

  BodyWidget containerMain() {
    return BodyWidget(children: [
      ContainerSectionWidget(
        children: [
          Text(
            "Titulo de la justificacion",
            style: TextStyle(
              fontSize: Get.height < 750 ? 17 : 20,
              color: Get.theme.colorScheme.primaryContainer,
              fontWeight: FontWeight.bold,
              // letterSpacing: 1,
            ),
          ),
          SizedBox(
            height: Get.height < 750 ? 5 : 7,
          ),
          Text(
            "Enviada el ${mapDays[date.weekday]!.toLowerCase()} ${date.day} de ${mapMonths[date.month]} del ${date.year}, ${DateFormat("HH:mm ").format(date)} ",
            style: TextStyle(
              fontSize: Get.height < 750 ? 12 : 14,
              // letterSpacing: 1,
              color: ColorsApp.titleDrawer,
              // fontWeight: FontWeight.w600,
            ),
          ),

          // Divider(
          //   color: Get.theme.colorScheme.onSurface,
          //   thickness: 1,
          // ),
          SizedBox(
            height: Get.height < 750 ? 15 : 17,
          ),

          subContainer(),
        ],
      ),
    ]);
  }

  Widget subContainer() {
    return Container(
      width: Get.width,
      padding: EdgeInsets.symmetric(
        horizontal: Get.height < 750 ? 10 : 15,
        vertical: Get.height < 750 ? 10 : 15,
      ),
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.background,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Fecha de revisión:",
            style: TextStyle(
              fontSize: Get.height < 750 ? 12 : 14,
              // letterSpacing: 1,
              color: Get.theme.colorScheme.primaryContainer,
              fontWeight: FontWeight.w600,
            ),
          ),
          // SizedBox(
          //   height: Get.height < 750 ? 3 : 5,
          // ),
          Text(
            "${mapDays[date.weekday]!.toLowerCase()} ${date.day} de ${mapMonths[date.month]} del ${date.year}, ${DateFormat("HH:mm ").format(date)} ",
            style: TextStyle(
              fontSize: Get.height < 750 ? 12 : 14,
              // letterSpacing: 1,
              color: ColorsApp.titleDrawer,
              // fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(
            height: Get.height < 750 ? 12 : 15,
          ),
          Text(
            "Tipo:",
            style: TextStyle(
              fontSize: Get.height < 750 ? 12 : 14,
              // letterSpacing: 1,
              color: Get.theme.colorScheme.primaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(
            height: Get.height < 750 ? 12 : 15,
          ),
        ],
      ),
    );
  }
}
