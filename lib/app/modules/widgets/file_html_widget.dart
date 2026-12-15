// import 'package:elize/app/themes/light_theme.dart';
import 'package:elize/app/modules/utils/utils.dart';
import 'package:elize/app/modules/widgets/item_splash_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FileHtmlWidget extends StatelessWidget {
  const FileHtmlWidget(
      {super.key,
      required this.urlFile,
      required this.name,
      this.margin = const EdgeInsets.all(0),
      this.isDark = true});
  final String urlFile;
  final String name;
  final bool isDark;
  final EdgeInsetsGeometry margin;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return ItemSplashWidget(
      onTap: () => launchUrlU(urlFile),
      decoration: BoxDecoration(
          color: isDark ? Get.theme.colorScheme.onInverseSurface : Get.theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(100)),
      child: Container(
          // alignment: Alignment.center,
          // width: double.infinity,
          // height: 400,
          margin: margin,
          padding: EdgeInsets.symmetric(horizontal: Get.height < 750 ? 12 : 15, vertical: Get.height < 750 ? 4 : 5),
          child: Text(
            name,
            style: TextStyle(
                fontSize: Get.height < 750 ? 12 : 14,
                color: Get.theme.colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.w600),
          )),
    );
  }
}
