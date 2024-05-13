import 'package:elize/app/data/models/personal/qualification_response_model.dart';
import 'package:elize/app/modules/personal/widgets/text_skeleton_animated_widget.dart';
import 'package:elize/app/modules/widgets/enabled_widget.dart';
import 'package:elize/app/modules/widgets/item_splash_widget.dart';
import 'package:elize/app/themes/dark_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StudentRowAttendanceWidget extends StatelessWidget {
  const StudentRowAttendanceWidget({
    super.key,
    this.student,
    required this.isloading,
    this.attendance,
    required this.onTap,
    // required this.onRemoveOverlay,
  });
  final void Function(RenderBox?) onTap;
  // final void Function() onRemoveOverlay;

  // final RxBool? value;
  final Estudiante? student;
  final RxBool isloading;
  final RxInt? attendance;

  @override
  Widget build(BuildContext context) {
    var colors = [ColorsApp.green, ColorsApp.blue];
    final keyW = GlobalKey();
    return Container(
      // color: Colors.blue.shade100,
      // height: height,
      margin: const EdgeInsets.only(
        bottom: 17,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // const SizedBox(width: 10),
          // ClipRRect(
          //   borderRadius: BorderRadius.circular(100),
          //   child: Container(
          //       decoration: const BoxDecoration(
          //           // borderRadius: BorderRadius.circular(10),
          //           // color: Get.theme.colorScheme.onSurface,
          //           ),
          //       width: Get.height < 750 ? 36 : 40,
          //       height: Get.height < 750 ? 36 : 40,
          //       child: AnimatedSwitcher(
          //         duration: const Duration(milliseconds: 500),
          //         child: isloading.value || student?.image == null
          //             ? Image.asset(
          //                 "assets/images/boy_1.png",
          //                 fit: BoxFit.cover,
          //               )
          //             : Image.network(
          //                 "$filesUrl/${student!.image!.path}",
          //                 fit: BoxFit.cover,
          //               ),
          //       )
          //       // imagen from url

          //       // image from assets
          //       ),
          // ),
          // Obx(() => SizedBox(width: isloading.value ? 10 : 5)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Obx(() => TextSkeletonAnimatedWidet(
                          isLoading: isloading.value,
                          value: student?.estudiante,
                        ))),
                const SizedBox(height: 3),
                Row(
                  children: [
                    if (student?.archivoIcono ?? false)
                      Icon(
                        Icons.attach_file,
                        color: Get.theme.colorScheme.onPrimary,
                        size: Get.height < 750 ? 10 : 12,
                      ),
                    if (student?.comentarioIcono ?? false)
                      Icon(
                        Icons.comment_outlined,
                        color: Get.theme.colorScheme.onPrimary,
                        size: Get.height < 750 ? 10 : 12,
                      ),
                  ],
                )
              ],
            ),
          ),
          const SizedBox(width: 10),
          Obx(
            () => EnableWidget(
              key: keyW,
              absorber: isloading.value,
              child: ItemSplashWidget(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: attendance?.value == 1
                      ? ColorsApp.green
                      : attendance?.value == 2
                          ? ColorsApp.blue
                          : ColorsApp.red,
                ),
                onTap: () {
                  // attendance!.value = value!;
                  // student!.changeModal = !student!.changeModal;
                  // si el valor es true
                  // if (!value) {
                  final renderBox = keyW.currentContext?.findRenderObject() as RenderBox?;
                  // attendance!.value = attendance!.value == 1
                  //     ? 2
                  //     : attendance!.value == 2
                  //         ? 3
                  //         : 1;
                  // final position = renderBox?.localToGlobal(Offset.zero);
                  onTap(renderBox);
                  // } else {
                  //   onRemoveOverlay();
                  // }
                },
                child: SizedBox(
                  width: Get.height < 700 ? 45 : 50,
                  height: 25,
                  // decoration: BoxDecoration(
                  //   borderRadius: BorderRadius.circular(10),
                  //   color: attendance?.value ?? false ? ColorsApp.green : ColorsApp.blue,
                  // ),
                ),
              ),

              //     Checkbox(
              //   value: attendance?.value ?? false,
              //   onChanged: (value) {
              //     attendance!.value = value!;
              //     student!.changeModal = !student!.changeModal;
              //     // si el valor es true
              //     if (!value) {
              //       final renderBox = keyW.currentContext?.findRenderObject() as RenderBox?;
              //       // final position = renderBox?.localToGlobal(Offset.zero);
              //       onTap(renderBox);
              //     } else {
              //       onRemoveOverlay();
              //     }
              //   },
              // ),
            ),
          ),
        ],
      ),
    );
  }
}
