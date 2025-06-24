import 'package:elize/app/modules/utils/html_content_utils.dart';
import 'package:fl_html_editor/fl_html_editor.dart';
import 'package:get/get.dart';
// import 'package:quill_html_editor/quill_html_editor.dart';

class MyHtmlEditorController extends GetxController {
  var htmlinit = Get.arguments ?? '';
  final HtmlEditorController controllerh = HtmlEditorController();

  @override
  void onInit() async {
    // Preparar el contenido para edición
    String contentForEditing = HtmlContentUtils.prepareForEditing(htmlinit);

    await controllerh.setHtml(contentForEditing);

    super.onInit();
  }

  /// Obtiene el contenido del editor y lo prepara para almacenamiento
  Future<String> getContentForStorage() async {
    String editorContent = await controllerh.getHtml();
    return HtmlContentUtils.prepareForStorage(editorContent);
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
