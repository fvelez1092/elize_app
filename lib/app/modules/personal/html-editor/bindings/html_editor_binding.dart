import 'package:get/get.dart';

import '../controllers/html_editor_controller.dart';

class HtmlEditorBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MyHtmlEditorController>(
      () => MyHtmlEditorController(),
    );
  }
}
