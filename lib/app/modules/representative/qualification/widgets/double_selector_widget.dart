import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:elize/app/modules/widgets/elize_surface.dart';
import 'package:elize/app/themes/elize_theme.dart';
import '../controllers/qualification_controller.dart';

class TrimestreGroup {
  final dynamic header;
  final List<dynamic> items;
  TrimestreGroup({required this.header, required this.items});
}

class DoubleSelectorWidget extends StatefulWidget {
  final QualificationController controller;

  const DoubleSelectorWidget({super.key, required this.controller});

  @override
  State<DoubleSelectorWidget> createState() => _DoubleSelectorWidgetState();
}

class _DoubleSelectorWidgetState extends State<DoubleSelectorWidget> {
  int?
      userSelectedGroupId; // Guarda el trimestre que el usuario toque manualmente

  // Función para determinar colores e íconos basados en el nombre (Foto de referencia)
  Map<String, dynamic> _getStyleFromName(String name, bool dark) {
    final lower = name.toLowerCase();
    final Color color;
    final IconData icon;
    // Mantener todas las evaluaciones en el acento de marca evita que el
    // selector parezca cambiar de tema según el parcial seleccionado.
    color = dark ? const Color(0xFFFFB56F) : ElizePalette.orange;
    if (lower.contains('formativa')) {
      icon = Icons.edit_document;
    } else if (lower.contains('examen')) {
      icon = Icons.assignment_outlined;
    } else if (lower.contains('proyecto')) {
      icon = Icons.assignment_turned_in_outlined;
    } else if (lower.contains('promedio')) {
      icon = Icons.check_circle_outline;
    } else {
      icon = Icons.note_alt_outlined;
    }
    return {'icon': icon, 'color': color};
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final partials = widget.controller.partials;
      final selectedId = widget.controller.idPartialSelected.value;

      if (partials.isEmpty) return const SizedBox.shrink();

      // 1. Agrupar la lista plana del controlador
      List<TrimestreGroup> groups = [];
      TrimestreGroup? currentGroup;
      TrimestreGroup? activeGroup; // El trimestre que se debe mostrar abierto

      for (var p in partials) {
        // Según tu controlador, los headers de trimestre tienen ID negativo (ej. -1, -2) y > -100
        if (p.id < 0 && p.id > -100) {
          currentGroup = TrimestreGroup(header: p, items: []);
          groups.add(currentGroup);
        } else {
          currentGroup?.items.add(p);
          // Si encontramos la nota seleccionada actualmente, marcamos su grupo como el activo
          if (p.id.toString() == selectedId && currentGroup != null) {
            activeGroup = currentGroup;
          }
        }
      }

      // 2. Definir qué grupo mostrar
      if (userSelectedGroupId != null) {
        activeGroup = groups.firstWhere(
          (g) => g.header.id == userSelectedGroupId,
          orElse: () => groups.isNotEmpty
              ? groups.first
              : TrimestreGroup(header: null, items: []),
        );
      } else {
        activeGroup ??= groups.isNotEmpty ? groups.first : null;
      }

      return Column(
        children: [
          _buildTrimestreRow(groups, activeGroup),
          const SizedBox(height: 12),
          if (activeGroup != null)
            _buildEvaluationsRow(activeGroup, selectedId),
        ],
      );
    });
  }

  // ---- FILA 1: TRIMESTRES (Píldora Azul) ----
  Widget _buildTrimestreRow(
      List<TrimestreGroup> groups, TrimestreGroup? activeGroup) {
    final surfaces = Get.theme.extension<ElizeSurfaces>()!;
    final scheme = Get.theme.colorScheme;
    final active = surfaces.isDark ? const Color(0xFFFFA54D) : scheme.primary;
    return ElizeGlass(
      blur: true,
      highContrast: true,
      radius: 35,
      child: SizedBox(
        height: 60,
        child: Row(
          children: [
            const SizedBox(width: 8),
            Icon(Icons.keyboard_arrow_left,
                color: scheme.onSurfaceVariant.withValues(alpha: .72)),
            Expanded(
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: groups.length,
                separatorBuilder: (_, __) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  child: VerticalDivider(
                      width: 1,
                      thickness: 1,
                      color: surfaces.edge.withValues(alpha: .42)),
                ),
                itemBuilder: (context, index) {
                  final group = groups[index];
                  final isSelected = activeGroup?.header.id == group.header.id;
                  final String groupName =
                      group.header.nombre.toString(); // "Primer Trimestre"

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        userSelectedGroupId = group.header.id;
                      });
                      // Auto-seleccionar la primera evaluación de este trimestre para que pida los datos a la API
                      if (group.items.isNotEmpty) {
                        widget.controller
                            .onchangePartial(group.items.first.id.toString());
                      }
                    },
                    child: Center(
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 10),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? active.withValues(
                                  alpha: surfaces.isDark ? .24 : .13,
                                )
                              : Colors.transparent,
                          border: isSelected
                              ? Border.all(color: active.withValues(alpha: .42))
                              : null,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          groupName.replaceAll(" ",
                              "\n"), // Salto de línea para que quede compacto
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color:
                                isSelected ? active : scheme.onSurfaceVariant,
                            fontWeight:
                                isSelected ? FontWeight.w600 : FontWeight.w500,
                            fontSize: 12,
                            height: 1.1,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Icon(Icons.keyboard_arrow_right,
                color: scheme.onSurfaceVariant.withValues(alpha: .72)),
            const SizedBox(width: 8),
          ],
        ),
      ),
    );
  }

  // ---- FILA 2: EVALUACIONES (Formativa, Examen, etc con Íconos) ----
  Widget _buildEvaluationsRow(TrimestreGroup activeGroup, String selectedId) {
    final surfaces = Get.theme.extension<ElizeSurfaces>()!;
    final scheme = Get.theme.colorScheme;
    final dark = surfaces.isDark;
    return ElizeGlass(
      blur: true,
      highContrast: true,
      radius: 35,
      child: SizedBox(
        height: 90,
        child: Row(
          children: [
            const SizedBox(width: 8),
            Icon(Icons.keyboard_arrow_left,
                color: scheme.onSurfaceVariant.withValues(alpha: .72)),
            Expanded(
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: activeGroup.items.length,
                separatorBuilder: (_, __) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 25),
                  child: VerticalDivider(
                      width: 1,
                      thickness: 1,
                      color: surfaces.edge.withValues(alpha: .42)),
                ),
                itemBuilder: (context, index) {
                  final item = activeGroup.items[index];
                  final String itemId = item.id.toString();
                  final String itemName =
                      item.nombre.toString(); // "Formativa", "Examen"...
                  final bool isSelected = itemId == selectedId;

                  final style = _getStyleFromName(itemName, dark);

                  return GestureDetector(
                    onTap: () => widget.controller.onchangePartial(itemId),
                    child: Center(
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? (style['color'] as Color).withValues(
                                  alpha: dark ? .2 : .12,
                                )
                              : Colors.transparent,
                          border: isSelected
                              ? Border.all(
                                  color: (style['color'] as Color)
                                      .withValues(alpha: .42),
                                )
                              : null,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              style['icon'],
                              color: isSelected
                                  ? style['color']
                                  : scheme.onSurfaceVariant,
                              size: 24,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              itemName,
                              style: TextStyle(
                                color: isSelected
                                    ? style['color']
                                    : scheme.onSurfaceVariant,
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.w500,
                                fontSize: 11,
                              ),
                            ),
                            const SizedBox(height: 4),
                            // La rayita de abajo
                            Container(
                              height: 3,
                              width: 16,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? style['color']
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(2),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Icon(Icons.keyboard_arrow_right,
                color: scheme.onSurfaceVariant.withValues(alpha: .72)),
            const SizedBox(width: 8),
          ],
        ),
      ),
    );
  }
}
