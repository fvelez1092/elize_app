import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/personal/widgets/text_skeleton_animated_widget.dart';
import 'package:elize/app/modules/representative/home/widgets/card_generic_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PeriodPartialWidget extends StatelessWidget {
  const PeriodPartialWidget({super.key, required this.selectedPartial, required this.isLoading});
  final RxString selectedPartial;
  final RxBool isLoading;
  @override
  Widget build(BuildContext context) => CardGenericWidget(
        isExpanded: true,
        
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              GlobalMemory.to.periodSelected.periodo,
              style: TextStyle(
                color: Get.theme.colorScheme.onPrimary,
                fontWeight: FontWeight.bold,
                fontSize: Get.height < 750 ? 14 : 16,
              ),
            ),
            SizedBox(
              height: Get.height < 750 ? 5 : 7,
            ),
            Obx(() => TextSkeletonAnimatedWidet(
                  isLoading: isLoading.value,
                  value: selectedPartial.value,
                )),
          ],
        ),
      );
}
