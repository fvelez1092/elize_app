import 'package:elize/app/modules/widgets/item_splash_widget.dart';
import 'package:elize/app/modules/widgets/elize_surface.dart';
import 'package:elize/app/themes/elize_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SelectTabWidget extends StatelessWidget {
  const SelectTabWidget({
    super.key,
    required this.isFirstActivate,
    this.isExpand = true,
    this.width,
    required this.items,
    this.icons,
    this.glassStyle = false,
    // this.onTap,
  });
  final RxInt isFirstActivate;
  final bool isExpand;
  final double? width;
  final List<String> items;
  final List<IconData>? icons;
  final bool glassStyle;
  // final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    if (glassStyle) return _buildGlassStyle(context);
    final trackColor = Theme.of(context).brightness == Brightness.dark
        ? Theme.of(context).colorScheme.surfaceContainerHigh
        : const Color(0xFFEBECF0);
    return Container(
      decoration: BoxDecoration(
        color: trackColor,
        // color: Colors.red,
        borderRadius: BorderRadius.circular(10),
      ),
      padding: EdgeInsets.all(
        Get.height < 700
            ? 6
            : Get.height < 750
                ? 7
                : 8,
      ),
      child: Row(
          // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ...items.map((e) {
              final index = items.indexOf(e);
              return wrapExpanded(
                child: Obx(
                  () => ItemSplashWidget(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: isFirstActivate.value == index
                          ? Get.theme.colorScheme.surface
                          : Colors.transparent,
                    ),
                    onTap: () {
                      // if (isLoading2 != null && isLoading2!.value) return;
                      // if (onTap != null) onTap!();
                      isFirstActivate.value = index;
                      // clear focus and close keyboard
                      Get.focusScope!.unfocus();
                    },
                    child: Padding(
                      padding: EdgeInsets.all(
                        Get.height < 700
                            ? 6
                            : Get.height < 750
                                ? 7
                                : 8,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (icons != null)
                            Icon(
                              icons![index],
                              // color: isFirstActivate.value == index
                              //     ? Get.theme.colorScheme.primary
                              //     : Get.theme.colorScheme.primaryContainer,
                              size: Get.height < 750 ? 17 : 19,
                            ),
                          if (icons != null) const SizedBox(width: 5),
                          Text(
                            e,
                            style: TextStyle(
                              color: Get.theme.colorScheme.primaryContainer,
                              fontSize: Get.height < 700
                                  ? 11
                                  : Get.height < 750
                                      ? 12
                                      : 14,
                              fontWeight: FontWeight.w700,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ]),
    );
  }

  Widget _buildGlassStyle(BuildContext context) {
    final surfaces = context.elize;
    final active = surfaces.isDark
        ? const Color(0xFFFFA54D)
        : Theme.of(context).colorScheme.primary;
    final inactive = Theme.of(context).colorScheme.onSurface.withValues(
          alpha: surfaces.isDark ? .72 : .68,
        );
    return ElizeGlass(
      blur: true,
      highContrast: true,
      radius: 16,
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          for (var index = 0; index < items.length; index++)
            Expanded(
              child: Obx(() {
                final selected = isFirstActivate.value == index;
                return Padding(
                  padding: const EdgeInsets.all(2),
                  child: Material(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        isFirstActivate.value = index;
                        Get.focusScope?.unfocus();
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: EdgeInsets.symmetric(
                          vertical: Get.height < 700 ? 9 : 11,
                          horizontal: 8,
                        ),
                        decoration: BoxDecoration(
                          color: selected
                              ? active.withValues(
                                  alpha: surfaces.isDark ? .24 : .12,
                                )
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: selected
                                ? active.withValues(alpha: .48)
                                : Colors.transparent,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (icons != null) ...[
                              Icon(
                                icons![index],
                                size: Get.height < 750 ? 17 : 19,
                                color: selected ? active : inactive,
                              ),
                              const SizedBox(width: 5),
                            ],
                            Flexible(
                              child: Text(
                                items[index],
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: selected ? active : inactive,
                                  fontSize: Get.height < 700 ? 12 : 14,
                                  fontWeight: selected
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
        ],
      ),
    );
  }

  Widget wrapExpanded({required Widget child}) {
    if (isExpand) {
      return Expanded(child: child);
    }
    return SizedBox(
      width: width,
      child: child,
    );
  }
}
