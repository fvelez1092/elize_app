import 'package:flutter/material.dart';

class EnableWidget extends StatelessWidget {
  const EnableWidget({super.key, required this.child, this.absorber = false});
  final Widget child;
  final bool absorber;

  @override
  Widget build(BuildContext context) {
    return AbsorbPointer(
      absorbing: absorber,
      child: Opacity(opacity: absorber ? 0.4 : 1, child: child),
    );
  }
}
