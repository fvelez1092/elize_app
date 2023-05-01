import 'package:elize/app/data/models/version_response_model.dart';
import 'package:elize/app/modules/class-activities/widgets/app_bar_widget.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';

import 'package:get/get.dart';

import '../controllers/change_registers_controller.dart';

class ChangeRegistersView extends GetView<ChangeRegistersController> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          body: Column(
        children: [
          AppBarWidget(
              text: "Registro de cambios", onPressedBack: () => Get.back()),
          const SizedBox(height: 15),
          Expanded(
              child: BodyWidget(
            children: [
              ContainerSectionWidget(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    // color: Colors.red,
                    child: Image.asset(
                      'assets/images/elizelogo.png',
                      // fit: BoxFit.contain,
                      // width: 100,
                      // height: 100,
                      // color: Colors.red,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Container(
                    alignment: Alignment.center,
                    child: Text(
                      "Versiones",
                      style: TextStyle(
                          fontSize: 16,
                          color: Get.theme.colorScheme.primary,
                          fontWeight: FontWeight.w900),
                    ),
                  ),
                  const SizedBox(height: 15),
                  Obx(() => Column(
                        children: controller.versions
                            .map(
                              (e) => ExpansionTile(
                                title: versionMain(e),
                                children: [
                                  Row(
                                    children: [
                                      const Text("Descripción: ",
                                          style: TextStyle(fontSize: 13)),
                                      Expanded(
                                        child: HtmlWidget(
                                          e.descripcion,
                                          textStyle: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                          ),
                                          // overflow: TextOverflow.ellipsis,
                                          // softWrap: false,
                                          // maxLines: 2,
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            )
                            .toList(),
                      ))
                ],
              )
            ],
          ))
        ],
      )),
    );
  }

  Column versionMain(VersionResponseModel e) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text("Versión: ", style: TextStyle(fontSize: 13)),
            Text(e.version,
                style:
                    const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 5),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Publicada el ", style: TextStyle(fontSize: 13)),
            Expanded(
              child: Text(
                e.fechaProduccion2,
                style:
                    const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                // overflow: TextOverflow.ellipsis,
                // softWrap: false,
                maxLines: 2,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
