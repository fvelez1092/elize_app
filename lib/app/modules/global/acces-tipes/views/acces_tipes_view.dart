import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/widgets/card_representate_widget.dart';
import 'package:elize/app/modules/widgets/profile_selection_scaffold.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/acces_tipes_controller.dart';

class AccesTipesView extends GetView<AccesTipesController> {
  const AccesTipesView({super.key});

  @override
  Widget build(BuildContext context) {
    final global = GlobalMemory.to;
    final institutions = global.institutions ?? [];
    final accessTypes = global.institution.tiposAccesos;

    return Obx(() => ProfileSelectionScaffold(
          title: '¿Con qué perfil desea ingresar?',
          subtitle:
              'Selecciona uno de los perfiles disponibles en ${global.institution.institucion}.',
          canContinue: controller.selectedIndex.value >= 0,
          onContinue: controller.continueSelection,
          onExit: () async {
            if (institutions.length > 1) {
              Get.offAllNamed(Routes.institutions);
            } else {
              await global.logout();
            }
          },
          helperText:
              'Puede cambiar de perfil en cualquier momento desde su avatar.',
          options: List.generate(accessTypes.length, (index) {
            final accessType = accessTypes[index];
            final institution = global.institution;
            return GestureDetector(
              onTap: () => controller.selectCard(index),
              child: CardRepresentateWidget(
                names: accessType.tipoAcceso,
                course: institution.institucion,
                urlImage: institution.ultimoLogoCorto?.thumbnail,
                alias: accessType.tipoAcceso.isEmpty
                    ? 'P'
                    : accessType.tipoAcceso[0].toUpperCase(),
                isInitial: true,
                profileSelection: true,
                isSelected: controller.selectedIndex.value == index,
              ),
            );
          }),
        ));
  }
}
