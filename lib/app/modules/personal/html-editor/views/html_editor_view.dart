import 'package:elize/app/modules/widgets/my_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:light_html_editor/light_html_editor.dart';
import 'package:light_html_editor/ui/button_row.dart';

import '../controllers/html_editor_controller.dart';

class MyHtmlEditorView extends GetView<MyHtmlEditorController> {
  const MyHtmlEditorView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey,
        body: Center(
          child: SizedBox(
            width: double.infinity,
            child: LightHtmlRichTextEditor(
              placeholders: [
                RichTextPlaceholder(
                  "VAR",
                  "Some longer text that got shortened!",
                ),
              ],
              onChanged: (String html) {
                // do something with the richtext
              },
              availableColors: [
                "000000",
                "FF0000",
                "00FF00",
                "0000FF",
              ],
              animatePreviewToEditorPosition: true,
              

              editorDecoration: EditorDecoration(
                inputStyle: TextStyle(
                  color: Colors.blue,
                ),
              ),
              alwaysShowButtons: true,
              additionalActionButtons: [
                MyButtonWidget(
                  text: "Custom Button",
                  onPressed: () {
                    // Custom action when the button is pressed
                    Get.snackbar("Button Pressed", "You pressed the custom button!");
                  },
                ),
              ],
              availableButtons: [
                ButtonRowType.bold,
                ButtonRowType.link,
                // quiero poder poner una tabla
                ButtonRowType.backgroundColors
              ],
              previewDecoration: RendererStyle(
                defaultBackgroundColor: Colors.red,
              ),
              showPreview: false,

              // initialValue: 'Read more at <a href="https://www.google.at">Google</a>',
            ),
          ),
        ),
      ),
    );
  }
}
