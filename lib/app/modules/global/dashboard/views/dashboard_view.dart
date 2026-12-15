import 'package:elize/app/modules/widgets/elize_navigation.dart';
import 'dart:io';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/utils/modules/modules_student.dart';
import 'package:elize/app/modules/widgets/chat_widgets/chat_speed_dial_widget.dart';
import 'package:elize/app/data/models/global/modules_response_model.dart';
import 'package:elize/app/modules/global/dashboard/controllers/dashboard_controller.dart';
import 'package:elize/app/modules/global/dashboard/widgets/speed_dial_personal_widget.dart';
import 'package:elize/app/modules/personal/home-personal/controllers/home_personal_controller.dart';
import 'package:elize/app/modules/personal/widgets/period_partial_widget.dart';
import 'package:elize/app/modules/utils/modules/modules_representative.dart';
import 'package:elize/app/modules/utils/modules/modules_personal.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/modules/widgets/my_drawer.dart';
import 'package:elize/app/themes/elize_theme.dart';
import 'package:elize/app/modules/global/elize-assistant/views/elize_assistant_view.dart';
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
  bool get isPersonal => GlobalMemory.to.isPersonal;
  bool get isStudent => GlobalMemory.to.isStudent;

  // muestra o nmo el boton de crear comunicacion
  // bool get showCreateComunicationRepresentative =>
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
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
          backgroundColor: Colors.transparent,
          body: SafeArea(
            top: false,
            child: Column(
              children: [
                Padding(
                  padding:
                      EdgeInsets.only(top: MediaQuery.paddingOf(context).top),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      isPersonal
                          ? Obx(
                              () => MyAppBarWidget(
                                showChangeRepresentative: true,
                                showBanner: false,
                                showMenuButton: false,
                                showModuleTitle: false,
                                partials: controller.idModuleSelected.value ==
                                            1 ||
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
                              showChangeRepresentative:
                                  !GlobalMemory.to.isStudent,
                              showBanner: false,
                              showMenuButton: false,
                              showModuleTitle: false,
                            ),
                      if (isPersonal)
                        Obx(
                          () => controller.selectedIndex.value == 0
                              ? _PersonalWelcomeBanner(dark: dark)
                              : const SizedBox.shrink(),
                        ),
                      if (isPersonal)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(14, 8, 14, 16),
                          child: PeriodPartialWidget(
                            selectedPartial: Get.find<HomePersonalController>()
                                .partialSelectedTexto,
                            isLoading:
                                Get.find<HomePersonalController>().isLoadingDP,
                          ),
                        ),
                    ],
                  ),
                ),
                Expanded(
                  child: Obx(
                    //for repaint page of item bottom navigation bar selected
                    () {
                      final showAssistant = !isPersonal && !isStudent;
                      final assistantIndex = showAssistant
                          ? controller.modulesMain.length ~/ 2
                          : -1;
                      final children = [
                        ...controller.modulesMain // call all my modules
                            .map((e) => isPersonal
                                ? myModulesPersonal[e.icono] ??
                                    const Center(child: Text('no hay widget'))
                                : isStudent
                                    ? myModulesStudent[e.icono] ??
                                        const Center(
                                            child: Text('no hay widget'))
                                    : myModulesRepresentative[e.icono] ??
                                        const Center(
                                            child: Text('no hay widget')))
                            .toList()
                            .cast<Widget>()
                      ];
                      if (showAssistant && children.isNotEmpty) {
                        children.insert(
                            assistantIndex,
                            ElizeAssistantView(
                              onExit: () =>
                                  controller.assistantSelected.value = false,
                            ));
                      }
                      final index =
                          showAssistant && controller.assistantSelected.value
                              ? assistantIndex
                              : controller.selectedIndex.value +
                                  (showAssistant &&
                                          controller.selectedIndex.value >=
                                              assistantIndex
                                      ? 1
                                      : 0);
                      return IndexedStack(index: index, children: children);
                    },
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: Obx(
            () {
              if (controller.assistantSelected.value) {
                return const SizedBox.shrink();
              }
              final destinations = _primaryDestinations();
              final showAssistant = !isPersonal && !isStudent;
              const assistantIndex = 2;
              final moreIndex = destinations.length + (showAssistant ? 1 : 0);
              final selectedModule =
                  controller.modulesMain[controller.selectedIndex.value];
              final selectedDestination = controller.assistantSelected.value
                  ? -1
                  : destinations.indexWhere((destination) =>
                      destination.module.id == selectedModule.id);
              final items = <BottomNavigationBarItem>[];
              for (var index = 0; index < destinations.length; index++) {
                if (showAssistant && index == assistantIndex) {
                  items.add(const BottomNavigationBarItem(
                    icon: _ElizeNavMark(active: false),
                    activeIcon: _ElizeNavMark(active: true),
                    label: 'Elize IA',
                  ));
                }
                final destination = destinations[index];
                items.add(_navigationItem(destination.icon, destination.label));
              }
              if (showAssistant && destinations.length <= assistantIndex) {
                items.insert(
                  assistantIndex.clamp(0, items.length),
                  const BottomNavigationBarItem(
                    icon: _ElizeNavMark(active: false),
                    activeIcon: _ElizeNavMark(active: true),
                    label: 'Elize IA',
                  ),
                );
              }
              items.add(_navigationItem(Icons.grid_view_rounded, 'Más'));
              final selectedNavIndex = controller.assistantSelected.value
                  ? assistantIndex
                  : selectedDestination < 0
                      ? moreIndex
                      : selectedDestination +
                          (showAssistant &&
                                  selectedDestination >= assistantIndex
                              ? 1
                              : 0);
              return Builder(
                  builder: (navigationContext) => ElizeFloatingNavigation(
                          child: SizedBox(
                        height: 72,
                        child: BottomNavigationBar(
                          items: items,
                          backgroundColor: Colors.transparent,
                          currentIndex: selectedNavIndex,
                          onTap: (index) {
                            if (index == moreIndex) {
                              Get.focusScope?.unfocus();
                              Scaffold.of(navigationContext).openDrawer();
                              return;
                            }
                            if (showAssistant && index == assistantIndex) {
                              controller.onAssistantSelected();
                              return;
                            }
                            final destinationIndex =
                                showAssistant && index > assistantIndex
                                    ? index - 1
                                    : index;
                            controller.onItemTappedDrawer(
                                destinations[destinationIndex].module);
                          },
                          elevation: 0,
                          showSelectedLabels: true,
                          showUnselectedLabels: true,
                          type: BottomNavigationBarType.fixed,
                        ),
                      )));
            },
          ),
          drawer: MyDrawer(),
          floatingActionButton: GlobalMemory.to.isPersonal
              ? Obx(
                  () => isComunicationPersonal &&
                          moduleSelected.modulosDetalle!.first.actividades.first
                              .privilegios.first.registrar
                      ? ChatSpeedDialWidget(
                          isPersonal: true,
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
                  () => isCommunicationRepresentative &&
                          !controller.assistantSelected.value &&
                          moduleSelected.modulosDetalle!.first.actividades.first
                              .privilegios.first.registrar &&
                          !GlobalMemory.to
                              .isStudent // ✅ NUEVA CONDICIÓN: Los estudiantes no pueden ver el botón flotante
                      ? ChatSpeedDialWidget(
                          isPersonal: false,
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

  List<_DashboardDestination> _primaryDestinations() {
    final modules = controller.modulesMain;
    Module? byIcon(String icon) =>
        modules.firstWhereOrNull((module) => module.icono == icon);
    Module? byName(List<String> terms) => modules.firstWhereOrNull(
          (module) => terms.any(
            (term) => module.modulo.toLowerCase().contains(term),
          ),
        );

    final home = byIcon('home') ?? byName(['inicio', 'principal']);
    final tasks = byIcon('note_alt') ?? byName(['tarea', 'actividad']);
    final communications =
        byIcon('local_post_office') ?? byIcon('email') ?? byName(['comunic']);

    return [
      if (home != null)
        _DashboardDestination(home, 'Inicio', Icons.home_outlined),
      if (tasks != null)
        _DashboardDestination(tasks, 'Tareas', Icons.checklist_rounded),
      if (communications != null)
        _DashboardDestination(
          communications,
          'Comunicaciones',
          Icons.mail_outline_rounded,
        ),
    ];
  }

  BottomNavigationBarItem _navigationItem(IconData icon, String label) {
    final size = Get.height < 700
        ? 22.0
        : Get.height < 750
            ? 25.0
            : 27.0;
    return BottomNavigationBarItem(
      icon: Icon(icon, size: size),
      activeIcon: Icon(icon, size: size, color: Get.theme.colorScheme.primary),
      label: label,
      backgroundColor: Colors.transparent,
    );
  }
}

class _DashboardDestination {
  const _DashboardDestination(this.module, this.label, this.icon);
  final Module module;
  final String label;
  final IconData icon;
}

class _ElizeNavMark extends StatelessWidget {
  const _ElizeNavMark({required this.active});
  final bool active;

  @override
  Widget build(BuildContext context) => SizedBox(
        width: active ? 42 : 38,
        height: active ? 42 : 38,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Transform.scale(
            scale: 1.42,
            child:
                Image.asset('assets/images/app_logo2.png', fit: BoxFit.cover),
          ),
        ),
      );
}

class _PersonalWelcomeBanner extends StatelessWidget {
  const _PersonalWelcomeBanner({required this.dark});

  final bool dark;

  @override
  Widget build(BuildContext context) {
    final foreground = dark ? ElizePalette.cream : ElizePalette.ink;
    final secondary = dark ? const Color(0xFFD0C8B4) : const Color(0xFF554A32);
    final memory = GlobalMemory.to;

    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 2, 22, 17),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Hola, Bienvenido(a) 👋🏽',
            style: TextStyle(
              color: foreground,
              fontSize: 14,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            memory.institution.nombresUsuario,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: foreground,
              fontSize: 15,
              height: 1.2,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            memory.rol.rol,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: secondary,
              fontSize: 12,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}
