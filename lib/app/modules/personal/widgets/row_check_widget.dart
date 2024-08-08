import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RowCheckWidget extends StatelessWidget {
  const RowCheckWidget({
    super.key,
    required this.child,
    required this.value,
    this.tooltipText,
    this.height = 40,
    this.withoutHeight = false,
    this.onTap,
    // this.enabled = true,
  });

  final Widget child;
  final RxBool value;
  final String? tooltipText;
  final double height;
  final bool withoutHeight;
  final VoidCallback? onTap;
  // final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          // if (enabled) {
          value.value = !value.value;
          if (onTap != null) {
            onTap!();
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

                  // fillColor: MaterialStateProperty.all(Get.theme.colorScheme.secondary.withOpacity(enabled ? 1 : 0.1)),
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
