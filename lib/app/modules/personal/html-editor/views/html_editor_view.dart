import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:fl_html_editor/fl_html_editor.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/html_editor_controller.dart';

class MyHtmlEditorView extends GetView<MyHtmlEditorController> {
  MyHtmlEditorView({super.key});
  final HtmlEditorController controllerh = HtmlEditorController();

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
                  text: "HTML Editor",
                  withPadding: false,
                  onPressedBack: () {
                    Get.back();
                  },
                ),
                HtmlEditor(
                  controller: controllerh,
                  height: 300,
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
