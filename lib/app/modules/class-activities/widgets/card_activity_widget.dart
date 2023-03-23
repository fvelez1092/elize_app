import 'package:elize_app/app/modules/widgets/container_section_widget.dart';
import 'package:elize_app/app/modules/widgets/my_title_bar_widget.dart';
import 'package:elize_app/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardActivityWidget extends StatelessWidget {
  const CardActivityWidget(
      {super.key,
      required this.title,
      required this.description,
      required this.period,
      required this.date,
      required this.time,
      required this.color,
      required this.archivos,
      required this.onTap});
  final String title;
  final String description;
  final String period;
  final String date;
  final String color;
  final String time;
  final bool archivos;

  final Function onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(),
      child: ContainerSectionWidget(
          margin: const EdgeInsets.only(bottom: 15),
          children: [
            MyTitleBarWidget(
              title: title,
              sizeTitle: 14,
              iconTitle: Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                    color:
                        // CONVERT '#696554' TO COLOR
                        Color(
                      int.parse(
                            color.replaceAll('#', ''),
                            radix: 16,
                          ) +
                          0xFF000000,
                    ),
                    borderRadius: BorderRadius.circular(10)),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              description,
              style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.black),
            ),
            const SizedBox(
              height: 1,
            ),
            Text(
              period.toUpperCase(),
              style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: ColorsApp.titleDrawer),
            ),
            const SizedBox(
              height: 2,
            ),
            Container(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(5)),
                color: Get.theme.colorScheme.onBackground,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: Text(
                date,
                style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.black),
              ),
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    time,
                    style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                        // italics
                        fontStyle: FontStyle.italic,
                        color: Get.theme.colorScheme.primary),
                  ),
                ),
                Row(
                  children: [
                    if (archivos)
                      const Icon(
                        Icons.attach_file,
                        color: ColorsApp.black,
                        size: 15,
                      )
                  ],
                )
              ],
            ),
          ]),
    );
  }
}
