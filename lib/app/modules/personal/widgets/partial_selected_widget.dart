import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PartialSelectedWidget extends StatelessWidget {
  const PartialSelectedWidget({super.key, required this.selectedPartial, this.text, this.alignment});
  final RxString selectedPartial;
  final String? text;
  final AlignmentGeometry? alignment;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Align(
      alignment: alignment ?? Alignment.centerLeft,
      child: Container(
        // color: Colors.red.shade100,
        decoration: BoxDecoration(
          color: Get.theme.colorScheme.onPrimaryContainer,
          borderRadius: BorderRadius.circular(5),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        // width: double.infinity,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (text != null)
              Text(text!,
                  style: TextStyle(
                      fontSize: Get.height < 750 ? 12 : 15,
                      color: Get.theme.colorScheme.surface,
                      fontWeight: FontWeight.w900)),
            Obx(
              () => Text(
                selectedPartial.value,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: Get.height < 750 ? 13 : 16,
                  color: Get.theme.colorScheme.surface,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
