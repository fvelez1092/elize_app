import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:elize/app/modules/global/dashboard/controllers/dashboard_controller.dart';
import 'package:elize/app/modules/utils/modules/modules_representative.dart';
import 'package:elize/app/modules/utils/modules/modules_personal.dart';
import 'package:elize/app/modules/utils/modules/modules_student.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/logo_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class MyDrawer extends StatelessWidget {
  MyDrawer({super.key});

  final DashboardController dc = Get.find();
  final heightAnimatedContainer = false.obs;

  bool get isPersonal=> GlobalMemory.to.isPersonal;
  bool get isStudent => GlobalMemory.to.isStudent;

  final filesUrl = ApiConfig.filesUrl;

  @override
  Widget build(BuildContext context) {
    heightAnimatedContainer.value = false;

    return SafeArea(
      child: Drawer(
        width: Get.width * 0.73,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(15),
            bottomRight: Radius.circular(15),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 15),
            // if (!GlobalMemory.to.isPersonal)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Obx(() =>
                  ConnectionSubscriptionController.to.status.value ==
                              ConnecctionStatus.online &&
                          (GlobalMemory.to.isPersonal
                              ? dashboardController.modules.logoPeriodo != null
                              : dashboardController
                                      .representativeSelected!.logoPeriodo !=
                                  null)
                      ? Image.network(
                          GlobalMemory.to.isPersonal
                              ? "filesUrl/${dashboardController.modules.logoPeriodo!.path}"
                              : "filesUrl/${dashboardController.representativeSelected!.logoPeriodo!.path}",
                          width: double.infinity,
                          height: Get.height * 0.08,
                          fit: BoxFit.contain,
                          alignment: Alignment.center,
                          // cacheHeight: 20 ,
                        )
                      : const LogoWidget()),
            ),
            const SizedBox(height: 10),
            Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: Get.height < 750 ? 12 : 15),
              child: Text(dashboardController.modules.institucion,
                  // "unidad educativa san fransisco de sales de rocafuerte fiscomisional y misional salesiano, 2023",
                  style: TextStyle(
                      fontSize: Get.width > 350 ? 12 : 10,
                      fontWeight: FontWeight.w600,
                      color: Get.theme.colorScheme.onPrimary),
                  textAlign: TextAlign.center),
            ),
            const SizedBox(height: 10),
            const Divider(
              height: 1,
              thickness: 1,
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
                child: reprentante(dashboardController.modules.nombresUsuario),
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
            const Divider(
              height: 1,
              thickness: 1,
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

                  const Divider(),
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
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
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
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Get.theme.colorScheme.inverseSurface,
                    ),
                    child: Text(
                      'versión ${dashboardController.modules.version}',
                      style: TextStyle(
                        color: ColorsApp.success,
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
    );
  }

  List<Widget> _rowOptionModules() => dc.modules.modulos
      .map(
        (e) => InkWell(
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
          highlightColor: dc.modules.modulos
                      .where((e) => e.menuMovil)
                      .toList()
                      .indexOf(e) ==
                  dc.selectedIndex.value
              ? Colors.transparent
              : null,
          child: Container(
              margin: EdgeInsets.only(
                  top: Get.height < 700 ? 3.5 : 5,
                  bottom: Get.height < 700 ? 3.5 : 5,
                  right: 15,
                  left: 15),
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(20),
                    bottomRight: Radius.circular(20)),
                color: dc.modules.modulos
                            .where((e) => e.menuMovil)
                            .toList()
                            .indexOf(e) ==
                        dc.selectedIndex.value
                    ? Get.theme.colorScheme.inverseSurface
                    : Colors.transparent,
              ),
              padding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical:
                      dc.modules.modulos.indexOf(e) == dc.selectedIndex.value
                          ? 10
                          : 6),
              // margin: const EdgeInsets.symmetric(vertical: 3),
              child: _itemRow(
                isSelected: dc.modules.modulos
                        .where((e) => e.menuMovil)
                        .toList()
                        .indexOf(e) ==
                    dc.selectedIndex.value,
                icondata: (isPersonal
                        ? myIconsModulesPersonal[e.icono]
                        : isStudent
                            ? myIconsModulesStudent[e.icono]
                            : myIconsModulesRepresentative[e.icono]) ??
                    Icons.help_outline,
                text: e.modulo,
              )),
        ),
      )
      .toList();
  // agregar uno mas al final

  List<Widget> _rowOptionMore() => [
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
        const Divider(),
        InkWell(
            onTap: () async {
              logout();
            },
            child: Container(
              // color: Colors.blue,
              padding: EdgeInsets.symmetric(
                  horizontal: 28, vertical: Get.height < 700 ? 9 : 10),
              child: Row(
                children: [
                  Icon(
                    Icons.logout,
                    color: ColorsApp.red,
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
                          color: ColorsApp.red,
                          fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
            )),
      ];

  Container reprentante(String name) => Container(
        padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
        // margin: const EdgeInsets.symmetric(vertical: 3),
        decoration: BoxDecoration(
          color: Get.theme.colorScheme.inverseSurface,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(50),
              child: Obx(() {
                // Verificar si hay foto de perfil válida
                final fotoPerfil = dashboardController.modules.fotoPerfil;
                final bool hasFoto =
                    fotoPerfil?.path != null && fotoPerfil!.path.isNotEmpty;

                return ConnectionSubscriptionController.to.status.value ==
                            ConnecctionStatus.online &&
                        hasFoto
                    ? Image.network(
                        "filesUrl/${fotoPerfil.path}",
                        width: 30,
                        height: 30,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          // Si falla al cargar la imagen, mostrar logo de Elize
                          return Image.asset(
                            "assets/images/icon-elize-sinfondo.png",
                            width: 30,
                            height: 30,
                            fit: BoxFit.contain,
                          );
                        },
                      )
                    : Image.asset(
                        "assets/images/icon-elize-sinfondo.png",
                        width: 30,
                        height: 30,
                        fit: BoxFit.contain,
                      );
              }),
            ),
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
