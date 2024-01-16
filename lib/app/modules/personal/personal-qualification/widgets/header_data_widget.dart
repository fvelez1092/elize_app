import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/personal/widgets/text_skeleton_animated_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HeaderDataWidget extends StatelessWidget {
  const HeaderDataWidget({
    super.key,
    required this.average,
    required this.delivered,
    required this.qualified,
    required this.isLoading,
  });

  final int average;
  final int delivered;
  final int qualified;
  final RxBool isLoading;

  @override
  Widget build(BuildContext context) {
    return Container(
      // color: Colors.amber.shade100,
      padding: GlobalMemory.to.padding,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        // mainAxisSize: MainAxisSize.max,
        children: [
          Column(
            children: [
              const Text("Promedio"),
              SizedBox(
                height: Get.height < 750 ? 5 : 7,
              ),
              TextSkeletonAnimatedWidet(
                isLoading: isLoading,
                value: average.toString(),
                width: 35,
                height: (Get.height < 750 ? 25 : 30),
                style: TextStyle(fontSize: Get.height < 750 ? 20 : 25, fontWeight: FontWeight.bold),
              )
            ],
          ),
          SizedBox(
            height: Get.height * 0.06,
            child: const VerticalDivider(
              color: Colors.black,
              thickness: 0.7,
              width: 0.7,
            ),
          ),
          Column(
            children: [
              const Text("Entregado"),
              SizedBox(
                height: Get.height < 750 ? 5 : 7,
              ),
              TextSkeletonAnimatedWidet(
                isLoading: isLoading,
                value: delivered.toString(),
                width: 35,
                height: (Get.height < 750 ? 25 : 30),
                style: TextStyle(fontSize: Get.height < 750 ? 20 : 25, fontWeight: FontWeight.bold),
              )
            ],
          ),
          SizedBox(
            height: Get.height * 0.06,
            child: const VerticalDivider(
              color: Colors.black,
              thickness: 0.7,
              width: 0.7,
            ),
          ),
          Column(
            children: [
              const Text("Calificado"),
              SizedBox(
                height: Get.height < 750 ? 5 : 7,
              ),
              TextSkeletonAnimatedWidet(
                isLoading: isLoading,
                value: qualified.toString(),
                width: 35,
                height: (Get.height < 750 ? 25 : 30),
                style: TextStyle(fontSize: Get.height < 750 ? 20 : 25, fontWeight: FontWeight.bold),
              )
            ],
          ),
        ],
      ),
    );
  }
}
