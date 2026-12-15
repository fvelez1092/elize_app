import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/personal/qualification_response_model.dart';
import 'package:elize/app/modules/personal/widgets/text_skeleton_animated_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HeaderDataWidget extends StatelessWidget {
  const HeaderDataWidget({
    super.key,
    required this.totales,
    required this.isLoading,
  });

  final Rx<Totales> totales;
  final RxBool isLoading;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Container(
      // color: Colors.amber.shade100,
      padding: GlobalMemory.to.padding,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        // mainAxisSize: MainAxisSize.max,
        children: [
          Column(
            children: [
              Text("Promedio"),
              SizedBox(
                height: Get.height < 750 ? 5 : 7,
              ),
              Obx(
                () => TextSkeletonAnimatedWidet(
                  isLoading: isLoading.value,
                  value: totales.value.promedio.toString() ,
                  width: 35,
                  height: (Get.height < 750 ? 25 : 30),
                  style: TextStyle(fontSize: Get.height < 750 ? 20 : 25, fontWeight: FontWeight.bold),
                ),
              )
            ],
          ),
          SizedBox(
            height: Get.height * 0.06,
            child: VerticalDivider(
              color: Get.theme.colorScheme.onSurface,
              thickness: 0.7,
              width: 0.7,
            ),
          ),
          Column(
            children: [
              Text("Entregado"),
              SizedBox(
                height: Get.height < 750 ? 5 : 7,
              ),
              Obx(
                () => TextSkeletonAnimatedWidet(
                  isLoading: isLoading.value,
                  value: totales.value.entregado.toString(),
                  width: 35,
                  height: (Get.height < 750 ? 25 : 30),
                  style: TextStyle(fontSize: Get.height < 750 ? 20 : 25, fontWeight: FontWeight.bold),
                ),
              )
            ],
          ),
          SizedBox(
            height: Get.height * 0.06,
            child: VerticalDivider(
              color: Get.theme.colorScheme.onSurface,
              thickness: 0.7,
              width: 0.7,
            ),
          ),
          Column(
            children: [
              Text("Calificado"),
              SizedBox(
                height: Get.height < 750 ? 5 : 7,
              ),
              Obx(
                () => TextSkeletonAnimatedWidet(
                  isLoading: isLoading.value,
                  value: totales.value.calificado.toString(),
                  width: 35,
                  height: (Get.height < 750 ? 25 : 30),
                  style: TextStyle(fontSize: Get.height < 750 ? 20 : 25, fontWeight: FontWeight.bold),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
