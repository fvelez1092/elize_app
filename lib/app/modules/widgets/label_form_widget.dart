import 'package:elize/app/themes/dark_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LabelFormWidget extends StatelessWidget {
  const LabelFormWidget(
      {super.key,
      required this.labelText,
      this.color,
      this.fontWeight,
      this.isRequired = false});
  final String labelText;
  final Color? color;
  final FontWeight? fontWeight;
  final bool isRequired;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Row(
      children: [
        Text(
          labelText,
          style: TextStyle(
              fontSize: height < 700
                  ? 10
                  : height < 800
                      ? 12
                      : 14,
              // height: 1.5,
              fontWeight: fontWeight ?? FontWeight.w700,
              color: color ?? Get.theme.colorScheme.onPrimary),
          textAlign: TextAlign.start,
        ),
        if (isRequired) ...[
          const SizedBox(
            width: 5,
          ),
          Text(
            "*",
            style: TextStyle(
                fontSize: height < 800 ? 12 : 14,
                // height: 1.5,

                fontWeight: FontWeight.w700,
                color: ColorsApp.success),
            textAlign: TextAlign.start,
          ),
        ]
      ],
    );
  }
}
