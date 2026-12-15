import 'package:elize/app/themes/elize_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyButtonWidget extends StatelessWidget {
  const MyButtonWidget(
      {super.key,
      required this.onPressed,
      required this.text,
      this.isLoading,
      this.icon,
      this.height,
      this.fontSize = 16,
      this.backgroundColor,
      this.width});

  final Function? onPressed;
  final String text;
  final RxBool? isLoading;
  final Icon? icon;
  final double? height;
  final double fontSize;
  final Color? backgroundColor;
  final double? width;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    // final width = MediaQuery.of(context).size.width;
    final heightS = MediaQuery.of(context).size.height;
    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? heightS * 0.06,
      child: ElevatedButton(
        // style: ElevatedButton.styleFrom(
        //   primary: Get.theme.colorScheme.primary,
        //   shape: RoundedRectangleBorder(
        //     borderRadius: BorderRadius.circular(14),
        //   ),
        // ),
        onPressed: onPressed as void Function()?,

        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(
            backgroundColor ?? Get.theme.colorScheme.primary,
          ),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
        child: isLoading != null
            ? Obx(
                () => isLoading!.value
                    ? const CircularProgressIndicator(
                        color: ElizePalette.onOrange,
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (icon != null) icon!,
                          if (icon != null)
                            const SizedBox(
                              width: 10,
                            ),
                          Text(
                            text,
                            style: TextStyle(
                                color: ElizePalette.onOrange,
                                fontSize: 16,
                                fontFamily: Get.theme.textTheme.bodyLarge!.fontFamily,
                                fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) icon!,
                  if (icon != null)
                    const SizedBox(
                      width: 10,
                    ),
                  Text(
                    text,
                    style: TextStyle(
                        color: ElizePalette.onOrange,
                        fontSize: fontSize,
                        fontFamily: Get.theme.textTheme.bodyLarge!.fontFamily,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
      ),
    );
  }
}
