import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// ignore: depend_on_referenced_packages
import 'package:flutter_svg/flutter_svg.dart';
class DontDataWidget extends StatelessWidget {
  const DontDataWidget({
    super.key,
    required this.svgDir,
    this.textTitle = "No hay datos",
    this.textSubtitle,
    this.height,
    this.width,
    // this.padding,
  });

  final String svgDir;
  final String textTitle;
  final String? textSubtitle;
  final double? height;
  final double? width;
  // final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: GlobalMemory.to.height < 750 ? 140 : 155,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        color: Get.theme.colorScheme.surface,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // pint svg asset
          Expanded(
            child: Center(
              child: SvgPicture.asset(
                svgDir,
                fit: BoxFit.contain,
                // color: Get.theme.colorScheme.primary,
                // color: ColorsApp.red,
              ),
            ),
          ),
          SizedBox(
            height: GlobalMemory.to.height < 750 ? 5: 7,
          ),
          Text(
            textTitle,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: GlobalMemory.to.height < 770 ? 12 : 14,
              color: Get.theme.colorScheme.onPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(
            height: GlobalMemory.to.height < 750 ? 5: 7,
          ),
          if (textSubtitle != null)
            Text(
              textSubtitle!,
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
                color: Get.theme.colorScheme.primaryContainer,
              ),
              textAlign: TextAlign.center,
            ),
        ],
      ),
    );
  }
}