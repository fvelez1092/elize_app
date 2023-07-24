import 'package:elize/app/data/global_memory.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RowSeeMoreWidget extends StatelessWidget {
  const RowSeeMoreWidget(
      {super.key, required this.title, required this.onPressed});
  final String title;
  // callback on press
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: GlobalMemory.to.height < 750 ? 13 : 15,
            fontWeight: FontWeight.w600,
            color: Get.theme.colorScheme.onPrimary,
          ),
        ),
        InkWell(
          onTap: onPressed,
          child: Padding(
            padding: const EdgeInsets.only(left: 10, bottom: 10, top: 10),
            child: Text(
              "Ver más",
              style: TextStyle(
                color: Get.theme.colorScheme.onSecondary,
                fontSize: GlobalMemory.to.height < 750 ? 13 : 15,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
