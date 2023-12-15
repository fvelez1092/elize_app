import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';

import 'package:get/get.dart';

import '../controllers/terms_conditions_controller.dart';

class TermsConditionsView extends GetView<TermsConditionsController> {
  const TermsConditionsView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          backgroundColor: Get.theme.colorScheme.background,
          body: Column(
            children: [
              MyAppBarWidget(
                  text: "Términos y condiciones",
                  onPressedBack: () => Get.back()),
              // const SizedBox(height: 15),
              Expanded(
                  child: BodyWidget(
                children: [
                  ContainerSectionWidget(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        height: 75,
                        // color: Colors.red,
                        child: Image.asset(
                          'assets/images/elize_logo.png',
                          // fit: BoxFit.contain,
                          // width: 100,
                          // height: 100,
                          // color: Colors.red,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Center(
                        child: Text("Terminos y condiciones",
                            style: TextStyle(
                              fontSize: 17,
                              color: Get.theme.colorScheme.primary,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center),
                      ),
                      const SizedBox(height: 15),
                      HtmlWidget(
                        dashboardController.modules.terminosCondiciones,
                      )
                    ],
                  )
                ],
              ))
            ],
          )),
    );
  }
}
