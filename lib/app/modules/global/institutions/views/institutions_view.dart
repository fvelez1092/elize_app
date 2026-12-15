import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/widgets/card_representate_widget.dart';
import 'package:elize/app/modules/widgets/profile_selection_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/institutions_controller.dart';

class InstitutionsView extends GetView<InstitutionsController> {
  const InstitutionsView({super.key});

  @override
  Widget build(BuildContext context) {
    final institutions = GlobalMemory.to.institutions ?? [];
    return Obx(() => ProfileSelectionScaffold(
          title: '¿En qué institución desea ingresar?',
          subtitle:
              'Tiene ${institutions.length} instituciones disponibles en esta cuenta.',
          canContinue: controller.selectedIndex.value >= 0,
          onContinue: controller.continueSelection,
          onExit: () => GlobalMemory.to.logout(),
          helperText: 'Podrás cambiar de institución al cerrar sesión.',
          options: List.generate(institutions.length, (index) {
            final institution = institutions[index];
            return GestureDetector(
              onTap: () => controller.selectCard(index),
              child: CardRepresentateWidget(
                names: institution.institucion,
                course: institution.slogan ?? institution.nombresUsuario,
                urlImage: institution.ultimoLogoCorto?.thumbnail,
                alias: institution.institucion.isEmpty
                    ? 'I'
                    : institution.institucion[0].toUpperCase(),
                isInitial: true,
                profileSelection: true,
                isSelected: controller.selectedIndex.value == index,
              ),
            );
          }),
        ));
  }
}
