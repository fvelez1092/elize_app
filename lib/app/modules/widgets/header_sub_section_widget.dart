import 'package:elize_app/app/modules/class-activities/widgets/app_bar_widget.dart';
import 'package:elize_app/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HeaderSubSectionWidget extends StatelessWidget {
  const HeaderSubSectionWidget(
      {super.key,
      required this.onTap,
      this.isOnlyTilte = false,
      this.isFirstActivate,
      required this.title,
      this.subTitle1,
      this.subTitle2});

  final Function onTap;

  final bool isOnlyTilte;

  final RxBool? isFirstActivate;

  final String title;
  final String? subTitle1;
  final String? subTitle2;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.surface,
        // borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          AppBarWidget(
            text: title,
            onPressedBack: () => onTap(),
          ),
          if (!isOnlyTilte)
            _rowTApAR()
          else
            const SizedBox(
              height: 15,
            ),
        ],
      ),
    );
  }

  Widget _rowTApAR() {
    return Row(
      // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () {
              isFirstActivate!.value = true;
              // clear focus and close keyboard
              FocusScope.of(Get.context!).requestFocus(FocusNode());
            },
            child: Obx(
              () => Container(
                decoration: BoxDecoration(
                  // color: Get.theme.colorScheme.primary,
                  // borderRadius: BorderRadius.circular(10),
                  border: isFirstActivate!.value
                      ? Border(
                          bottom: BorderSide(
                              color: Get.theme.colorScheme.primary, width: 4),
                        )
                      : null,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text(
                    subTitle1!,
                    style: TextStyle(
                      color: isFirstActivate!.value
                          ? Get.theme.colorScheme.primary
                          : ColorsApp.textAppBarSection,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: GestureDetector(
            onTap: () {
              isFirstActivate!.value = false;
              // clear focus and close keyboard
              FocusScope.of(Get.context!).requestFocus(FocusNode());
            },
            child: Obx(
              () => Container(
                decoration: BoxDecoration(
                  // color: Get.theme.colorScheme.primary,
                  // borderRadius: BorderRadius.circular(10),
                  border: !isFirstActivate!.value
                      ? Border(
                          bottom: BorderSide(
                              color: Get.theme.colorScheme.primary, width: 4),
                        )
                      : null,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text(
                    subTitle2!,
                    style: TextStyle(
                      color: !isFirstActivate!.value
                          ? Get.theme.colorScheme.primary
                          : ColorsApp.textAppBarSection,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
