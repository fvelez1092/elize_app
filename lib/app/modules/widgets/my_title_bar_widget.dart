import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyTitleBarWidget extends StatelessWidget {
  final String? title;
  final double? sizeTitle;
  final List<Widget>? actions;
  // final double? height;

  final double? width;
  final Color? textColor;
  final double? paddingbottom;

  final Color? lineColor;
  final Widget? iconTitle;

  const MyTitleBarWidget({
    super.key,
    this.title,
    this.sizeTitle,
    this.actions,
    // this.height = 50,
    this.textColor,
    this.lineColor,
    this.paddingbottom,
    this.width,
    this.iconTitle,
  });

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Container(
      height: 25 + (paddingbottom ?? 0),
      width: width ?? MediaQuery.of(context).size.width,

      padding: EdgeInsets.only(bottom: paddingbottom ?? 0),
      decoration: BoxDecoration(
        // color: Colors.red,
        // color: backgroundColor ?? Get.theme.colorScheme.primary,
        border: Border(
          bottom: BorderSide(color: lineColor ?? ColorsApp.lineDrawer, width: 1),
        ),
      ),
      // color: Colors.red,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (iconTitle != null) iconTitle!,
          if (iconTitle != null) const SizedBox(width: 5),
          Expanded(
            child: Text(
              title ?? "",
              style: TextStyle(
                // letterSpacing: 1.5,
                color: textColor ?? Get.theme.colorScheme.onPrimary,
                fontSize: sizeTitle ?? 16,
                fontWeight: FontWeight.bold,
              ),
              maxLines: 1,
              overflow: TextOverflow.visible,
              softWrap: false,
            ),
          ),
          Row(
            children: actions ?? [],
          ),
        ],
      ),
    );
  }
}
