import 'package:elize/app/themes/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    return IconButton(
      tooltip: dark ? 'Cambiar a tema claro' : 'Cambiar a tema oscuro',
      onPressed: () => Get.find<ThemeController>().toggle(),
      visualDensity: VisualDensity.compact,
      constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
      iconSize: 21,
      color: theme.colorScheme.onSurface,
      icon: AnimatedSwitcher(
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 160),
        child: Icon(dark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
            key: ValueKey(dark)),
      ),
    );
  }
}
