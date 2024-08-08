import 'package:elize/app/modules/widgets/item_splash_widget.dart';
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
    // this.onTap,
  });
  final RxInt isFirstActivate;
  final bool isExpand;
  final double? width;
  final List<String> items;
  final List<IconData>? icons;
  // final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFEBECF0),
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
                      color: isFirstActivate.value == index ? Get.theme.colorScheme.surface : Colors.transparent,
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
            }).toList(),
          ]),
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
