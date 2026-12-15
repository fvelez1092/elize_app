import 'package:elize/app/data/models/personal/partial_curse_response_model.dart';
import 'package:elize/app/modules/widgets/card_generic_widget.dart';
import 'package:elize/app/modules/widgets/container_tag_widget.dart';
import 'package:elize/app/modules/widgets/modal_botton_personal.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardCurseWidget extends StatelessWidget {
  const CardCurseWidget(
      {super.key, required this.curse, required this.subjects});

  final CursoParalelo curse;
  final List<Clase> subjects;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          splashColor: Colors.transparent,
          onTap: () {
            if (subjects.length == 1) {
              if ((subjects[0].notasAsentadas ?? false)) {
                return;
              }
              Get.toNamed(Routes.personalSubjectDashboard,
                  arguments: subjects[0]);
            } else {
              modalBottomSubjects(context, subjects);
            }
          },
          child: CardGenericWidget(
            isExpanded: true,
            padding: EdgeInsets.symmetric(
                horizontal: Get.height < 750 ? 15 : 18,
                vertical: Get.height < 750 ? 12 : 15),
            // decoration: BoxDecoration(
            //   color: Colors.white,
            //   borderRadius: BorderRadius.circular(10),
            //   // boxShadow: [
            //   //   BoxShadow(
            //   //     color: Colors.grey. withValues(alpha: .5),
            //   //     blurRadius: 5,
            //   //     offset: const Offset(0, 3),
            //   //   ),
            //   // ],
            // ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  curse.cursoParalelo ?? '',
                  style: TextStyle(
                    fontSize: Get.height < 750 ? 12 : 14,
                    fontWeight: FontWeight.w500,
                    color: Get.theme.colorScheme.primaryContainer,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 10,
                  children: [
                    Text(
                      subjects.length == 1
                          ? subjects[0].asignatura ?? "Sin Nombre"
                          : '${subjects.length} ${subjects.length == 1 ? 'asignatura' : 'asignaturas'}',
                      style: TextStyle(
                          fontSize: Get.height < 750 ? 12 : 14,
                          fontWeight: FontWeight.w500,
                          color: Get.theme.colorScheme.onSecondary),
                    ),
                    if (subjects.length == 1 &&
                        (subjects.first.notasAsentadas ?? false))
                      ContainerTag(
                        // color: Colors.amber,
                        borderRadius: BorderRadius.circular(10),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 7, vertical: 3),
                        child: Text(
                          "Finalizado",
                          style: TextStyle(
                              fontSize: 12,
                              color: Get.theme.colorScheme.onPrimaryContainer),
                        ),
                      )
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
