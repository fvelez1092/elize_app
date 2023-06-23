import 'package:elize/app/data/global_memory.dart';
import 'package:flutter/material.dart';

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
                      fontWeight: FontWeight.w600)),
              Text(textMessage2,
                  style: TextStyle(
                      fontSize: GlobalMemory.to.height < 750 ? 10 : 12)),
            ],
          ),
        ),
        Text(total.toStringAsFixed(2),
            style: TextStyle(
              fontSize: GlobalMemory.to.height < 750 ? 24 : 27,
              fontWeight: FontWeight.w600,
              color: total < 7 ? Colors.red : Colors.green,
            ))
      ],
    );
  }
}
