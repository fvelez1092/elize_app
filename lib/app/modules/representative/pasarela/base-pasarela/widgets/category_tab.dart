import 'package:flutter/material.dart';

/// Widget de categoria con icono y nombre
///
/// Muestra una categoria como un boton circular con icono
/// y texto descriptivo debajo. Usado en tabs de navegacion.
///
/// Parametros:
/// - [name]: Nombre de la categoria
/// - [icon]: Ruta del asset del icono
/// - [color]: Color de fondo del contenedor del icono
/// - [func]: Callback al hacer tap
class CategoryTab extends StatelessWidget {
  final String name;
  final String icon;
  final int color;
  final VoidCallback? func;

  const CategoryTab({
    super.key,
    this.func,
    required this.name,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: func,
      child: Column(
        children: [
          Container(
            width: 50.0,
            height: 50.0,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15.0),
              color: Color(color),
            ),
            child: Center(
              child: Image.asset(
                icon,
                width: 40.0,
                height: 40.0,
              ),
            ),
          ),
          const SizedBox(height: 10.0),
          Text(
            name,
            style: const TextStyle(
              fontSize: 12.0,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
