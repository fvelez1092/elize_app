import 'package:elize/app/modules/utils/my_const.dart';
import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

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
    final svgSize = width ?? (Get.height < 750 ? 70 : 80);

    return Container(
      width: double.infinity,
      constraints: BoxConstraints(
        minHeight: height ?? (Get.height < 750 ? 140 : 155),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        color: Get.theme.colorScheme.surface,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          // SVG con tamaño fijo para evitar overflow
          SizedBox(
            height: svgSize,
            width: svgSize,
            child: SvgPicture.asset(
              svgDir,
              fit: BoxFit.contain,
              // color: Get.theme.colorScheme.primary,
              // color: ColorsApp.red,
            ),
          ),
          SizedBox(
            height: Get.height < 750 ? 5 : 7,
          ),
          Text(
            textTitle,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: Get.height < 770 ? 14 : 16,
              color: Get.theme.colorScheme.onPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          if (textSubtitle != null) ...[
            SizedBox(
              height: Get.height < 750 ? 5 : 7,
            ),
            Text(
              textSubtitle!,
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: Get.height < 750 ? 12 : 14,
                color: Get.theme.colorScheme.primaryContainer,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ],
      ),
    );
  }
}
