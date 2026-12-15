import 'package:flutter/material.dart';

/// Original transparent wordmark; crop only the empty margins at layout time.
class LogoWidget extends StatelessWidget {
  const LogoWidget({super.key, this.height, this.width, this.light});
  final double? height;
  final double? width;
  final bool? light;

  @override
  Widget build(BuildContext context) {
    final white = light ?? Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      height: height ?? 48,
      width: width ?? double.infinity,
      child: FittedBox(
        fit: BoxFit.contain,
        child: ClipRect(
          child: SizedBox(
            width: white ? 624 : 5188,
            height: white ? 124 : 1022,
            child: OverflowBox(
              maxWidth: white ? 768 : 5692,
              maxHeight: white ? 384 : 1780,
              child: Transform.translate(
                offset: Offset(white ? -14 : 0, 0),
                child: Image.asset(
                  white
                      ? 'assets/branding/elize-logo-white.png'
                      : 'assets/branding/elize-logo-black.png',
                  width: white ? 768 : 5692,
                  height: white ? 384 : 1780,
                  fit: BoxFit.contain,
                  cacheWidth: white ? 768 : 1536,
                  semanticLabel: 'Elize',
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
