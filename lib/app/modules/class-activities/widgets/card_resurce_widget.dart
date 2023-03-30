import 'package:elize_app/app/modules/widgets/container_section_widget.dart';
import 'package:elize_app/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardResourseWidget extends StatelessWidget {
  const CardResourseWidget(
      {super.key,
      required this.title,
      required this.date,
      required this.archivos,
      required this.onTap});
  final String title;

  final String date;
  final bool archivos;

  final Function onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(),
      child: ContainerSectionWidget(
          margin: const EdgeInsets.only(bottom: 15),
          children: [
            Text(
              title,
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Get.theme.colorScheme.onSurface),
            ),
            const SizedBox(
              height: 5,
            ),
            Text(
              "Subido el $date",
              style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  fontStyle: FontStyle.italic,
                  color: ColorsApp.lineDrawer),
            ),
          ]),
    );
  }
}
