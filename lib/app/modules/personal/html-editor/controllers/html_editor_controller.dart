import 'dart:convert';

import 'package:fl_html_editor/fl_html_editor.dart';
import 'package:get/get.dart';
// import 'package:quill_html_editor/quill_html_editor.dart';

class MyHtmlEditorController extends GetxController {
  var htmlinit = Get.arguments ?? '';
  final HtmlEditorController controllerh = HtmlEditorController();

  @override
  void onInit() async {
    

    await controllerh.setHtml(htmlinit);

    super.onInit();
  }

  // late QuillEditorController controllerEditor;

  // @override
  // void onInit() {
  //   controllerEditor = QuillEditorController();
  //   // controllerEditor.setText(Get.arguments);
  //   controllerEditor.onTextChanged((text) {
  //     // debugPrint('listening to $text');
  //   });
  //   controllerEditor.onEditorLoaded(() {
  //     // debugPrint('Editor Loaded :)');
  //   });
  //   super.onInit();
  // }

  // @override
  // void onClose() {
  //   controllerEditor.dispose();
  //   super.onClose();
  // }
}
