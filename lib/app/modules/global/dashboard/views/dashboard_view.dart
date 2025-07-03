import 'dart:io';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/modules_response_model.dart';
import 'package:elize/app/modules/global/dashboard/controllers/dashboard_controller.dart';
import 'package:elize/app/modules/global/dashboard/widgets/speed_dial_personal_widget.dart';
import 'package:elize/app/modules/personal/home-personal/controllers/home_personal_controller.dart';
import 'package:elize/app/modules/personal/personal-comunication/controllers/personal_comunication_controller.dart';
import 'package:elize/app/modules/utils/modules.dart';
import 'package:elize/app/modules/utils/modules_personal.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/modules/widgets/my_drawer.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:upgrader/upgrader.dart';

class DashboardView extends StatelessWidget {
  final DashboardController controller = Get.put(DashboardController());

  DashboardView({super.key});

  Module get moduleSelected => controller.modulesMain
      .firstWhere((element) => controller.idModuleSelected.value == element.id);
  bool get isComunicationPersonal =>
      moduleSelected.nombreModulo == "comunicacion_personal";

  // si estoy en el módulo de comunicaciones del representante (verifica por nombreModulo)
  bool get isCommunicationRepresentativeByName =>
      moduleSelected.nombreModulo == "local_post_office";

  // si estoy en el módulo de comunicaciones del representante (verifica por modulo)
  bool get isCommunicationRepresentativeByModule =>
      moduleSelected.modulo == "Mis comunicaciones";

  // Getter principal para determinar si estamos en la vista de comunicaciones del representante
  bool get isCommunicationRepresentative {
    // Debug prints para ver qué valores tienen los módulos
    // print('DEBUG - ${GlobalMemory.to.}');

    bool byName = isCommunicationRepresentativeByName;
    bool byModule = isCommunicationRepresentativeByModule;
    bool result = byName || byModule;

    return result;
  }

  bool get isPrincipal => moduleSelected.modulo.toLowerCase() == "principal";

  // muestra o nmo el boton de crear comunicacion
  // bool get showCreateComunicationRepresentative =>
  @override
  Widget build(BuildContext context) {
    return UpgradeAlert(
      dialogStyle: Platform.isIOS
          ? UpgradeDialogStyle.cupertino
          : UpgradeDialogStyle.material,
      showIgnore: false,
      showLater: false,
      upgrader: Upgrader(
        durationUntilAlertAgain: const Duration(minutes: 10),
      ),
      navigatorKey: Get.key,
      key: const Key('upgrade_alert'),
      child: Scaffold(
          backgroundColor: Get.theme.colorScheme.inverseSurface,
          body: SafeArea(
            child: Column(
              children: [
                // simulate safeArea
                // SizedBox(
                //   height: MediaQuery.of(context).padding.top,
                //   // color: Get.theme.colorScheme.surface,
                // ),
                GlobalMemory.to.isPersonal
                    ? Obx(
                        () => MyAppBarWidget(
                          showChangeRepresentative: true,
                          partials: controller.idModuleSelected.value == 1 ||
                                  controller.idModuleSelected.value == 7
                              ? null
                              : Get.find<HomePersonalController>()
                                      .isLoadingDP
                                      .value
                                  ? []
                                  : Get.find<HomePersonalController>()
                                      .dataPartial
                                      ?.parciales,
                        ),
                      )
                    : MyAppBarWidget(
                        showChangeRepresentative: !GlobalMemory.to.isStudent,
                      ),
                //  SizedBox(height: Get.height < 750 ? 7 : 10),
                Expanded(
                  child: Obx(
                    //for repaint page of item bottom navigation bar selected
                    () => IndexedStack(
                      index: controller.selectedIndex.value,
                      children: [
                        ...controller.modulesMain // call all my modules
                            .map((e) => GlobalMemory.to.isPersonal
                                ? myModulesPersonal[e.icono] ??
                                    const Center(child: Text('no hay widget'))
                                : myModules[e.icono] ??
                                    const Center(child: Text('no hay widget')))
                            .toList()
                            .cast<Widget>(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: Obx(
            () => BottomNavigationBar(
              items: controller.modulesMain
                  .map(
                    (e) => BottomNavigationBarItem(
                      icon: Icon(
                        GlobalMemory.to.isPersonal
                            ? myIconsModulesPersonal[e.icono] ?? Icons.error
                            : myIconsModules[e.icono] ?? Icons.error,
                        size: Get.height < 700
                            ? 22
                            : Get.height < 750
                                ? 26
                                : 30,
                        color: Get.theme.colorScheme.onPrimary,
                      ),
                      label: e.modulo,
                      backgroundColor: Get.theme.colorScheme.surface,
                      activeIcon: Icon(
                          GlobalMemory.to.isPersonal
                              ? myIconsModulesPersonal[e.icono] ?? Icons.error
                              : myIconsModules[e.icono] ?? Icons.error,
                          size: Get.height < 700
                              ? 22
                              : Get.height < 750
                                  ? 26
                                  : 30,
                          color: Get.theme.colorScheme.primary),
                    ),
                  )
                  .toList()
                  .cast<BottomNavigationBarItem>(),
              backgroundColor: Get.theme.colorScheme.surface,
              currentIndex: controller.selectedIndex.value,
              onTap: (index) => controller.onItemTappedDrawer(
                controller.modulesMain[index],
              ),
              elevation: 0,
              showSelectedLabels: false,
              showUnselectedLabels: false,
              type: BottomNavigationBarType.fixed,
            ),
          ),
          drawer: MyDrawer(),
          floatingActionButton: GlobalMemory.to.isPersonal
              ? Obx(
                  () => isComunicationPersonal &&
                          moduleSelected.modulosDetalle!.first.actividades.first
                              .privilegios.first.registrar
                      ? SizedBox(
                          width: 51,
                          height: 51,
                          child: FloatingActionButton(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                            backgroundColor: Get.theme.colorScheme.primary,
                            foregroundColor: Get.theme.colorScheme.surface,
                            onPressed: () => Get.toNamed(
                                Routes.personalCreateComunication,
                                arguments:
                                    Get.find<PersonalComunicationController>()
                                        .isPersonal),
                            child: const Icon(Icons.edit_outlined),
                          ),
                        )
                      : GlobalMemory.to.isPersonal &&
                              isPrincipal &&
                              (controller.modulesMain
                                      .firstWhereOrNull(
                                          (element) => element.id == 13)
                                      ?.modulosDetalle!
                                      .isNotEmpty ??
                                  false)
                          ? SpeedDialPersonalWidget(
                              modulosDetalle: controller.modulesMain
                                      .firstWhereOrNull(
                                          (element) => element.id == 13)
                                      ?.modulosDetalle! ??
                                  [],
                            )
                          : const SizedBox.shrink(),
                )
              : Obx(
                  // antes null
                  () => isCommunicationRepresentative &&
                          moduleSelected.modulosDetalle!.first.actividades.first
                              .privilegios.first.registrar
                      ? SizedBox(
                          width: 51,
                          height: 51,
                          child: FloatingActionButton(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                            backgroundColor: Get.theme.colorScheme.primary,
                            foregroundColor: Get.theme.colorScheme.surface,
                            onPressed: () =>
                                Get.toNamed(Routes.createComunication),
                            child: const Icon(Icons.edit_outlined),
                          ),
                        )
                      : const SizedBox.shrink(),
                )

          // Obx(() => isComunicationRepresentative
          //     ? SizedBox(
          //         width: 51,
          //         height: 51,
          //         child: FloatingActionButton(
          //           shape: RoundedRectangleBorder(
          //               borderRadius: BorderRadius.circular(10)),
          //           backgroundColor: Get.theme.colorScheme.primary,
          //           foregroundColor: Get.theme.colorScheme.surface,
          //           onPressed: () => Get.toNamed(
          //             Routes.createComunication,
          //           ),
          //           child: const Icon(Icons.edit_outlined),
          //         ),
          //       )
          //     :
          //      SizedBox.shrink()),
          ),
    );
  }
}
