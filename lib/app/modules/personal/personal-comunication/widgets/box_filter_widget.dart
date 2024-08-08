import 'package:elize/app/modules/widgets/item_splash_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BoxFilterWidget extends StatelessWidget {
  const BoxFilterWidget({super.key, required this.text, this.onTap});
  final String text;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ItemSplashWidget(
      onTap: () => onTap?.call(),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Get.theme.colorScheme.surface,
      ),
      child: Container(
        // width: double.infinity,
        height: Get.height < 750 ? 30 : 35,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Row(
          children: [
            Text(
              text,
              style: Get.textTheme.bodySmall!.copyWith(
                color: Get.theme.colorScheme.onSurface,
                fontSize: Get.height < 700
                    ? 11
                    : Get.height < 750
                        ? 12
                        : 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            // const Spacer(),
            const Icon(Icons.arrow_drop_down, size: 22),
          ],
        ),
      ),
    );
  }
}
