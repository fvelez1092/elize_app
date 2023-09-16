import 'package:elize/app/data/helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SendComunicationWidget extends StatelessWidget {
  const SendComunicationWidget({super.key, required this.percent, required this.totalRead, required this.totalSend});

  final double percent;
  final int totalRead;
  final int totalSend;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("$totalSend", style: TextStyle(fontSize: Get.height < 750 ? 21 : 25, fontWeight: FontWeight.bold)),
        Text("Comunicaciones enviadas",
            style: TextStyle(
              fontSize: Get.height < 750 ? 10 : 12,
              color: Get.theme.colorScheme.primaryContainer,
            )),
        const Spacer(),
        Row(
          children: [
            Text("$totalRead leidas",
                style: TextStyle(
                  fontSize: Get.height < 750 ? 10 : 12,
                  color: Get.theme.colorScheme.primaryContainer,
                  fontWeight: FontWeight.bold,
                )),
            const Spacer(),
            Text("${valorParseado(percent)}%",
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
              Row(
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
