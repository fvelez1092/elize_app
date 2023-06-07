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
          ),
          // if (!isOnlyTilte)
          //   SizedBox(
          //     height: GlobalMemory.to.height < 750 ? 7 : 10,
          //   ),
          SizedBox(height: GlobalMemory.to.height < 750 ? 7 : 10),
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

  // Widget _rowTApAR() {
  //   return Row(
  //     // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  //     children: [
  //       Expanded(
  //         child: Obx(
  //           () => GestureDetector(
  //             onTap: () {
  //               if (isLoading2 != null && isLoading2!.value) return;
  //               isFirstActivate!.value = true;
  //               // clear focus and close keyboard
  //               Get.focusScope!.unfocus();

  //             },
  //             child: Container(
  //               decoration: BoxDecoration(
  //                 // color: Get.theme.colorScheme.primary,
  //                 // borderRadius: BorderRadius.circular(10),
  //                 border: isFirstActivate!.value
  //                     ? Border(
  //                         bottom: BorderSide(
  //                             color: Get.theme.colorScheme.primary, width: 4),
  //                       )
  //                     : null,
  //               ),
  //               child: Padding(
  //                 padding: const EdgeInsets.all(10.0),
  //                 child: Text(
  //                   subTitle1!,
  //                   style: TextStyle(
  //                     color: isFirstActivate!.value
  //                         ? Get.theme.colorScheme.primary
  //                         : ColorsApp.textAppBarSection,
  //                     fontSize: 15,
  //                     fontWeight: FontWeight.w700,
  //                   ),
  //                   textAlign: TextAlign.center,
  //                 ),
  //               ),
  //             ),
  //           ),
  //         ),
  //       ),
  //       Expanded(
  //         child: Obx(
  //           () => GestureDetector(
  //             onTap: () {
  //               if (isLoading1 != null && isLoading1!.value) return;
  //               isFirstActivate!.value = false;
  //               // clear focus and close keyboard
  //               Get.focusScope!.unfocus();
  //             },
  //             child: Container(
  //               decoration: BoxDecoration(
  //                 // color: Get.theme.colorScheme.primary,
  //                 // borderRadius: BorderRadius.circular(10),
  //                 border: !isFirstActivate!.value
  //                     ? Border(
  //                         bottom: BorderSide(
  //                             color: Get.theme.colorScheme.primary, width: 4),
  //                       )
  //                     : null,
  //               ),
  //               child: Padding(
  //                 padding: const EdgeInsets.all(10.0),
  //                 child: Text(
  //                   subTitle2!,
  //                   style: TextStyle(
  //                     color: !isFirstActivate!.value
  //                         ? Get.theme.colorScheme.primary
  //                         : ColorsApp.textAppBarSection,
  //                     fontSize: 15,
  //                     fontWeight: FontWeight.w700,
  //                   ),
  //                   textAlign: TextAlign.center,
  //                 ),
  //               ),
  //             ),
  //           ),
  //         ),
  //       ),
  //     ],
  //   );
  // }
}
