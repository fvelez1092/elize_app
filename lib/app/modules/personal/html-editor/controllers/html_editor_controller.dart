import 'package:get/get.dart';
import 'package:quill_html_editor/quill_html_editor.dart';

class HtmlEditorController extends GetxController {
  late QuillEditorController controllerEditor;

  @override
  void onInit() {
    controllerEditor = QuillEditorController();
    // controllerEditor.setText(Get.arguments);
    controllerEditor.onTextChanged((text) {
      // debugPrint('listening to $text');
    });
    controllerEditor.onEditorLoaded(() {
      // debugPrint('Editor Loaded :)');
    });
    super.onInit();
  }

  @override
  void onClose() {
    controllerEditor.dispose();
    super.onClose();
  }
}
