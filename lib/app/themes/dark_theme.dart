import 'package:flutter/material.dart';
import 'elize_theme.dart';

// Keep imports in existing screens compatible with the shared legacy palette.
export 'light_theme.dart' show ColorsApp;

final darkTheme = buildElizeTheme(Brightness.dark);
