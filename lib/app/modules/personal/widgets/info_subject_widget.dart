import 'package:elize/app/data/models/personal/partial_curse_response_model.dart';
import 'package:elize/app/modules/representative/home/widgets/card_generic_widget.dart';
import 'package:elize/app/modules/widgets/container_tag_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InfoSubjectWidget extends StatelessWidget {
  const InfoSubjectWidget({super.key, this.title, this.subject, this.teacher, this.cursoParalelo, this.partial});

  final String? title;
  final String? subject;
  final String? teacher;
  final String? cursoParalelo;
  final Parcial? partial;

  @override
  Widget build(BuildContext context) {
    return CardGenericWidget(
      isExpanded: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null)
            Text(
              title!,
              style: TextStyle(
                fontSize: 14,
                color: Get.theme.colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          if (title != null)
            SizedBox(
              height: Get.height < 750 ? 7 : 10,
            ),
          if (subject != null)
            Text(
              subject!.capitalizeFirst!,
              style: TextStyle(
                color: Get.theme.colorScheme.onPrimary,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          if (subject != null)
            SizedBox(
              height: Get.height < 750 ? 5 : 7,
            ),
          if (teacher != null)
            Text(
              teacher!,
              style: TextStyle(
                color: Get.theme.colorScheme.onSecondary,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          if (teacher != null)
            SizedBox(
              height: Get.height < 750 ? 5 : 7,
            ),
          if (cursoParalelo != null)
            Text(
              cursoParalelo!,
              style: TextStyle(
                color: Get.theme.colorScheme.onPrimary,
                fontSize: 12,
                fontWeight: FontWeight.w300,
              ),
            ),
          if (cursoParalelo != null)
            SizedBox(
              height: Get.height < 750 ? 5 : 7,
            ),
          if (partial != null)
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                ContainerTag(
                  color: Get.theme.colorScheme.onSecondaryContainer,
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 7),
                  child: Text(
                    "${partial!.nombre!} - ${partial!.modalidadDetalle!}",
                    style: const TextStyle(
                      // color: Get.theme.colorScheme.onPrimary,
                      fontSize: 11,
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
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 7),
                    child: Text(
                      "En curso",
                      style: TextStyle(
                        color: Get.theme.colorScheme.surface,
                        fontSize: 11,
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
