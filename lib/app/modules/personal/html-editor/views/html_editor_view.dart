import 'dart:convert';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:fl_html_editor/fl_html_editor.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:html_unescape/html_unescape.dart';

import '../controllers/html_editor_controller.dart';

class MyHtmlEditorView extends GetView<MyHtmlEditorController> {
  const MyHtmlEditorView({super.key});
  // var htmlinit = Get.arguments ?? '';
  // final HtmlEditorController controllerh = HtmlEditorController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          backgroundColor: Get.theme.colorScheme.inverseSurface,
          body: Padding(
            padding: GlobalMemory.to.padding,
            child: Column(
              children: [
                MyAppBarWidget(
                  text: "Editar html",
                  withPadding: false,
                  onPressedBack: () async {
                    // Decodificar caracteres Unicode
                    var text = await controller.controllerh.getHtml();
                    var decodedText = jsonDecode('"$text"');

                    // Convertir entidades HTML
                    var unescapedHtml = HtmlUnescape().convert(decodedText);

                    print(unescapedHtml);

                    Get.back(
                      // aqui enviar el contenido del editor
                      result: unescapedHtml,
                    );
                  },
                ),
                HtmlEditor(
                  settings: EditorSettings(
                    initialContent: controller.htmlinit,
                  ),
                  controller: controller.controllerh,
                  height: 300,
                  toolbarSettings: ToolbarSettings(),
                  onChanged: (content) {
                    print('Content changed: $content');
                  },
                ),
              ],
            ),
          )),
    );
  }
}
