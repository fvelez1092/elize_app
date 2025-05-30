import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
// import 'package:skeletons/skeletons.dart';

class TextSkeletonAnimatedWidet extends StatelessWidget {
  const TextSkeletonAnimatedWidet({
    super.key,
    required this.isLoading,
    required this.value,
    this.style,
    this.width,
    this.height,
  });
  final bool isLoading;
  final String? value;
  final TextStyle? style;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? (Get.height < 750 ? 17 : 19),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        switchInCurve: Curves.easeIn,
        child:
            // isLoading
            //     ?
            //     // skeleton linea
            //     SkeletonLine(
            //         style: SkeletonLineStyle(
            //           width: width ?? (Get.width * 0.50),
            //           height: height ?? (Get.height < 750 ? 20 : 25),
            //           borderRadius: BorderRadius.circular(5),
            //         ),
            //       )
            //     :
            Skeletonizer(
          enabled: isLoading,
          child: Text(
            value ?? "texto de prueba",
            style: style ?? TextStyle(fontSize: Get.height < 750 ? 12 : 14, fontWeight: FontWeight.normal),
          ),
        ),
      ),
    );
  }
}
