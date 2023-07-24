import 'package:elize/app/data/global_memory.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:skeletons/skeletons.dart';

class TotalWidget extends StatelessWidget {
  const TotalWidget(
      {super.key, required this.textMessage1, required this.textTotal, required this.total, required this.isLoading});
  final String textMessage1;
  final String? textTotal;
  final String? total;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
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
              Skeleton(
                isLoading: isLoading,
                skeleton: Container(
                  height: GlobalMemory.to.height < 750 ? 12 : 14,
                  width: GlobalMemory.to.height < 750 ? 70 : 80,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                child: textTotal == null
                    ? SizedBox(height: GlobalMemory.to.height < 750 ? 12 : 14)
                    : HtmlWidget(textTotal!,
                        textStyle: TextStyle(
                          fontSize: GlobalMemory.to.height < 750 ? 12 : 14,
                        )),
              ),
            ],
          ),
        ),
        Skeleton(
          isLoading: isLoading,
          skeleton: Container(
            height: GlobalMemory.to.height < 750 ? 22 : 16,
            width: GlobalMemory.to.height < 750 ? 36 : 40,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(5),
            ),
          ),
          child: total == null
              ? SizedBox(height: GlobalMemory.to.height < 750 ? 22 : 26)
              : HtmlWidget(
                  total!,
                  textStyle: TextStyle(
                    fontSize: GlobalMemory.to.height < 750 ? 22 : 26,
                    fontWeight: FontWeight.w600,
                  ),
                ),
        )
      ],
    );
  }
}
