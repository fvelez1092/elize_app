import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/// Shared top banner used across profile selection and app pages.
class ElizeBrandBanner extends StatelessWidget {
  const ElizeBrandBanner({
    super.key,
    required this.child,
    this.darkOverride,
  });

  final Widget child;
  final bool? darkOverride;

  static const radius = 28.0;

  @override
  Widget build(BuildContext context) {
    final dark = darkOverride ??
        Theme.of(context).brightness == Brightness.dark;
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(
        bottom: Radius.circular(radius),
      ),
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: dark
                  ? const [Color(0xE07B471C), Color(0xE048301C)]
                  : const [Color(0xFFD6C071), Color(0xFFF07808)],
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}

