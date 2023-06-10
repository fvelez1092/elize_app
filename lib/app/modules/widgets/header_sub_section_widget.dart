import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/collecting/widgets/select_tab_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HeaderSubSectionWidget extends StatelessWidget {
  const HeaderSubSectionWidget(
      {super.key,
      required this.onTap,
      this.isOnlyTilte = false,
      this.isFirstActivate,
      required this.title,
      this.isLoading1,
      this.isLoading2,
      this.subTitle1,
      this.subTitle2});

  final VoidCallback onTap;

  final bool isOnlyTilte;

  final RxInt? isFirstActivate;

  final String title;
  final String? subTitle1;
  final RxBool? isLoading1;
  final String? subTitle2;
  final RxBool? isLoading2;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.background,
        // borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          // AppBarWidget(
          //   text: title,
          //   onPressedBack: () => onTap(),
          // ),
          MyAppBarWidget(
            text: title,
            onPressedBack: onTap,
            showChangeRepresentative: false,
          ),
          // if (!isOnlyTilte)
          //   SizedBox(
          //     height: GlobalMemory.to.height < 750 ? 7 : 10,
          //   ),
          // SizedBox(height: GlobalMemory.to.height < 750 ? 7 : 10),
          if (!isOnlyTilte)
            Padding(
              padding: GlobalMemory.to.padding,
              child: SelectTabWidget(
                isFirstActivate: isFirstActivate!,
                items: [
                  subTitle1!,
                  subTitle2!,
                ],
              ),
            ),
          // else
          //   const SizedBox(
          //     height: 15,
          //   ),
        ],
      ),
    );
  }

}
