import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InputBoxChatWidget extends StatelessWidget {
  InputBoxChatWidget({super.key, required this.handleSubmitted, required this.focusNode, this.onTap});
  final TextEditingController textController = TextEditingController();
  final FocusNode focusNode;
  final Function(String) handleSubmitted;
  final Function? onTap;
  final _isWriting = false.obs;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.primaryContainer.withOpacity(0.2),
        // border: Border(
        // top: BorderSide(color: Colors.black, width: 1),
        // ),
        borderRadius: const BorderRadius.all(Radius.circular(100)),
      ),
      height: 55,
      padding: const EdgeInsets.only(left: 18),
      child: Row(
        children: [
          Flexible(
            child: TextField(
              onTap: onTap as void Function()?,
              cursorHeight: 20,
              style: const TextStyle(color: Colors.black87, fontSize: 14),
              controller: textController,
              keyboardType: TextInputType.multiline,
              maxLines: null,
              onSubmitted: (_) {
                _handleSubmitted(textController.text);

                // sacar el foco del teclado y el cursor

                // focusNode.unfocus();
                // focusNode.requestFocus();
              },
              onChanged: (value) {
                // if (value.trim().isNotEmpty && !_isWriting) {

                // } else if (value.trim().isEmpty && _isWriting) {
                //   _handleWritting();
                // }
                // setState(() {
                //   var writtingOld = _isWriting;
                //   _isWriting = value.trim().isNotEmpty;
                //   _handleWritting(writtingOld);
                // });
                if (value.trim().isNotEmpty && !_isWriting.value) {
                  _isWriting.value = true;
                } else if (value.trim().isEmpty && _isWriting.value) {
                  _isWriting.value = false;
                }
              },
              focusNode: focusNode,
              decoration: const InputDecoration.collapsed(
                hintText: 'Escribe un mensaje',
                hintStyle: TextStyle(fontSize: 16),
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            child: IconTheme(
              data: const IconThemeData(color: Colors.blue),
              child: Obx(
                () => IconButton(
                    highlightColor: Colors.transparent,
                    splashColor: Get.theme.colorScheme.primary,
                    icon: Transform.translate(
                      offset: const Offset(0, -2),
                      child: Transform.rotate(
                        angle: -3.1415 / 4.0,
                        child: const Icon(
                          Icons.send,
                        ),
                      ),
                    ),
                    onPressed:

                        //  _isWriting
                        //     ? () => _handleSubmitted(_textController.text.trim())
                        //     : null,

                        _isWriting.value ? () => _handleSubmitted(textController.text) : null),
              ),
            ),
          ),
        ],
      ),
    );
  }

  _handleSubmitted(String text) {
    if (text.isEmpty) return;
    _isWriting.value = false;
    // print(text);
    textController.clear();
    // focusNode.requestFocus();
    handleSubmitted(text);
  }
}
