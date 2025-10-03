import 'package:flutter/material.dart';

/// Widget de dialogo customizado para DataWeb
///
/// DEPRECATED: Este widget esta siendo reemplazado por GetX dialogs nativos.
/// Se mantiene temporalmente para retrocompatibilidad.
///
/// Uso recomendado:
/// ```dart
/// Get.dialog(
///   AlertDialog(
///     title: const Text('Titulo'),
///     content: Text('Descripcion'),
///     actions: [
///       TextButton(
///         onPressed: () => Get.back(),
///         child: const Text('OK'),
///       ),
///     ],
///   ),
/// );
/// ```
@Deprecated('Use Get.dialog con AlertDialog nativo en su lugar')
class DataWebDialog {
  final BuildContext buildContext;

  const DataWebDialog({required this.buildContext});

  static DataWebDialog of(BuildContext context) =>
      DataWebDialog(buildContext: context);

  /// Muestra un dialogo informativo con titulo y descripcion
  ///
  /// [title] Titulo del dialogo
  /// [description] Descripcion o mensaje del dialogo
  void infoDialog({
    required String title,
    required String description,
  }) {
    showDialog(
      context: buildContext,
      builder: (ctx) {
        return AlertDialog(
          title: const Icon(Icons.info_outline),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(title),
              Text(description),
              MaterialButton(
                onPressed: () {
                  Navigator.pop(buildContext);
                },
                color: Colors.blue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: const Text(
                  'OK',
                  style: TextStyle(
                    fontSize: 12.0,
                    color: Colors.white,
                  ),
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
