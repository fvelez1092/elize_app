import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
// import 'package:skeletons/skeletons.dart';

class TotalWidget extends StatelessWidget {
  const TotalWidget(
      {super.key, required this.textMessage1, required this.textTotal, required this.total, required this.isLoading});
  final String textMessage1;
  final String? textTotal;
  final String? total;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(textMessage1,
                  style: TextStyle(
                      fontSize: Get.height < 700
                          ? 10
                          : Get.height < 750
                              ? 12
                              : 14,
                      fontWeight: FontWeight.w600,
                      color: Get.theme.colorScheme.onPrimary)),
              SizedBox(
                height: Get.height < 750 ? 3 : 5,
              ),
              Skeletonizer(
                enabled: isLoading,
                child: isLoading
                    ? Container(
                        height: Get.height < 700
                            ? 10
                            : Get.height < 750
                                ? 12
                                : 14,
                        width: Get.height < 700
                            ? 60
                            : Get.height < 750
                                ? 70
                                : 80,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(5),
                        ),
                      )
                    : textTotal == null
                        ? SizedBox(
                            height: Get.height < 700
                                ? 10
                                : Get.height < 750
                                    ? 12
                                    : 14)
                        : HtmlWidget(textTotal!,
                            textStyle: TextStyle(
                              fontSize: Get.height < 700
                                  ? 10
                                  : Get.height < 750
                                      ? 12
                                      : 14,
                            )),
              ),
            ],
          ),
        ),
        Skeletonizer(
          enabled: isLoading,
          child: isLoading
              ? Container(
                  height: Get.height < 700
                      ? 12
                      : Get.height < 750
                          ? 16
                          : 22,
                  width: Get.height < 700
                      ? 30
                      : Get.height < 750
                          ? 36
                          : 40,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(5),
                  ),
                )
              : total == null
                  ? SizedBox(height: Get.height < 750 ? 22 : 26)
                  : HtmlWidget(
                      total!,
                      textStyle: TextStyle(
                        fontSize: Get.height < 700
                            ? 18
                            : Get.height < 750
                                ? 22
                                : 26,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
        )
      ],
    );
  }
}
