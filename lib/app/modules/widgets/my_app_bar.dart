import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final List<Widget>? actions;
  final double? height;
  final Color? backgroundColor;
  final bool canBack;

  final double? width;

  const MyAppBar(
      {Key? key,
      this.title,
      this.actions,
      this.height = 50,
      this.width,
      this.backgroundColor,
      this.canBack = true})
      : super(key: key);

  @override
  Size get preferredSize => Size.fromHeight(height!);
  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width ?? MediaQuery.of(context).size.width,
      // color: backgroundColor,
      decoration: BoxDecoration(
        // color: backgroundColor ?? Get.theme.colorScheme.primary,
       border: Border(
         bottom: BorderSide(
           color: Get.theme.colorScheme.onPrimary,
           width: 1
         )
       )
      ),
      // color: Colors.red,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          canBack? IconButton(
            onPressed: () {
              //close keyboard if open
              // FocusScope.of(context).unfocus();
              Get.back();

              //open drawer
            },
            icon: Icon(
             Icons.arrow_back,
              size: Get.width < 370 ? 24 : 27,
              color: Get.theme.colorScheme.onPrimary,
            ),
          ): SizedBox(),
          canBack? SizedBox(
            width: Get.width < 370 ? 12 : 16,
          ): SizedBox(),
          Expanded(
            child: Text(
              title ?? "",
              style: TextStyle(
                  letterSpacing: 1.5,
                  color: Get.theme.colorScheme.onPrimary,
                  fontSize: Get.width < 370 ? 16 : 20,
                  fontWeight: FontWeight.bold),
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
