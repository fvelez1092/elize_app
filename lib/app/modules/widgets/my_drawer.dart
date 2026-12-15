import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:elize/app/modules/global/dashboard/controllers/dashboard_controller.dart';
import 'package:elize/app/modules/utils/modules/modules_representative.dart';
import 'package:elize/app/modules/utils/modules/modules_personal.dart';
import 'package:elize/app/modules/utils/modules/modules_student.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/logo_widget.dart';
import 'package:elize/app/modules/widgets/elize_surface.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:elize/app/themes/elize_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyDrawer extends StatelessWidget {
  MyDrawer({super.key});

  final DashboardController dc = Get.find();
  final heightAnimatedContainer = false.obs;

  bool get isPersonal => GlobalMemory.to.isPersonal;
  bool get isStudent => GlobalMemory.to.isStudent;

  final filesUrl = ApiConfig.filesUrl;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    heightAnimatedContainer.value = false;

    return SafeArea(
      child: Drawer(
        width: Get.width * 0.73,
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(15),
            bottomRight: Radius.circular(15),
          ),
        ),
        child: ElizeGlass(
          blur: true,
          highContrast: true,
          radius: 22,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 12),
                child: Column(children: [
                  ElizeGlass(
                    blur: true,
                    highContrast: true,
                    radius: 17,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    child: SizedBox(
                      height: 48,
                      width: double.infinity,
                      child: Obx(() {
                        final logo = GlobalMemory.to.isPersonal
                            ? dashboardController.modules.logoPeriodo
                            : dashboardController
                                .representativeSelected?.logoPeriodo;
                        final connected =
                            ConnectionSubscriptionController.to.status.value ==
                                ConnecctionStatus.online;
                        if (!connected || logo?.path == null) {
                          return const LogoWidget(width: 112, height: 30);
                        }
                        return Image.network(
                          '$filesUrl/${logo!.path}',
                          width: double.infinity,
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) =>
                              const LogoWidget(width: 112, height: 30),
                        );
                      }),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    dashboardController.modules.institucion,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontSize: Get.width > 350 ? 12 : 10,
                      fontWeight: FontWeight.w700,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ]),
              ),
              Divider(
                height: 1,
                thickness: .8,
                indent: 18,
                endIndent: 18,
                color: context.elize.edge.withValues(alpha: .56),
              ),

              // if (!GlobalMemory.to.isPersonal && !GlobalMemory.to.isStudent) ...[
              SizedBox(
                  height: Get.height < 700
                      ? 3.5
                      : Get.height < 750
                          ? 5
                          : 8),
              // const SizedBox(height: 8),

              // const SizedBox(height: 8),
              // if (!GlobalMemory.to.isPersonal)
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: Get.height < 750 ? 12 : 15,
                ),
                child: GestureDetector(
                  onTap: () => Get.toNamed(Routes.profile),
                  child:
                      reprentante(dashboardController.modules.nombresUsuario),
                ),
              ),
              // if (!GlobalMemory.to.isPersonal)
              SizedBox(
                  height: Get.height < 700
                      ? 3.5
                      : Get.height < 750
                          ? 5
                          : 8),
              // if (!GlobalMemory.to.isPersonal)
              Divider(
                height: 1,
                thickness: .8,
                indent: 18,
                endIndent: 18,
                color: context.elize.edge.withValues(alpha: .56),
              ),
              // ],

              Expanded(
                child: ListView(
                  children: <Widget>[
                    SizedBox(
                        height: Get.height < 700
                            ? 3.5
                            : Get.height < 750
                                ? 5
                                : 8),

                    ..._rowOptionModules(),

                    Divider(
                      height: 16,
                      indent: 26,
                      endIndent: 26,
                      color: context.elize.edge.withValues(alpha: .45),
                    ),
                    // SizedBox(height: Get.height < 750 ? 5 : 8),
                    ..._rowOptionMore(),
                    SizedBox(
                        height: Get.height < 700
                            ? 3.5
                            : Get.height < 750
                                ? 5
                                : 8),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
                child: Row(
                  children: [
                    Text(
                      'Elize C.L ',
                      style: TextStyle(
                        color: Get.theme.colorScheme.primary,
                        fontSize: Get.height < 700
                            ? 10
                            : Get.height < 750
                                ? 12
                                : 14,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.left,
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Get.theme.colorScheme.secondaryContainer
                            .withValues(alpha: .48),
                        border: Border.all(
                          color: theme
                              .extension<ElizeSurfaces>()!
                              .edge
                              .withValues(alpha: .35),
                        ),
                      ),
                      child: Text(
                        'versión ${dashboardController.modules.version}',
                        style: TextStyle(
                          color: Get.theme.colorScheme.onSecondaryContainer,
                          fontSize: Get.height < 700
                              ? 10
                              : Get.height < 750
                                  ? 12
                                  : 14,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.left,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _rowOptionModules() => dc.modules.modulos.map((e) {
        final moduleIndex = dc.modules.modulos
            .where((module) => module.menuMovil)
            .toList()
            .indexOf(e);
        final selected = moduleIndex == dc.selectedIndex.value;
        return InkWell(
          onTap: () {
            if (!e.menuMovil) {
              // 33 es id de justificaciones
              if (e.id == 33) {
                Get.toNamed(Routes.justification);
              }
              // 27 es id de justificaciones
              if (e.id == 27) {
                Get.toNamed(Routes.collecting);
              }
              // repositorio institucional
              if (e.id == 19) {
                Get.toNamed(Routes.institutionalRepository);
              }

              // utiles escolares
              if (e.id == 47 || e.id == 49) {
                Get.toNamed(Routes.schoolSupplies);
              }

              // horario de clases
              if (e.id == 26) {
                Get.toNamed(Routes.classSchedule);
              }

              // personal

              return;
            }
            Get.back();
            dc.onItemTappedDrawer(e);
          },
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          child: Container(
              margin: EdgeInsets.only(
                  top: Get.height < 700 ? 3.5 : 5,
                  bottom: Get.height < 700 ? 3.5 : 5,
                  right: 15,
                  left: 15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: selected
                    ? Get.theme.colorScheme.primary.withValues(alpha: .14)
                    : Get.theme
                        .extension<ElizeSurfaces>()!
                        .glass
                        .withValues(alpha: .15),
                border: Border.all(
                  color: selected
                      ? Get.theme.colorScheme.primary.withValues(alpha: .42)
                      : Get.theme
                          .extension<ElizeSurfaces>()!
                          .edge
                          .withValues(alpha: .18),
                ),
              ),
              padding: EdgeInsets.symmetric(
                  horizontal: 12, vertical: selected ? 10 : 8),
              // margin: const EdgeInsets.symmetric(vertical: 3),
              child: _itemRow(
                isSelected: selected,
                icondata: (isPersonal
                        ? myIconsModulesPersonal[e.icono]
                        : isStudent
                            ? myIconsModulesStudent[e.icono]
                            : myIconsModulesRepresentative[e.icono]) ??
                    Icons.help_outline,
                text: e.modulo,
              )),
        );
      }).toList();
  // agregar uno mas al final

  List<Widget> _rowOptionMore() => [
        InkWell(
          onTap: () {
            Get.back();
            dc.onAssistantSelected();
          },
          splashColor: Colors.transparent,
          child: _containerItem(
            _itemRow(
              icondata: Icons.auto_awesome_outlined,
              text: 'Elize IA',
            ),
          ),
        ),
        InkWell(
          onTap: () {
            Get.toNamed(Routes.suggestionMailbox);
          },
          splashColor: Colors.transparent,
          child: _containerItem(
            _itemRow(
              icondata: Icons.inbox,
              text: 'Buzón de sugerencias',
            ),
          ),
        ),
        InkWell(
          onTap: () => Get.toNamed(Routes.termsConditions),
          splashColor: Colors.transparent,
          child: _containerItem(
            _itemRow(
              icondata: Icons.info_outline,
              text: 'Términos y condiciones',
            ),
          ),
        ),
        InkWell(
          onTap: () => Get.toNamed(Routes.changeRegisters),
          splashColor: Colors.transparent,
          child: _containerItem(
            _itemRow(
              icondata: Icons.code,
              text: 'Registro de cambios',
            ),
          ),
        ),
        Divider(
          height: 16,
          indent: 26,
          endIndent: 26,
          color:
              Get.theme.extension<ElizeSurfaces>()!.edge.withValues(alpha: .45),
        ),
        InkWell(
            onTap: () async {
              logout();
            },
            child: Container(
              // color: Colors.blue,
              padding: EdgeInsets.symmetric(
                  horizontal: 28, vertical: Get.height < 700 ? 9 : 10),
              margin: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: Get.theme.colorScheme.error.withValues(alpha: .10),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Get.theme.colorScheme.error.withValues(alpha: .2),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.logout,
                    color: Get.theme.colorScheme.error,
                    size: Get.height < 700
                        ? 19
                        : Get.height < 750
                            ? 21
                            : 24,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Cerrar sesión',
                      style: TextStyle(
                          fontSize: Get.height < 700
                              ? 10
                              : Get.height < 750
                                  ? 12
                                  : 14,
                          color: Get.theme.colorScheme.error,
                          fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
            )),
      ];

  Widget reprentante(String name) => ElizeGlass(
        blur: true,
        highContrast: true,
        radius: 16,
        padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Obx(() {
              final photo = dashboardController.modules.fotoPerfil;
              final hasPhoto = photo?.path.isNotEmpty ?? false;
              final connected =
                  ConnectionSubscriptionController.to.status.value ==
                      ConnecctionStatus.online;
              final initial = name.trim().isEmpty
                  ? 'E'
                  : name.trim().substring(0, 1).toUpperCase();
              final fallback = CircleAvatar(
                radius: 16,
                backgroundColor: Get.theme.colorScheme.primary,
                foregroundColor: Get.theme.colorScheme.onPrimary,
                child: Text(initial,
                    style: const TextStyle(fontWeight: FontWeight.w700)),
              );

              if (!connected || !hasPhoto) return fallback;
              return ClipOval(
                child: Image.network(
                  '$filesUrl/${photo!.path}',
                  width: 32,
                  height: 32,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => fallback,
                ),
              );
            }),
            const SizedBox(width: 5),
            Expanded(
              child: Text(
                name,
                // "alejandro maximiliano zambrano zambrano",
                style: TextStyle(
                  color: Get.theme.colorScheme.onPrimary,
                  fontSize: Get.width > 375
                      ? 14
                      : Get.width > 350
                          ? 12
                          : 10,
                  fontWeight: FontWeight.w700,
                  overflow: TextOverflow.ellipsis,
                ),
                // maxLines: 1,
                softWrap: false,
              ),
            ),
          ],
        ),
      );

  Container _containerItem(Widget child) => Container(
        // color: Colors.red,
        margin: EdgeInsets.symmetric(
            horizontal: 15, vertical: Get.height < 700 ? 3.5 : 5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Get.theme
              .extension<ElizeSurfaces>()!
              .glass
              .withValues(alpha: .18),
          border: Border.all(
            color: Get.theme
                .extension<ElizeSurfaces>()!
                .edge
                .withValues(alpha: .2),
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        // margin: const EdgeInsets.symmetric(vertical: 3),
        child: child,
      );

  Row _itemRow(
          {required IconData icondata,
          required String text,
          bool isSelected = false}) =>
      Row(
        children: [
          Icon(
            icondata,
            color: isSelected
                ? Get.theme.colorScheme.primary
                : Get.theme.colorScheme.onPrimary,
            size: Get.height < 700
                ? 19
                : Get.height < 750
                    ? 21
                    : 24,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                  fontSize: Get.height < 700
                      ? 11
                      : Get.height < 750
                          ? 12
                          : 14,
                  color: isSelected
                      ? Get.theme.colorScheme.primary
                      : Get.theme.colorScheme.onPrimary,
                  fontWeight: FontWeight.w500),
            ),
          ),
        ],
      );

  // Widget _animatedContainerRepresentatives() {
  //   return Obx(
  //     () => AnimatedContainer(
  //       duration: const Duration(milliseconds: 200),
  //       curve: Curves.easeInOut,
  //       height: heightAnimatedContainer.value ? 200 : 0,
  //       // width: 100,
  //       // color: Colors.red,
  //       child: ListView.builder(
  //           itemCount: dashboardController.representativesActives.length,
  //           itemBuilder: (context, index) {
  //             return GestureDetector(
  //               onTap: () {
  //                 dc.onTapCardChangeRepresentative(index);
  //               },
  //               child: CardRepresentateWidget(
  //                 names: dashboardController
  //                     .representativesActives[index].estudiante,
  //                 course:
  //                     dashboardController.representativesActives[index].curso,
  //                 urlImage: dashboardController
  //                     .representativesActives[index].rutaFoto,
  //                 paralelo: dashboardController
  //                     .representativesActives[index].paralelo,
  //                 modality:
  //                     "[${dashboardController.representativesActives[index].seccion}]",
  //                 isSelected: GlobalMemory.to.representativeSelected == index
  //               ),
  //             );
  //           }),
  //     ),
  //   );
  // }
}
