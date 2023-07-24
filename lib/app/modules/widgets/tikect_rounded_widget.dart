import 'package:elize/app/modules/utils/my_const.dart';
import 'package:flutter/material.dart';

class TicketRoundedWidget extends StatelessWidget {
  const TicketRoundedWidget(
      {super.key,
      required this.backgroundColor,
      required this.text,
      required this.style});
  final Color backgroundColor;
  final String text;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(borderRadius),
        // border: Border.all(
        //   color: backgroundColor,
        //   width: 2,
        // ),
      ),
      child: Text(text, style: style),
    );
  }
}
