import 'package:elize/app/data/global_memory.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BodyWidget extends StatelessWidget {
  const BodyWidget(
      {super.key,
      required this.children,
      this.crossAxisAlignment,
      this.isContainer = false,
      this.margin,
      this.padding,
      this.sc,
      this.reverse = false});
  final List<Widget> children;
  final CrossAxisAlignment? crossAxisAlignment;
  final bool isContainer;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final ScrollController? sc;
  final bool reverse;

  @override
  Widget build(BuildContext context) {
    return Container(
      // color: Colors.red,
      decoration: isContainer
          ? BoxDecoration(
              color: Get.theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(15),
            )
          : null,
      margin: margin,
      // padding: isContainer
      //     ? EdgeInsets.symmetric(horizontal: GlobalMemory.to.padding.left, vertical: GlobalMemory.to.padding.left)
      //     : null,
      padding: padding,
      height: double.infinity,
      width: double.infinity,
      child: Container(
        padding:
            // isContainer
            //     ? EdgeInsets.symmetric(
            //         horizontal: GlobalMemory.to.padding.left + GlobalMemory.to.padding.left / 3,
            //         vertical: GlobalMemory.to.padding.left)
            // :
            isContainer ? null : GlobalMemory.to.padding,
        child: SingleChildScrollView(
          controller: sc,
          reverse: reverse,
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
