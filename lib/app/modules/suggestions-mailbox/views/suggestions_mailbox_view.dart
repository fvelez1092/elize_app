import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/modules/widgets/my_button_widget.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/suggestions_mailbox_controller.dart';

class SuggestionsMailboxView extends GetView<SuggestionsMailboxController> {
  final textcontroller = TextEditingController();
  final FocusNode focusNode = FocusNode();

  SuggestionsMailboxView({super.key});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          backgroundColor: Get.theme.colorScheme.background,
          body: Column(
            children: [
              MyAppBarWidget(
                  text: "Buzón de sugerencias",
                  onPressedBack: () => Get.back()),
              const SizedBox(height: 15),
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
                      Text(
                          "Describe alguna sugerencia que tengas, ¡te escuchamos!",
                          style: Get.textTheme.titleMedium),
                      const SizedBox(height: 15),
                      Container(
                        width: double.infinity,
                        height: 150,
                        decoration: BoxDecoration(
                          color: Get.theme.colorScheme.surface,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              spreadRadius: 5,
                              blurRadius: 7,
                              offset: const Offset(
                                  0, 3), // changes position of shadow
                            ),
                          ],
                        ),
                        child: TextFormField(
                          controller: textcontroller,
                          focusNode: focusNode,
                          maxLines: 5,
                          decoration: const InputDecoration(
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.all(10)),
                        ),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        "La información que nos proporciones será utilizada para mejorar la aplicación.",
                        style: Get.textTheme.titleSmall,
                      ),
                      const SizedBox(height: 15),
                      MyButtonWidget(
                          onPressed: () {
                            if (textcontroller.text.isNotEmpty) {
                              controller.sendSuggestions(
                                  text: textcontroller.text);
                            } else {
                              // foco en el textfield
                              focusNode.requestFocus();
                            }
                          },
                          text: "Enviar")
                    ],
                  )
                ],
              ))
            ],
          )),
    );
  }
}
