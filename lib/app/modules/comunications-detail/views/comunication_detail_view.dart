import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/header_sub_section_widget.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';

import 'package:get/get.dart';
// import 'package:flutter_html/flutter_html.dart';

import '../controllers/comunication_detail_controller.dart';

class ComunicationDetailView extends GetView<ComunicationDetailController> {
  const ComunicationDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(children: [
          // AppBarWidget(
          //   text: "Detalle de comunicación",
          //   onPressedBack: () {
          //     Get.find<ComunicationsController>().navigatorKey.currentState!.pop();
          //   },
          // ),
          HeaderSubSectionWidget(
            onTap: () {
              Get.back();
            },
            title: "Comunicacion detalle",
            isOnlyTilte: true,
          ),
          const SizedBox(height: 15),
          Expanded(
            child: BodyWidget(children: [
              ContainerSectionWidget(
                children: [
                  Text(
                    controller.comunication.tipoComunicacion,
                    style: const TextStyle(
                      fontSize: 17,
                      color: ColorsApp.negroTitles,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Row(
                    children: [
                      const Icon(
                        Icons.check_box_outlined,
                        size: 20,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      Text(
                        controller.comunication.comunicado,
                        style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: ColorsApp.titleDrawer),
                      ),
                    ],
                  ),
                  Divider(
                    color: Get.theme.colorScheme.onSurface,
                    thickness: 1,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  const Text(
                    "Asunto",
                    style: TextStyle(
                      fontSize: 17,
                      color: ColorsApp.negroTitles,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    controller.comunication.asunto,
                    style: const TextStyle(
                      fontSize: 16,
                      color: ColorsApp.titleDrawer,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  const Text(
                    "Detalle",
                    style: TextStyle(
                      fontSize: 17,
                      color: ColorsApp.negroTitles,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  // Text(
                  //   controller.comunication.detalle,
                  //   style: TextStyle(
                  //     fontSize: 16,
                  //     color: Get.theme.colorScheme.onSurface,
                  //     fontWeight: FontWeight.w600,
                  //   ),
                  // ),
                  // print html
                  // Html(data: controller.comunication.detalle),
                  Obx(()=>controller.isLoading.value ? 
                  const Center(child: CircularProgressIndicator()) 
                  : HtmlWidget(controller.comunication.detalle ??""))
                ],
              ),
            ]),
          ),
        ]),
      ),
    );
  }
}
