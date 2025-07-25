import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:fl_html_editor/fl_html_editor.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

import '../controllers/html_editor_controller.dart';

class MyHtmlEditorView extends GetView<MyHtmlEditorController> {
  const MyHtmlEditorView({super.key});

  // var htmlinit = Get.arguments ?? '';
  // final HtmlEditorController controllerh = HtmlEditorController();

  @override
  Widget build(BuildContext context) {
    Logger _logger = Logger();
    return SafeArea(
      child: Scaffold(
          backgroundColor: Get.theme.colorScheme.inverseSurface,
          body: Padding(
            padding: GlobalMemory.to.padding,
            child: Column(
              children: [
                MyAppBarWidget(
                  text: 'Editor de texto',
                  withPadding: false,
                  onPressedBack: () async {
                    // Usar el método del controlador para procesar el contenido
                    String processedContent =
                        await controller.getContentForStorage();

                    Get.back(
                      result: processedContent,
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
                    _logger.i('Content changed: $content');
                  },
                ),
              ],
            ),
          )),
    );
  }
}
