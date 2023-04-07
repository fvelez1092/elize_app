import 'package:elize/app/modules/collecting/widgets/card_pay_widget.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/header_sub_section_widget.dart';
import 'package:elize/app/modules/widgets/my_title_bar_widget.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/collecting_controller.dart';

class CollectingView extends GetView<CollectingController> {
  final isActivities = true.obs;

  CollectingView({super.key});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(children: [
          HeaderSubSectionWidget(
            onTap: () {
              // showNotification();
              Get.back();
            },
            isFirstActivate: isActivities,
            title: "Colecturia",
            subTitle1: "Pagos pendientes",
            subTitle2: "Pagos realizados",
          ),
          Obx(() => isActivities.value ? _payP() : const SizedBox())
        ]),
        // floatingActionButton: Obx(() => !isActivities.value &&
        //         controller.activitie.aulaVirtual.botonTrabajar &&
        //         isActive
        //     ? myFloatingActionButton(
        //         files: controller.activitie.detalle.archivos,
        //         coment: controller.activitie.detalle.comentarios,
        //       )
        //     : const SizedBox.shrink()),
      ),
    );
  }

  Widget _payP() {
    return BodyWidget(children: [
      const SizedBox(height: 15),
      ContainerSectionWidget(children: [
        MyTitleBarWidget(
          title: "Total a pagar:",
          sizeTitle: 18,
          paddingbottom: 6,
          actions: [
            Text(
              "\$ 76.00",
              style: TextStyle(
                color: Get.theme.colorScheme.primary,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        const CardPayWidget(),
        const SizedBox(height: 10),
        const CardPayWidget(),
        const SizedBox(height: 10),
        const CardPayWidget(),
        const SizedBox(height: 10),
      ])
    ]);
  }
}
