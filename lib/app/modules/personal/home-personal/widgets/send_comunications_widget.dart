import 'package:elize/app/data/helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletons/skeletons.dart';

class SendComunicationWidget extends StatelessWidget {
  const SendComunicationWidget(
      {super.key, required this.percent, required this.totalRead, required this.totalSend, required this.loading});

  final double percent;
  final int totalRead;
  final int totalSend;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: Get.height < 750 ? 21 : 25,
          alignment: Alignment.centerLeft,
          child: loading
              ? SkeletonLine(
                  style: SkeletonLineStyle(
                    width: 60,
                    height: Get.height < 750 ? 20 : 23,
                    borderRadius: BorderRadius.circular(5),
                  ),
                )
              : Text("$totalSend",
                  style: TextStyle(height: 1, fontSize: Get.height < 750 ? 22 : 25, fontWeight: FontWeight.bold)),
        ),
        Container(
          height: Get.height < 750 ? 10 : 12,
          alignment: Alignment.centerLeft,
          child:
              // loading
              //     ? SkeletonLine(
              //         style: SkeletonLineStyle(
              //           width: 120,
              //           height: Get.height < 750 ? 8 : 10,
              //           borderRadius: BorderRadius.circular(5),
              //         ),
              //       )
              //     :
              Text("Comunicaciones enviadas",
                  style: TextStyle(
                    height: 1,
                    fontSize: Get.height < 750 ? 10 : 12,
                    color: Get.theme.colorScheme.primaryContainer,
                  )),
        ),
        const Spacer(),
        Row(
          children: [
            loading
                ? SkeletonLine(
                    style: SkeletonLineStyle(
                      width: 100,
                      height: Get.height < 750 ? 10 : 12,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  )
                : Text("$totalRead leidas",
                    style: TextStyle(
                      fontSize: Get.height < 750 ? 10 : 12,
                      color: Get.theme.colorScheme.primaryContainer,
                      fontWeight: FontWeight.bold,
                    )),
            const Spacer(),
            loading
                ? SkeletonLine(
                    style: SkeletonLineStyle(
                      width: 35,
                      height: Get.height < 750 ? 10 : 12,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  )
                : Text("${valorParseado(percent)}%",
                    style: TextStyle(
                      fontSize: Get.height < 750 ? 10 : 12,
                      fontWeight: FontWeight.bold,
                      color: Get.theme.colorScheme.primaryContainer,
                    )),
          ],
        ),
        SizedBox(
          height: Get.height < 750 ? 6 : 8,
        ),
        // linea de progresso
        Container(
          width: double.infinity,
          height: Get.height < 750 ? 5 : 6,
          decoration: BoxDecoration(
            color: Colors.blue[100],
            borderRadius: BorderRadius.circular(10),
          ),
          alignment: Alignment.centerLeft,
          child:
              // progresso en base al porcentaje
              loading
                  ? SkeletonLine(
                      style: SkeletonLineStyle(
                        width: double.infinity,
                        // height: Get.height < 750 ? 50 : 20,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    )
                  : Row(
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
        )
      ],
    );
  }
}
