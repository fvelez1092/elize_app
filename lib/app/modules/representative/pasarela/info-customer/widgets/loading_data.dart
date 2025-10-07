import 'package:flutter/material.dart';

/// Widget de dialogo de carga con indicador circular
///
/// Widget reutilizable para mostrar un indicador de carga
/// mientras se ejecutan operaciones asincronas.
///
/// Uso:
/// ```dart
/// showDialog(
///   context: context,
///   barrierDismissible: false,
///   builder: (context) => const LoadingData(
///     textLoading: 'Procesando...',
///   ),
/// );
/// ```
class LoadingData extends StatelessWidget {
  /// Texto a mostrar junto al indicador de carga
  final String textLoading;

  const LoadingData({
    super.key,
    this.textLoading = 'Cargando...',
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        margin: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(6.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation(Colors.black),
              ),
              const SizedBox(width: 26.0),
              Flexible(
                child: Text(
                  textLoading,
                  style: const TextStyle(color: Colors.black),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
