import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/widgets/card_representate_widget.dart';
import 'package:elize/app/modules/widgets/profile_selection_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/representatives_controller.dart';

class RepresentativesView extends GetView<RepresentativesController> {
  const RepresentativesView({super.key});

  @override
  Widget build(BuildContext context) {
    final global = GlobalMemory.to;
    final isPersonal = global.isPersonal;
    final roles = isPersonal ? global.periodSelected.roles : const [];
    final representatives =
        isPersonal ? const [] : (global.representatives ?? []);
    final profileCount = isPersonal ? roles.length : representatives.length;

    return Obx(() => ProfileSelectionScaffold(
          title: isPersonal
              ? '¿Con qué perfil desea ingresar?'
              : '¿A quién desea representar?',
          subtitle: isPersonal
              ? 'Tiene ${roles.length} perfiles disponibles en ${global.institution.institucion}.'
              : 'Tiene ${representatives.length} perfiles activos en esta institución.',
          canContinue: controller.selectedIndex.value >= 0 && profileCount > 0,
          onContinue: () => controller.continueSelection(
            rememberProfile: controller.rememberProfile.value,
          ),
          onExit: () async {
            final canGoBack = isPersonal
                ? (global.accessType.datosPersonal?.length ?? 0) > 1 ||
                    (global.institution.tiposAccesos.length > 1) ||
                    (global.institutions?.length ?? 0) > 1
                : global.institution.tiposAccesos.length > 1 ||
                    (global.institutions?.length ?? 0) > 1;
            if (canGoBack) {
              Get.back();
            } else {
              await global.logout();
            }
          },
          rememberProfile: controller.rememberProfile.value,
          onRememberProfileChanged: (value) =>
              controller.rememberProfile.value = value,
          helperText:
              'Puede cambiar de perfil en cualquier momento desde su avatar, sin volver a iniciar sesión.',
          options: isPersonal
              ? List.generate(roles.length, (index) {
                  final role = roles[index];
                  return GestureDetector(
                    onTap: () => controller.selectCard(index),
                    child: CardRepresentateWidget(
                      names: role.rol,
                      course:
                          '${global.institution.institucion} · ${global.periodSelected.periodo}',
                      alias: role.rol.isEmpty ? 'P' : role.rol[0].toUpperCase(),
                      isInitial: true,
                      profileSelection: true,
                      isSelected: controller.selectedIndex.value == index,
                    ),
                  );
                })
              : List.generate(representatives.length, (index) {
                  final representative = representatives[index];
                  return GestureDetector(
                    onTap: () => controller.selectCard(index),
                    child: CardRepresentateWidget(
                      names: representative.estudiante,
                      course:
                          '${representative.curso ?? ''} · ${representative.periodo}',
                      urlImage: representative.foto?.thumbnail,
                      alias: representative.estudiante.isEmpty
                          ? 'E'
                          : representative.estudiante[0].toUpperCase(),
                      isInitial: true,
                      profileSelection: true,
                      isSelected: controller.selectedIndex.value == index,
                    ),
                  );
                }),
        ));
  }
}
