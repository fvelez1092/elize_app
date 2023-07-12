import 'package:elize/app/data/global_memory.dart';
import 'package:flutter/material.dart';

class BodyWidget extends StatelessWidget {
  const BodyWidget(
      {super.key, required this.children, this.crossAxisAlignment});
  final List<Widget> children;
  final CrossAxisAlignment? crossAxisAlignment;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // color: Colors.red,
      height: double.infinity,
      width: double.infinity,
      child: Padding(
        padding: GlobalMemory.to.padding,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.center,
            children: children,
          ),
        ),
      ),
    );
  }
}
