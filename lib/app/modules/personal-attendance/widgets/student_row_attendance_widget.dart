import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/personal/qualification_response_model.dart';
import 'package:elize/app/modules/personal/widgets/text_skeleton_animated_widget.dart';
import 'package:elize/app/modules/widgets/enabled_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StudentRowAttendanceWidget extends StatelessWidget {
  const StudentRowAttendanceWidget({
    super.key,
    this.student,
    // required this.decimals,
    required this.isloading,
    // required this.texteditindController,
    this.attendance,
    // required this.maxNote,
    // required this.minNote,
    // required this.value,
    // required this.showChecbox,
  });

  // final RxBool? value;
  final Estudiante? student;
  final RxBool isloading;
  // final TextEditingController? texteditindController;
  // entregado si o no
  final RxBool? attendance;
  // final double maxNote;
  // final double minNote;
  // final int decimals;
  // final RxBool showChecbox;
  // final text = "".obs;

  @override
  Widget build(BuildContext context) {
    return Container(
      // color: Colors.blue.shade100,
      // height: height,
      margin: const EdgeInsets.only(
        bottom: 5,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // const SizedBox(width: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: Container(
                decoration: const BoxDecoration(
                    // borderRadius: BorderRadius.circular(10),
                    // color: Get.theme.colorScheme.onSurface,
                    ),
                width: Get.height < 750 ? 36 : 40,
                height: Get.height < 750 ? 36 : 40,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  child: isloading.value || student?.image == null
                      ? Image.asset(
                          "assets/images/boy_1.png",
                          fit: BoxFit.cover,
                        )
                      : Image.network(
                          "$filesUrl/${student!.image!.path}",
                          fit: BoxFit.cover,
                        ),
                )
                // imagen from url

                // image from assets
                ),
          ),
          Obx(() => SizedBox(width: isloading.value ? 10 : 5)),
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
              absorber: isloading.value,
              child: Checkbox(
                value: attendance?.value ?? false,
                onChanged: (value) {
                  attendance!.value = value!;
                  student!.changeModal = !student!.changeModal;
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
