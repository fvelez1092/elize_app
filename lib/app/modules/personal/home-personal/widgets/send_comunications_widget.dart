import 'package:elize/app/helper.dart';
import 'package:elize/app/modules/personal/widgets/text_skeleton_animated_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
// import 'package:skeletons/skeletons.dart';

class SendComunicationWidget extends StatelessWidget {
  const SendComunicationWidget(
      {super.key,
      required this.percent,
      required this.totalRead,
      required this.totalSend,
      required this.loading,
      required this.text});

  final num percent;
  final int totalRead;
  final int totalSend;
  final bool loading;
  final String text;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextSkeletonAnimatedWidet(
            height: Get.height < 750 ? 25 : 28,
            width: 40,
            isLoading: loading,
            value: "$totalSend",
            style: TextStyle(
                height: 1,
                fontSize: Get.height < 750 ? 22 : 25,
                fontWeight: FontWeight.bold)),
        SizedBox(
          height: Get.height < 750 ? 2 : 3,
        ),
        Text(text,
            style: TextStyle(
              height: 1,
              fontSize: Get.height < 750 ? 12 : 14,
              color: Get.theme.colorScheme.onPrimary,
            )),
        SizedBox(
          height: Get.height < 750 ? 20 : 24,
        ),
        Row(children: [
          TextSkeletonAnimatedWidet(
              isLoading: loading,
              value: totalRead == 1 ? "$totalRead leída" : "$totalRead leídas",
              height: Get.height < 750 ? 15 : 17,
              width: 40,
              style: TextStyle(
                fontSize: Get.height < 750 ? 12 : 14,
                color: Get.theme.colorScheme.primaryContainer,
                fontWeight: FontWeight.bold,
              )),
          const Spacer(),
          TextSkeletonAnimatedWidet(
              isLoading: loading,
              value: "${valorParseado(percent)}%",
              height: Get.height < 750 ? 15 : 17,
              width: 40,
              style: TextStyle(
                fontSize: Get.height < 750 ? 12 : 14,
                color: Get.theme.colorScheme.primaryContainer,
                fontWeight: FontWeight.bold,
              )),
        ]),
        SizedBox(
          height: Get.height < 750 ? 6 : 8,
        ),
        // linea de progresso
        Container(
            width: double.infinity,
            height: Get.height < 750 ? 7 : 8,
            decoration: BoxDecoration(
              color: Colors.blue[100],
              borderRadius: BorderRadius.circular(10),
            ),
            alignment: Alignment.centerLeft,
            child:
                // progresso en base al porcentaje
                // loading
                //     ? SkeletonLine(
                //         style: SkeletonLineStyle(
                //           width: double.infinity,
                //           height: Get.height < 750 ? 7 : 8,
                //           borderRadius: BorderRadius.circular(10),
                //         ),
                //       )
                //     :
                Skeletonizer(
              enabled: loading,
              child: Row(
                children: [
                  Flexible(
                    flex: percent.toInt(),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  Flexible(
                    flex: 100 - percent.toInt(),
                    child: const SizedBox.shrink(),
                  ),
                ],
              ),
            ))
      ],
    );
  }
}
