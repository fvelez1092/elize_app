import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/widgets/card_representate_widget.dart';
import 'package:elize/app/modules/widgets/profile_selection_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/period_controller.dart';

class PeriodView extends GetView<PeriodController> {
  const PeriodView({super.key});

  @override
  Widget build(BuildContext context) {
    final global = GlobalMemory.to;
    final accessType = global.accessType;
    final periods = global.isStudent
        ? (accessType.periodosEstudiante ?? [])
        : (accessType.datosPersonal ?? []);

    return Obx(() => ProfileSelectionScaffold(
          title: '¿Qué período desea consultar?',
          subtitle: 'Selecciona el período lectivo para continuar.',
          canContinue: controller.selectedIndex.value >= 0,
          onContinue: controller.continueSelection,
          onExit: () async {
            if (global.institution.tiposAccesos.length > 1 ||
                (global.institutions?.length ?? 0) > 1) {
              Get.back();
            } else {
              await global.logout();
            }
          },
          options: List.generate(periods.length, (index) {
            final period = periods[index];
            return GestureDetector(
              onTap: () => controller.selectCard(index),
              child: CardRepresentateWidget(
                names: period.periodo,
                course: global.institution.institucion,
                urlImage: period.logoPeriodoCorto?.thumbnail,
                alias: period.periodo.isEmpty ? 'P' : period.periodo[0],
                isInitial: true,
                profileSelection: true,
                isSelected: controller.selectedIndex.value == index,
              ),
            );
          }),
        ));
  }
}
