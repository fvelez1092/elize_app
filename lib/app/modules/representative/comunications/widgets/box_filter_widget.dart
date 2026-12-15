import 'package:elize/app/modules/widgets/item_splash_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BoxFilterWidget extends StatelessWidget {
  const BoxFilterWidget({super.key, required this.text, this.onTap, required this.isSelect});
  final String text;
  final VoidCallback? onTap;
  final bool isSelect;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return ItemSplashWidget(
      onTap: () => onTap?.call(),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: !isSelect ? Get.theme.colorScheme.surface : Get.theme.colorScheme.primary. withValues(alpha: 0.4),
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
                fontWeight: isSelect ? FontWeight.w700 : FontWeight.w500,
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
