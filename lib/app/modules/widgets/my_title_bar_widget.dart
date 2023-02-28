import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyTitleBarWidget extends StatelessWidget {
  final String? title;
  final List<Widget>? actions;
  // final double? height;
  final Color? backgroundColor;

  final double? width;

  const MyTitleBarWidget({
    Key? key,
    this.title,
    this.actions,
    // this.height = 50,
    this.width,
    this.backgroundColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 25,
      width: width ?? MediaQuery.of(context).size.width,
      // color: backgroundColor,
      decoration: BoxDecoration(
        // color: backgroundColor ?? Get.theme.colorScheme.primary,
        border: Border(
          bottom: BorderSide(color: Get.theme.colorScheme.onSurface, width: 1),
        ),
      ),
      // color: Colors.red,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Text(
              title ?? "",
              style: TextStyle(
                // letterSpacing: 1.5,
                color: Get.theme.colorScheme.onPrimary,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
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
