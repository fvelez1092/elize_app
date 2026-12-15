import 'package:elize/app/themes/elize_theme.dart';
import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/global/my_files.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ContainerSectionWidget extends StatelessWidget {
  const ContainerSectionWidget({
    super.key,
    required this.children,
    this.padding,
    this.margin,
    this.crossAxisAlignment,
    this.mainAxisAlignment,
    this.file,
  });
  final List<Widget> children;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final CrossAxisAlignment? crossAxisAlignment;
  final MainAxisAlignment? mainAxisAlignment;
  final MyFiles? file;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Container(
      width: double.infinity,
      margin: margin,
      padding: padding ??
          EdgeInsets.symmetric(
              horizontal: GlobalMemory.to.padding.left,
              vertical: GlobalMemory.to.padding.left),
      decoration: BoxDecoration(
        color: context.elize.glass,
        border: Border.all(color: context.elize.edge),
        boxShadow: context.elize.decoration().boxShadow,
        borderRadius: BorderRadius.circular(15),
        gradient: file != null
            ? LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.center,
                colors: [
                  Get.theme.colorScheme.onPrimary,
                  Get.theme.colorScheme.surface. withValues(alpha: 0.4),
                ],
              )
            : null,
        image: file != null
            ? DecorationImage(
                colorFilter: ColorFilter.mode(
                    Colors.black. withValues(alpha: 0.9), BlendMode.dstATop),
                image: NetworkImage("${ApiConfig.filesUrl}/${file?.path}"),
                fit: BoxFit.cover,
              )
            : null,
      ),
      child: Column(
        mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.start,
        crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.start,
        children: children,
      ),
    );
  }
}
