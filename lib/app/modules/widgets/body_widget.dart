import 'package:flutter/material.dart';

class BodyWidget extends StatelessWidget {
  const BodyWidget(
      {super.key, required this.children, this.crossAxisAlignment});
  final List<Widget> children;
  final CrossAxisAlignment? crossAxisAlignment;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.center,
          children: children,
        ),
      ),
    );
  }
}
