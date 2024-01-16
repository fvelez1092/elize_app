import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletons/skeletons.dart';

class TextSkeletonAnimatedWidet extends StatelessWidget {
  const TextSkeletonAnimatedWidet({
    super.key,
    required this.isLoading,
    required this.value,
    this.style,
    this.width,
    this.height,
  });
  final RxBool isLoading;
  final String? value;
  final TextStyle? style;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => SizedBox(
        height: height ?? (Get.height < 750 ? 17 : 19),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: isLoading.value
              ?
              // skeleton linea
              SkeletonLine(
                  style: SkeletonLineStyle(
                    width: width ?? (Get.width < 350 ? 100 : 150),
                    height: height ?? (Get.height < 750 ? 20 : 25),
                    borderRadius: BorderRadius.circular(5),
                  ),
                )
              : Text(
                  value ?? "",
                  style: style ?? TextStyle(fontSize: Get.height < 750 ? 12 : 14, fontWeight: FontWeight.normal),
                ),
        ),
      ),
    );
  }
}
