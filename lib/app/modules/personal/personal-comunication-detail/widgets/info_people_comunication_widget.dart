import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/route_manager.dart';

class InfoPeopleComunicationWidget extends StatelessWidget {
  const InfoPeopleComunicationWidget(
      {super.key, required this.read, required this.movil, required this.web, required this.dontRead});
  final int read;
  final int movil;
  final int web;
  final int dontRead;
  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        item(title: "Leídos", value: read),
        Column(
          children: [
            Text(
              "",
              style: TextStyle(
                  color: Get.theme.colorScheme.primaryContainer,
                  fontSize: Get.height < 700
                      ? 12
                      : Get.height < 750
                          ? 13
                          : 14),
            ),
            const SizedBox(height: 5),
            const Icon(Icons.keyboard_double_arrow_right_sharp),
          ],
        ),
        item(title: "Móvil", value: movil),
        item(title: "Web", value: web),
        // divider
        Column(
          children: [
            Text(
              "",
              style: TextStyle(
                  color: Get.theme.colorScheme.primaryContainer,
                  fontSize: Get.height < 700
                      ? 12
                      : Get.height < 750
                          ? 13
                          : 14),
            ),
            const SizedBox(height: 5),
            SizedBox(
              height: 25,
              child: VerticalDivider(
                color: Get.theme.colorScheme.onSurface,
                thickness: 1,
              ),
            ),
          ],
        ),
        item(title: "No leídos", value: dontRead, colorValue: Get.theme.colorScheme.primaryContainer),
      ],
    );
  }

  Column item({required String title, required int value, Color? colorValue}) => Column(
        children: [
          Text(
            title,
            style: TextStyle(
                color: Get.theme.colorScheme.primaryContainer,
                fontSize: Get.height < 700
                    ? 12
                    : Get.height < 750
                        ? 13
                        : 14),
          ),
          const SizedBox(height: 5),
          Text(
            value.toString(),
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: colorValue ?? Get.theme.colorScheme.onPrimaryContainer,
              fontSize: Get.height < 700
                  ? 29
                  : Get.height < 750
                      ? 32
                      : 35,
            ),
          )
        ],
      );
}
