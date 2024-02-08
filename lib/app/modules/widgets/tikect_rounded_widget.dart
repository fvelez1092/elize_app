import 'package:flutter/material.dart';

class TicketRoundedWidget extends StatelessWidget {
  const TicketRoundedWidget({
    super.key,
    required this.backgroundColor,
    required this.text,
    required this.style,
    this.width,
    this.margin,
  });
  final Color backgroundColor;
  final String text;
  final TextStyle style;
  final double? width;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      margin: margin,
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(100),
        // border: Border.all(
        //   color: backgroundColor,
        //   width: 2,
        // ),
      ),
      child: Text(text, style: style),
    );
  }
}
