import 'package:elize/app/data/models/personal/partial_curse_response_model.dart';
import 'package:elize/app/modules/widgets/card_generic_widget.dart';
import 'package:elize/app/modules/widgets/container_tag_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InfoSubjectWidget extends StatelessWidget {
  const InfoSubjectWidget(
      {super.key,
      this.title,
      this.subject,
      this.teacher,
      this.cursoParalelo,
      this.partial});

  final String? title;
  final String? subject;
  final String? teacher;
  final String? cursoParalelo;
  final Parcial? partial;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return CardGenericWidget(
      isExpanded: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Text(
              title!,
              style: TextStyle(
                  fontSize: Get.height < 750 ? 14 : 16,
                  color: Get.theme.colorScheme.primary,
                  fontWeight: FontWeight.bold),
            ),
            SizedBox(
                height: Get.height < 700
                    ? 3.5
                    : Get.height < 750
                        ? 5
                        : 7),
          ],
          if (subject != null) ...[
            Text(
              subject!.toUpperCase(),
              style: TextStyle(
                  color: Get.theme.colorScheme.onPrimary,
                  fontSize: Get.height < 700
                      ? 14
                      : Get.height < 750
                          ? 16
                          : 18,
                  fontWeight: FontWeight.bold),
            ),
            SizedBox(height: Get.height < 750 ? 5 : 7)
          ],
          if (teacher != null) ...[
            Text(
              teacher!,
              style: TextStyle(
                  color: Get.theme.colorScheme.onSecondary,
                  fontSize: Get.height < 700
                      ? 11
                      : Get.height < 750
                          ? 12
                          : 14,
                  fontWeight: FontWeight.bold),
            ),
            SizedBox(
                height: Get.height < 700
                    ? 3.5
                    : Get.height < 750
                        ? 5
                        : 7)
          ],
          if (cursoParalelo != null) ...[
            Text(
              cursoParalelo!,
              style: TextStyle(
                  color: Get.theme.colorScheme.onPrimary,
                  fontSize: Get.height < 700
                      ? 11
                      : Get.height < 750
                          ? 12
                          : 14,
                  fontWeight: FontWeight.w300),
            ),
            SizedBox(
                height: Get.height < 700
                    ? 6
                    : Get.height < 750
                        ? 8
                        : 10)
          ],
          if (partial != null)
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                ContainerTag(
                  color: Get.theme.colorScheme.onSecondaryContainer,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 17, vertical: 9),
                  child: Text(
                    "${partial!.modalidadDetalle!} - ${partial!.nombre!}",
                    style: TextStyle(
                      // color: Get.theme.colorScheme.onPrimary,
                      fontSize: Get.height < 700
                          ? 10
                          : Get.height < 750
                              ? 11
                              : 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                // const SizedBox(
                //   width: 10,
                // ),
                if (partial!.enCurso ?? false)
                  ContainerTag(
                    color: Get.theme.colorScheme.onPrimaryContainer,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 17, vertical: 7),
                    child: Text(
                      "En curso",
                      style: TextStyle(
                        color: Get.theme.colorScheme.surface,
                        fontSize: Get.height < 700
                            ? 10
                            : Get.height < 750
                                ? 11
                                : 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
