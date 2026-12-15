import 'package:flutter/material.dart';

class LabelFormWidget extends StatelessWidget {
  const LabelFormWidget(
      {super.key,
      required this.labelText,
      this.color,
      this.fontWeight,
      this.isRequired = false});
  final String labelText;
  final Color? color;
  final FontWeight? fontWeight;
  final bool isRequired;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Row(
      children: [
        Flexible(
            child: Text(labelText.toUpperCase(),
                style: TextStyle(
                    fontSize: 11,
                    letterSpacing: 1.1,
                    fontWeight: fontWeight ?? FontWeight.w700,
                    color:
                        color ?? Theme.of(context).colorScheme.onSecondary))),
        if (isRequired) ...[
          const SizedBox(
            width: 5,
          ),
          Text(
            "*",
            style: TextStyle(
                fontSize: 12,
                // height: 1.5,

                fontWeight: FontWeight.w700,
                color: Theme.of(context).colorScheme.error),
            textAlign: TextAlign.start,
          ),
        ]
      ],
    );
  }
}
