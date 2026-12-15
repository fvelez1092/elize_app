import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Official brand colors; status colors remain independent of the brand.
abstract final class ElizePalette {
  static const orange = Color(0xFFE97006);
  static const olive = Color(0xFFC8BF83);
  static const graphite = Color(0xFF16150F);
  static const cream = Color(0xFFF7F7ED);
  static const ink = Color(0xFF23201A);
  static const onOrange = Color(0xFF1C1407);
}

@immutable
class ElizeSurfaces extends ThemeExtension<ElizeSurfaces> {
  const ElizeSurfaces({
    required this.glass,
    required this.edge,
    required this.shadow,
    required this.smoked,
    required this.top,
    required this.middle,
    required this.bottom,
    required this.isDark,
  });

  final Color glass;
  final Color edge;
  final Color shadow;
  final Color smoked;
  final Color top;
  final Color middle;
  final Color bottom;
  final bool isDark;

  static const light = ElizeSurfaces(
    glass: Color(0x8CFFFFFF),
    edge: Color(0xD9FFFFFF),
    shadow: Color(0x1C321A09),
    smoked: Color(0xF2FFF9F2),
    top: Color(0xFFFFFEFC),
    middle: Color(0xFFFFF1E2),
    bottom: Color(0xFFFFC184),
    isDark: false,
  );
  static const dark = ElizeSurfaces(
    glass: Color(0xCC2D2C2A),
    edge: Color(0x66FFD0AA),
    shadow: Color(0x52000000),
    smoked: Color(0xF22B2927),
    top: Color(0xFF100B08),
    middle: Color(0xFF2A170D),
    bottom: Color(0xFF743509),
    isDark: true,
  );

  RadialGradient get lowerCornerGlow => RadialGradient(
        center: Alignment.bottomLeft,
        radius: 1.65,
        stops: const [0, .43, 1],
        colors: isDark
            ? const [
                Color(0xFFFF8B24),
                Color(0xB85C2B10),
                Color(0x00100B08),
              ]
            : const [
                Color(0xFFFFA747),
                Color(0xBFFFC98F),
                Color(0x00FFF9F3),
              ],
      );

  RadialGradient get upperCornerGlow => RadialGradient(
        center: Alignment.topRight,
        radius: 1.65,
        stops: const [0, .43, 1],
        colors: isDark
            ? const [
                Color(0xFFE87B1C),
                Color(0xA64C230D),
                Color(0x00100B08),
              ]
            : const [
                Color(0xFFFFC98D),
                Color(0xA6FFE0BD),
                Color(0x00FFF9F3),
              ],
      );

  BoxDecoration decoration({
    double radius = 20,
    bool smoke = false,
    bool highContrast = false,
  }) =>
      BoxDecoration(
        color: smoke ? smoked : null,
        gradient: smoke
            ? null
            : LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? highContrast
                        ? const [Color(0xE62F2D2A), Color(0xD92A2928)]
                        : const [Color(0xCC2F2D2A), Color(0xB32A2928)]
                    : highContrast
                        ? const [Color(0xE8FFFFFF), Color(0xB3FFFFFF)]
                        : const [Color(0xBFFFFFFF), Color(0x55FFFFFF)],
              ),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: edge, width: isDark ? 1 : 1.1),
        boxShadow: [
          BoxShadow(color: shadow, blurRadius: 24, offset: const Offset(0, 8))
        ],
      );

  @override
  ElizeSurfaces copyWith(
          {Color? glass,
          Color? edge,
          Color? shadow,
          Color? smoked,
          Color? top,
          Color? middle,
          Color? bottom,
          bool? isDark}) =>
      ElizeSurfaces(
          glass: glass ?? this.glass,
          edge: edge ?? this.edge,
          shadow: shadow ?? this.shadow,
          smoked: smoked ?? this.smoked,
          top: top ?? this.top,
          middle: middle ?? this.middle,
          bottom: bottom ?? this.bottom,
          isDark: isDark ?? this.isDark);

  @override
  ElizeSurfaces lerp(covariant ElizeSurfaces? other, double t) {
    if (other == null) return this;
    return ElizeSurfaces(
      glass: Color.lerp(glass, other.glass, t)!,
      edge: Color.lerp(edge, other.edge, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
      smoked: Color.lerp(smoked, other.smoked, t)!,
      top: Color.lerp(top, other.top, t)!,
      middle: Color.lerp(middle, other.middle, t)!,
      bottom: Color.lerp(bottom, other.bottom, t)!,
      isDark: t < .5 ? isDark : other.isDark,
    );
  }
}

extension ElizeThemeContext on BuildContext {
  ElizeSurfaces get elize => Theme.of(this).extension<ElizeSurfaces>()!;
}

ThemeData buildElizeTheme(Brightness brightness) {
  final dark = brightness == Brightness.dark;
  final ink = dark ? const Color(0xFFF7F7ED) : ElizePalette.ink;
  final muted = dark ? const Color(0xFFB9B3A1) : const Color(0xFF5A5443);
  final surface = dark ? const Color(0xFF2B2A28) : ElizePalette.cream;
  final tokens = dark ? ElizeSurfaces.dark : ElizeSurfaces.light;
  final generatedScheme =
      ColorScheme.fromSeed(seedColor: ElizePalette.orange, brightness: brightness);
  final scheme = generatedScheme.copyWith(
    primary: ElizePalette.orange,
    secondary: ElizePalette.olive,
    surface: surface,
    surfaceDim: dark ? const Color(0xFF171614) : generatedScheme.surfaceDim,
    surfaceBright: dark ? const Color(0xFF474644) : generatedScheme.surfaceBright,
    surfaceContainerLowest:
        dark ? const Color(0xFF1C1B19) : generatedScheme.surfaceContainerLowest,
    surfaceContainerLow:
        dark ? const Color(0xFF242321) : generatedScheme.surfaceContainerLow,
    surfaceContainer:
        dark ? const Color(0xFF2B2A28) : generatedScheme.surfaceContainer,
    surfaceContainerHigh:
        dark ? const Color(0xFF32312F) : generatedScheme.surfaceContainerHigh,
    surfaceContainerHighest:
        dark ? const Color(0xFF393836) : generatedScheme.surfaceContainerHighest,
    onSurface: ink,
    // Existing screens use onPrimary/primaryContainer as body text and
    // onInverseSurface as a field fill. Retain those roles during this sprint.
    onPrimary: ink,
    primaryContainer: ink,
    onPrimaryContainer:
        dark ? const Color(0xFFFFBE82) : const Color(0xFF8B3C00),
    onSecondary: muted,
    secondaryContainer:
        dark ? const Color(0xFF302C1E) : const Color(0xFFEFECD9),
    onSecondaryContainer: ink,
    inverseSurface: dark ? ElizePalette.graphite : ElizePalette.cream,
    onInverseSurface: dark ? const Color(0xFF22211F) : const Color(0xFFFDFCF4),
    outline: tokens.edge,
    error: dark ? const Color(0xFFFFB4AB) : const Color(0xFFB3261E),
    onError: dark ? ElizePalette.graphite : Colors.white,
  );
  final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: 'ElizeRoboto',
      colorScheme: scheme);
  final text = base.textTheme.apply(bodyColor: ink, displayColor: ink).copyWith(
        headlineLarge: TextStyle(
            fontFamily: 'ElizeRoboto',
            fontWeight: FontWeight.w700,
            fontSize: 30,
            color: ink),
        headlineSmall: TextStyle(
            fontFamily: 'ElizeRoboto',
            fontWeight: FontWeight.w700,
            fontSize: 26,
            color: ink),
        titleLarge: TextStyle(
            fontFamily: 'ElizeRoboto',
            fontWeight: FontWeight.w700,
            fontSize: 20,
            color: ink),
        titleMedium: TextStyle(
            fontFamily: 'ElizeRoboto',
            fontWeight: FontWeight.w700,
            fontSize: 16,
            color: ink),
        bodyLarge: TextStyle(
            fontFamily: 'ElizeRoboto',
            fontWeight: FontWeight.w300,
            fontSize: 16,
            height: 1.45,
            color: ink),
        bodyMedium: TextStyle(
            fontFamily: 'ElizeRoboto',
            fontWeight: FontWeight.w300,
            fontSize: 14,
            height: 1.4,
            color: ink),
        labelLarge: TextStyle(
            fontFamily: 'ElizeRoboto',
            fontWeight: FontWeight.w700,
            fontSize: 14,
            color: ink),
      );
  final outline = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: tokens.edge));
  return base.copyWith(
    extensions: [tokens],
    textTheme: text,
    scaffoldBackgroundColor: Colors.transparent,
    canvasColor: surface,
    dividerColor: tokens.edge,
    iconTheme: IconThemeData(color: ink, size: 22),
    appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        systemOverlayStyle:
            dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark),
    cardTheme: CardThemeData(
        color: tokens.glass,
        elevation: 0,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: tokens.edge))),
    dialogTheme: DialogThemeData(
        backgroundColor: tokens.glass,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24))),
    bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: tokens.glass,
        modalBackgroundColor: tokens.glass,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(26)))),
    drawerTheme: const DrawerThemeData(
        backgroundColor: Colors.transparent, scrimColor: Colors.black54),
    inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: tokens.glass,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: outline,
        enabledBorder: outline,
        focusedBorder: outline.copyWith(
            borderSide:
                const BorderSide(color: ElizePalette.orange, width: 1.5)),
        hintStyle: TextStyle(color: muted, fontWeight: FontWeight.w300),
        labelStyle: TextStyle(color: muted)),
    elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
            backgroundColor: ElizePalette.orange,
            foregroundColor: ElizePalette.onOrange,
            minimumSize: const Size(48, 48),
            elevation: 0,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            textStyle: text.labelLarge)),
    textButtonTheme: TextButtonThemeData(
        style:
            TextButton.styleFrom(foregroundColor: scheme.onPrimaryContainer)),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: ElizePalette.orange,
        foregroundColor: ElizePalette.onOrange),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: Colors.transparent,
        selectedItemColor: ElizePalette.orange,
        unselectedItemColor: muted,
        selectedLabelStyle: text.labelSmall,
        unselectedLabelStyle: text.labelSmall,
        elevation: 0,
        type: BottomNavigationBarType.fixed),
    progressIndicatorTheme:
        const ProgressIndicatorThemeData(color: ElizePalette.orange),
    textSelectionTheme: TextSelectionThemeData(
        cursorColor: ElizePalette.orange,
        selectionColor: ElizePalette.orange.withValues(alpha: .25),
        selectionHandleColor: ElizePalette.orange),
  );
}
