import 'package:elize/app/helpers/api_constants.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RowCheckWidget extends StatelessWidget {
  const RowCheckWidget({
    super.key,
    this.initialName,
    required this.child,
    required this.value,
    this.tooltipText,
    this.height = 40,
    this.withoutHeight = false,
    this.onTap,
    this.urlImage,
    // this.enabled = true,
  });
  final String? initialName;
  final Widget child;
  final RxBool value;
  final String? tooltipText;
  final double height;
  final bool withoutHeight;
  final VoidCallback? onTap;
  // final bool enabled;
  final String? urlImage;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          // if (enabled) {
          if (onTap != null) {
            // Si hay callback personalizado, usarlo en lugar del comportamiento por defecto
            onTap!();
          } else {
            // Comportamiento por defecto: toggle del valor
            value.value = !value.value;
          }
          // }
        },
        splashColor: Colors.transparent,
        child: Ink(
          color: Colors.transparent,
          height: withoutHeight ? null : height,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Obx(
                () => Checkbox(
                  // shape: RoundedRectangleBorder(
                  //   borderRadius: BorderRadius.circular(4),
                  // ),
                  // // color del recuadro sin check
                  // side: const BorderSide(
                  //   color: ColorsApp.black,
                  //   width: 1,
                  // ),

                  // fillColor: MaterialStateProperty.all(Get.theme.colorScheme.secondary. withValues(alpha: enabled ? 1 : 0.1)),
                  value: value.value,
                  onChanged: (value) {
                    this.value.value = value!;
                  },
                ),
                //     Container(
                //   height: 20,
                //   width: 20,
                //   decoration: BoxDecoration(
                //     borderRadius: BorderRadius.circular(4),
                //     border: Border.all(
                //       color: value.value ? Get.theme.colorScheme.onPrimaryContainer : ColorsApp.black,
                //       width: 1,
                //     ),
                //     color: value.value ? Get.theme.colorScheme.onPrimaryContainer : Colors.transparent,
                //   ),
                // ),
              ),
              // const SizedBox(width: 10),
              if (urlImage != null || initialName != null)
                ClipRRect(
                    borderRadius: BorderRadius.circular(100),
                    child: Container(
                        width: Get.height < 700
                            ? 40
                            : Get.height < 750
                                ? 44
                                : 48,
                        height: Get.height < 700
                            ? 40
                            : Get.height < 750
                                ? 44
                                : 48,
                        color: Get.theme.colorScheme.inverseSurface,
                        child: urlImage != null
                            ? Obx(
                                () => ConnectionSubscriptionController
                                            .to.status.value ==
                                        ConnecctionStatus.online
                                    ? FadeInImage.assetNetwork(
                                        fadeInCurve: Curves.easeIn,
                                        placeholder:
                                            "assets/images/icon-elize-sinfondo.png",
                                        fit: BoxFit.cover,
                                        image:
                                            // Image.network(
                                          "${ApiConfig.filesUrl}/${urlImage!}",
                                        // height: Get.height < 750 ? 50 : 54,
                                        // width: Get.height < 750 ? 50 : 54,
                                        imageErrorBuilder: (_, e, a) =>
                                            Image.asset(
                                          "assets/images/icon-elize-sinfondo.png",
                                          // width: 80,
                                          // height: 80,
                                          fit: BoxFit.contain,
                                          // color: Get.theme.colorScheme.onSurface,
                                        ),
                                        // placeholderErrorBuilder: (_, e, a) => const Icon(Icons.access_alarm),
                                        // width: 40,
                                        // height: 40,
                                        //   fit: BoxFit.contain,
                                        // ),
                                      )
                                    : Image.asset(
                                        "assets/images/icon-elize-sinfondo.png",
                                        // width: 80,
                                        // height: 80,
                                        fit: BoxFit.contain,
                                        // color: Get.theme.colorScheme.onSurface,
                                      ),
                              )
                            : Center(
                                child: Text(
                                  initialName?.capitalizeFirst ?? "",
                                  style: const TextStyle(fontSize: 22),
                                ),
                              ))),
              if (urlImage != null || initialName != null)
                const SizedBox(
                  width: 7,
                ),

              Expanded(child: child),
              if (tooltipText != null)
                SizedBox(
                  width: Get.height < 750 ? 10 : 12,
                ),
              // tooltip on click show message
              if (tooltipText != null)
                Tooltip(
                  message: tooltipText,
                  preferBelow: false,
                  child: const Icon(
                    Icons.info_outline,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
