import 'package:flutter/material.dart';

class ItemSplashWidget extends StatelessWidget {
  const ItemSplashWidget({super.key, required this.onTap, required this.child, required this.decoration});
  final VoidCallback onTap;
  final Widget child;
  final BoxDecoration decoration;
  // final double borderRadius;
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: decoration.borderRadius ?? BorderRadius.circular(0),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          splashColor: Colors.transparent,
          onTap: onTap,
          child: Ink(
            decoration: decoration,
            child: child,
          ),
        ),
      ),
    );
  }
}
