import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RowSeeMoreWidget extends StatelessWidget {
  const RowSeeMoreWidget({super.key, required this.title, required this.onPressed});
  final String title;
  // callback on press
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      // mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: Get.height < 750 ? 14 : 16,
            fontWeight: FontWeight.w600,
            color: Get.theme.colorScheme.onPrimary,
          ),
        ),
        // InkWell(
        //   onTap: onPressed,
        //   child: Padding(
        //     padding: const EdgeInsets.only(left: 10, bottom: 5, top: 5),
        //     child: Text(
        //       "Ver más",
        //       style: TextStyle(
        //         color: Get.theme.colorScheme.onSecondary,
        //         fontSize: Get.height < 750 ? 12 : 14,
        //         fontWeight: FontWeight.w400,
        //       ),
        //     ),
        //   ),
        // ),
      ],
    );
  }
}
