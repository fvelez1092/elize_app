import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BoxFilterWidget extends StatelessWidget {
  const BoxFilterWidget({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height < 750 ? 30 : 35,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        color: Get.theme.colorScheme.surface,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Row(
        children: [
          Text(
            text,
            style: Get.textTheme.bodySmall!.copyWith(
              color: Get.theme.colorScheme.onSurface,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Spacer(),
          const Icon(Icons.arrow_drop_down, size: 22),
        ],
      ),
    );
  }
}
