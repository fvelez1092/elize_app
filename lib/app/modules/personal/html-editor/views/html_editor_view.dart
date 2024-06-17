import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quill_html_editor/quill_html_editor.dart';

import '../controllers/html_editor_controller.dart';

class HtmlEditorView extends GetView<HtmlEditorController> {
  HtmlEditorView({super.key});
  final customToolBarList = [
    ToolBarStyle.bold,
    ToolBarStyle.italic,
    ToolBarStyle.align,
    ToolBarStyle.color,
    ToolBarStyle.background,
    ToolBarStyle.listBullet,
    ToolBarStyle.listOrdered,
    ToolBarStyle.clean,
    ToolBarStyle.addTable,
    ToolBarStyle.editTable,
  ];

  final _toolbarColor = Colors.grey.shade200;
  final _backgroundColor = Colors.white70;
  final _toolbarIconColor = Colors.black87;
  final _editorTextStyle =
      const TextStyle(fontSize: 18, color: Colors.black, fontWeight: FontWeight.normal, fontFamily: 'Roboto');
  final _hintTextStyle = const TextStyle(fontSize: 18, color: Colors.black38, fontWeight: FontWeight.normal);

  final _hasFocus = false.obs;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        resizeToAvoidBottomInset: true,
        body: Column(
          children: [
            Row(
              children: [
                // aceptar btn
                textButton(
                    text: 'Aceptar',
                    onPressed: () {
                      getHtmlText();
                    }),
                // limpiar btn
                textButton(
                    text: 'Limpiar',
                    onPressed: () {
                      clearEditor();
                    }),
                // habilitar/deshabilitar btn
                // textButton(
                //     text: 'Habilitar/Desabilitar',
                //     onPressed: () {
                //       enableEditor(!_hasFocus.value);
                //     }),
              ],
            ),
            ToolBar(
              toolBarColor: _toolbarColor,
              padding: const EdgeInsets.all(8),
              iconSize: 25,
              iconColor: _toolbarIconColor,
              activeIconColor: Colors.greenAccent.shade400,
              controller: controller.controllerEditor,
              crossAxisAlignment: WrapCrossAlignment.start,
              direction: Axis.horizontal,
              toolBarConfig: const [],
              customButtons: [
                Obx(
                  () => Container(
                    width: 25,
                    height: 25,
                    decoration: BoxDecoration(
                        color: _hasFocus.value ? Colors.green : Colors.grey, borderRadius: BorderRadius.circular(15)),
                  ),
                ),
                InkWell(
                    onTap: () => unFocusEditor(),
                    child: const Icon(
                      Icons.favorite,
                      color: Colors.black,
                    )),
                InkWell(
                    onTap: () async {
                      var selectedText = await controller.controllerEditor.getSelectedText();
                      debugPrint('selectedText $selectedText');
                      var selectedHtmlText = await controller.controllerEditor.getSelectedHtmlText();
                      debugPrint('selectedHtmlText $selectedHtmlText');
                    },
                    child: const Icon(
                      Icons.add_circle,
                      color: Colors.black,
                    )),
              ],
            ),
            Expanded(
              child: QuillHtmlEditor(
                text: "",
                hintText: 'Hint text goes here',
                controller: controller.controllerEditor,
                isEnabled: true,
                ensureVisible: false,
                minHeight: 500,
                autoFocus: false,
                textStyle: _editorTextStyle,
                hintTextStyle: _hintTextStyle,
                hintTextAlign: TextAlign.start,
                padding: const EdgeInsets.only(left: 10, top: 10),
                hintTextPadding: const EdgeInsets.only(left: 20),
                backgroundColor: _backgroundColor,
                inputAction: InputAction.newline,
                onEditingComplete: (s) => debugPrint('Editing completed $s'),
                loadingBuilder: (context) {
                  return const Center(
                      child: CircularProgressIndicator(
                    strokeWidth: 1,
                    color: Colors.red,
                  ));
                },
                onFocusChanged: (focus) {
                  debugPrint('has focus $focus');
                  // setState(() {
                  //   _hasFocus = focus;
                  // });
                  _hasFocus.value = focus;
                },
                onTextChanged: (text) => debugPrint('widget text change $text'),
                onEditorCreated: () {
                  debugPrint('Editor has been loaded');
                  setHtmlText(Get.arguments);
                },
                onEditorResized: (height) => debugPrint('Editor resized $height'),
                onSelectionChanged: (sel) => debugPrint('index ${sel.index}, range ${sel.length}'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget textButton({required String text, required VoidCallback onPressed}) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: MaterialButton(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          color: _toolbarIconColor,
          onPressed: onPressed,
          child: Text(
            text,
            style: TextStyle(color: _toolbarColor),
          )),
    );
  }

  ///[getHtmlText] to get the html text from editor
  void getHtmlText() async {
    String? htmlText = await controller.controllerEditor.getText();
    // debugPrint(htmlText);
    Get.back(result: htmlText);
  }

  ///[setHtmlText] to set the html text to editor
  void setHtmlText(String text) async {
    await controller.controllerEditor.setText(text);
  }

  ///[insertNetworkImage] to set the html text to editor
  void insertNetworkImage(String url) async {
    await controller.controllerEditor.embedImage(url);
  }

  ///[insertVideoURL] to set the video url to editor
  ///this method recognises the inserted url and sanitize to make it embeddable url
  ///eg: converts youtube video to embed video, same for vimeo
  void insertVideoURL(String url) async {
    await controller.controllerEditor.embedVideo(url);
  }

  /// to set the html text to editor
  /// if index is not set, it will be inserted at the cursor postion
  void insertHtmlText(String text, {int? index}) async {
    await controller.controllerEditor.insertText(text, index: index);
  }

  /// to clear the editor
  void clearEditor() => controller.controllerEditor.clear();

  // /// to enable/disable the editor
  // void enableEditor(bool enable) => controller.controllerEditor.enableEditor(enable);

  /// method to un focus editor
  void unFocusEditor() => controller.controllerEditor.unFocus();
}
