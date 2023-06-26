import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TotalWidget extends StatelessWidget {
  const TotalWidget(
      {super.key,
      required this.textMessage1,
      required this.textMessage2,
      required this.total});
  final String textMessage1;
  final String textMessage2;
  final double total;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(textMessage1,
                  style: TextStyle(
                      fontSize: GlobalMemory.to.height < 750 ? 12 : 14,
                      fontWeight: FontWeight.w600,
                      color: Get.theme.colorScheme.onPrimary)),
              SizedBox(
                height: GlobalMemory.to.height < 750 ? 3 : 5,
              ),
              Text(textMessage2,
                  style: TextStyle(
                      fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
                      color: total < 7
                          ? Get.theme.colorScheme.error
                          : ColorsApp.success)),
            ],
          ),
        ),
        Text(total.toStringAsFixed(2),
            style: TextStyle(
              fontSize: GlobalMemory.to.height < 750 ? 23 : 27,
              fontWeight: FontWeight.w600,
              color: total < 7
                  ? Get.theme.colorScheme.error
                  : Get.theme.colorScheme.onPrimary,
            ))
      ],
    );
  }
}
