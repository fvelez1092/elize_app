import 'package:flutter/material.dart';
import 'package:get/get.dart';


class InputBoxChatWidget extends StatelessWidget {
  final TextEditingController textController = TextEditingController();
  final FocusNode focusNode;
  final Function(String) handleSubmitted;
  final Function(double) onHeightChanged;
  final Function? onTap;
  final bool? isDisabled;
  final String disabledPlaceholder;
  final _isWriting = false.obs;
  final _characterCount = 0.obs; // Contador de caracteres para la barra de progreso
  final _currentHeight = 55.0.obs;
  static const int _maxCharacters = 180; // Límite máximo de caracteres

  InputBoxChatWidget({
    super.key, 
    required this.handleSubmitted, 
    required this.focusNode,
    required this.onHeightChanged,
    this.onTap,
    this.isDisabled,
    this.disabledPlaceholder = 'No puedes responder a esta comunicación',
  });

  /// Obtiene el color de la barra de progreso según el número de caracteres
  Color _getProgressBarColor() {
    final count = _characterCount.value;
    if (count <= 120) return Colors.green; // Verde hasta 120 caracteres
    if (count <= 150) return Colors.orange; // Naranja de 121 a 150
    return Colors.red; // Rojo de 151 a 180
  }

  /// Calcula el progreso como porcentaje (0.0 a 1.0)
  double _getProgress() => (_characterCount.value / _maxCharacters).clamp(0.0, 1.0);

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Column(
      children: [
        // Barra de progreso de caracteres
        Obx(() => _characterCount.value > 0 
          ? Container(
              height: 2,
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(1), // antes 1
                color: Colors.grey. withValues(alpha: 0.3),
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: _getProgress(),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(1),
                      color: _getProgressBarColor(),
                    ),
                  ),
                ),
              ),
            )
          : const SizedBox.shrink()),
        // Input de chat
        Container(
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.primaryContainer. withValues(alpha: 0.2),
        borderRadius: BorderRadius.all(Radius.circular(25)),
      ),
      constraints: const BoxConstraints(
        minHeight: 55,
        maxHeight: 120, // Altura máxima para 4 líneas aproximadamente
      ),
      padding: const EdgeInsets.only(left: 25, top: 3, bottom: 4),
      child: Row(
       // crossAxisAlignment: CrossAxisAlignment.end, // Alinear al fondo para el botón de enviar
        children: [
          Flexible(
            child: TextField(
              enabled: !(isDisabled ?? false),
              onTap: (isDisabled ?? false) ? null : (onTap as void Function()?),
              cursorHeight: 20,
              style: TextStyle(
                color: (isDisabled ?? false) ? Colors.grey : Get.theme.colorScheme.onSurface, 
                fontSize: 14
              ),
              controller: textController,
              keyboardType: TextInputType.multiline,
              maxLines: 4, // Máximo 4 líneas
              minLines: 1, // Mínimo 1 línea
              textAlignVertical: TextAlignVertical.center,
              onSubmitted: (isDisabled ?? false) ? null : (_) {
                _handleSubmitted(textController.text);

                // sacar el foco del teclado y el cursor

                // focusNode.unfocus();
                // focusNode.requestFocus();
              },
              onChanged: (isDisabled ?? false) ? null : (value) {
                // Limitar caracteres a 180 y actualizar contador
                if (value.length > _maxCharacters) {
                  textController.text = value.substring(0, _maxCharacters);
                  textController.selection = TextSelection.fromPosition(
                    TextPosition(offset: _maxCharacters),
                  );
                  return;
                }
                
                _characterCount.value = value.length;
                
                // Calcular altura basada en el número de líneas
                final numLines = '\n'.allMatches(value).length + 1;
                final newHeight = numLines <= 1 ? 55.0 : 
                                numLines >= 4 ? 120.0 : 
                                55.0 + ((numLines - 1) * 22.0);
                
                if (newHeight != _currentHeight.value) {
                  _currentHeight.value = newHeight;
                  onHeightChanged(newHeight);
                }
                
                if (value.trim().isNotEmpty && !_isWriting.value) {
                  _isWriting.value = true;
                } else if (value.trim().isEmpty && _isWriting.value) {
                  _isWriting.value = false;
                }
              },
              focusNode: focusNode,
              decoration: InputDecoration.collapsed(
                hintText: (isDisabled ?? false) ? disabledPlaceholder : 'Escribe un mensaje',
                hintStyle: TextStyle(
                  fontSize: 16,
                  color: (isDisabled ?? false) ? Colors.grey : null,
                ),
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            child: IconTheme(
              data: const IconThemeData(color: Colors.blue),
              child: IconButton(
                highlightColor: Colors.transparent,
                splashColor: Get.theme.colorScheme.primary,
                icon: Transform.translate(
                  offset: const Offset(0, -2),
                  child: Transform.rotate(
                    angle: -3.1415 / 4.0,
                    child: Icon(
                      Icons.send,
                      color: (isDisabled ?? false) ? Colors.grey : null,
                    ),
                  ),
                ),
                onPressed: (isDisabled ?? false) 
                    ? null 
                    : () {
                        if (textController.text.trim().isNotEmpty && 
                            textController.text.length <= _maxCharacters) {
                          _handleSubmitted(textController.text);
                        }
                      },
              ),
            ),
          ),
        ],
      ),
    ),
      ],
    );
  }

  _handleSubmitted(String text) {
    if (text.isEmpty) return;
    _isWriting.value = false;
    _characterCount.value = 0; // Limpiar contador al enviar mensaje
    textController.clear();
    handleSubmitted(text);
  }
}
