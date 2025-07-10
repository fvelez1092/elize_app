import 'package:flutter/material.dart';

/// Widget para mostrar filtros horizontales deslizables
///
/// Permite mostrar una lista de widgets de filtro en una fila horizontal
/// con scroll cuando el contenido excede el ancho de la pantalla.
///
/// Características:
/// - Scroll horizontal con physics de rebote
/// - Espaciado automático entre elementos
/// - Soporte para modo reactivo (futuras extensiones)
///
/// Uso típico:
/// ```dart
/// FilterWidget(
///   items: [
///     BoxFilterWidget(text: "Estado", onTap: () {}),
///     BoxFilterWidget(text: "Categoría", onTap: () {}),
///   ],
/// )
/// ```
class FilterWidget extends StatelessWidget {
  const FilterWidget({super.key, required this.items, this.isReactive = false});

  /// Si el widget debe comportarse de manera reactiva a cambios
  final bool isReactive;

  /// Lista de widgets de filtro a mostrar horizontalmente
  final List<Widget> items;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        // child: wrapObx(),
        child: Row(
          children:
              // put space between items
              items.map((e) {
            final index = items.indexOf(e);
            return index == items.length - 1
                ? e
                : wrapContainerWithMarginRigth(e);
          }).toList(),
        ),
      ),
    );
  }

  // Widget wrapObx() {
  //   var child = Row(
  //     children:
  //         // put space between items
  //         items.map((e) {
  //       final index = items.indexOf(e);
  //       return index == items.length - 1 ? e : wrapContainerWithMarginRigth(e);
  //     }).toList(),
  //   );
  //   return isReactive ? Obx(() => child) : child;
  // }
}

/// Envuelve un widget con margen derecho para espaciado entre filtros
///
/// [child] Widget a envolver con margen
///
/// Returns: Container con margen derecho de 10px
Container wrapContainerWithMarginRigth(Widget child) {
  return Container(
    margin: const EdgeInsets.only(right: 10),
    child: child,
  );
}
