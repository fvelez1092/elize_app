import 'package:elize/app/data/models/representative/version_response_model.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/logo_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';

import '../controllers/change_registers_controller.dart';

class ChangeRegistersView extends GetView<ChangeRegistersController> {
  const ChangeRegistersView({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            children: [
              MyAppBarWidget(
                  text: "Registro de cambios", onPressedBack: () => Get.back()),
              // const SizedBox(height: 15),
              Expanded(
                  child: BodyWidget(
                children: [
                  ContainerSectionWidget(
                    children: [
                      const LogoWidget(),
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
                      const SizedBox(height: 10),
                      Obx(() => Column(
                            children: controller.versions
                                .map(
                                  (e) => Container(
                                    // color: Colors.red.shade100,
                                    margin: const EdgeInsets.only(bottom: 10),
                                    child: ExpansionTile(
                                      title: versionMain(e),
                                      tilePadding: const EdgeInsets.all(0),
                                      childrenPadding: const EdgeInsets.only(
                                        bottom: 10,
                                      ),
                                      children: [
                                        HtmlWidget(
                                          e.descripcion,
                                          textStyle: const TextStyle(
                                            fontSize: 13,
                                            // fontWeight: FontWeight.bold,
                                          ),
                                          // overflow: TextOverflow.ellipsis,
                                          // softWrap: false,
                                          // maxLines: 2,
                                        )
                                      ],
                                    ),
                                  ),
                                )
                                .toList(),
                          ))
                    ],
                  )
                ],
              ))
            ],
          ),
        ));
  }

  Column versionMain(Version e) {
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
