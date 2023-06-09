import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/providers/user_provider.dart';
import 'package:elize/app/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:elize/app/modules/utils/modules.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';

class MyDrawer extends StatelessWidget {
  MyDrawer({super.key});

  final DashboardController dc = Get.find();
  final heightAnimatedContainer = false.obs;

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
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Obx(
                () => ConnectionSubscriptionController.to.status.value ==
                        ConnecctionStatus.online
                    ? Image.network(
                        "$filesUrl/${dashboardController.representativeSelected.logoPeriodo.path}",
                        width: double.infinity,
                        height: Get.height * 0.08,
                        fit: BoxFit.contain,
                        alignment: Alignment.center,
                        // cacheHeight: 20 ,
                      )
                    : Image.asset(
                        "assets/images/elize_logo.png",
                        // width: double.infinity,
                        // height: 50,
                        fit: BoxFit.contain,
                        // color: Get.theme.colorScheme.onSurface,
                      ),
              ),
            ),
            const SizedBox(height: 5),
            Text(dashboardController.modules.institucion,
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Get.theme.colorScheme.onPrimary),
                textAlign: TextAlign.center),
            const SizedBox(height: 10),
            const Divider(),

            // const SizedBox(height: 8),
            Container(
              // color: Colors.red.shade100,
              padding: const EdgeInsets.only(left: 15),
              height: 35,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Text(
                    "Mi perfil",
                    style: TextStyle(
                        fontSize: Get.width > 375 ? 14 : 12,
                        fontWeight: FontWeight.w600,
                        color: Get.theme.colorScheme.onPrimary),
                  ),
                  IconButton(
                    onPressed: () => Get.toNamed(Routes.profile),
                    icon: Icon(
                      size: 18,
                      Icons.edit,
                      color: Get.theme.colorScheme.onPrimary,
                    ),
                    // constraints: const BoxConstraints(
                    //   minHeight: 10,
                    //   minWidth: 10,
                    // ),
                  )
                ],
              ),
            ),
            // const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 15,
              ),
              child: reprentante(dashboardController.modules.nombresUsuario),
            ),
            const SizedBox(height: 8),
            const Divider(),

            Expanded(
              child: ListView(
                children: <Widget>[
                  const SizedBox(height: 8),
                  // MyTitleBarWidget(
                  //   title: 'Opciones',
                  //   textColor: Get.theme.colorScheme.primary,
                  //   lineColor: ColorsApp.lineDrawer,
                  //   paddingbottom: 8,
                  // ),
                  ..._rowOptionModules(),
                  const SizedBox(height: 8),
                  // MyTitleBarWidget(
                  //   title: 'Más',
                  //   textColor: Get.theme.colorScheme.primary,
                  //   lineColor: ColorsApp.lineDrawer,
                  //   paddingbottom: 8,
                  // ),
                  const Divider(),
                  const SizedBox(height: 8),
                  ..._rowOptionMore(),
                  const SizedBox(height: 8),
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
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: ColorsApp.background,
                    ),
                    child: Text(
                      'versión ${dashboardController.modules.version}',
                      style: const TextStyle(
                        color: ColorsApp.success,
                        fontSize: 13,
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
        (e) => GestureDetector(
          onTap: () {
            dc.onItemTapped(dc.modules.modulos.indexOf(e));
            Get.back();
          },
          child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: dc.modules.modulos.indexOf(e) == dc.selectedIndex.value
                    ? ColorsApp.background
                    : Colors.transparent,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              // margin: const EdgeInsets.symmetric(vertical: 3),
              child: _itemRow(
                isSelected:
                    dc.modules.modulos.indexOf(e) == dc.selectedIndex.value,
                icondata: myIconsModules[e.icono] ?? Icons.help_outline,
                text: e.modulo,
              )),
        ),
      )
      .toList()
    ..add(GestureDetector(
      onTap: () {
        Get.back();
        Get.toNamed(Routes.collecting);
      },
      child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.transparent,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          // margin: const EdgeInsets.symmetric(vertical: 3),
          child: _itemRow(
            isSelected: false,
            icondata:
                myIconsModules[dc.collecting!.icono] ?? Icons.help_outline,
            text: dc.collecting!.modulo,
          )),
    ));
  // agregar uno mas al final

  List<Widget> _rowOptionMore() => [
        GestureDetector(
          onTap: () => Get.toNamed(Routes.suggestionMailbox),
          child: _containerItem(
            _itemRow(
              icondata: Icons.inbox,
              text: 'Buzón de sugerencias',
            ),
          ),
        ),
        GestureDetector(
          onTap: () => Get.toNamed(Routes.termsConditions),
          child: _containerItem(
            _itemRow(
              icondata: Icons.info,
              text: 'Términos y condiciones',
            ),
          ),
        ),
        GestureDetector(
          onTap: () => Get.toNamed(Routes.changeRegisters),
          child: _containerItem(
            _itemRow(
              icondata: Icons.code,
              text: 'Registro de cambios',
            ),
          ),
        ),
        const Divider(),
        GestureDetector(
            onTap: () async {
              await EasyLoading.show(
                dismissOnTap: false,
                status: 'Cerrando sesión ...',
                maskType: EasyLoadingMaskType.black,
              );
              await Get.find<UserProvider>().logout(
                  idpersona: GlobalMemory.to.institution.idpersona,
                  token: dashboardController.modules.token,
                  idinstitucion: GlobalMemory.to.institution.idinstitucion,
                  serie: GlobalMemory.to.userIdDevice!);
              await EasyLoading.dismiss();
              GlobalMemory.to.logout();
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 3),
              child: Row(
                children: const [
                  Icon(Icons.logout, color: ColorsApp.red),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Cerrar sesión',
                      style: TextStyle(
                          color: ColorsApp.red, fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
            )),
      ];

  Container reprentante(String name) => Container(
        padding: EdgeInsets.symmetric(
            vertical: Get.width > 375 ? 5 : 5, horizontal: 10),
        // margin: const EdgeInsets.symmetric(vertical: 3),
        decoration: BoxDecoration(
          color: ColorsApp.background,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Obx(
              () => ConnectionSubscriptionController.to.status.value ==
                      ConnecctionStatus.online
                  ? Image.network(
                      "$filesUrl/${GlobalMemory.to.representative.rutaFoto}",
                      width: 30,
                      height: 30,
                      fit: BoxFit.contain,
                    )
                  : Image.asset(
                      "assets/images/boy 1.png",
                      width: 30,
                      height: 30,
                      fit: BoxFit.contain,
                      // color: Get.theme.colorScheme.onSurface,
                    ),
            ),
            const SizedBox(width: 5),
            Expanded(
              child: Text(
                name,
                // "alejandro maximiliano zambrano zambrano",
                style: TextStyle(
                  color: Get.theme.colorScheme.onPrimary,
                  fontSize: Get.width > 375 ? 14 : 12,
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
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      margin: const EdgeInsets.symmetric(vertical: 3, horizontal: 15),
      child: child);

  Row _itemRow(
          {required IconData icondata,
          required String text,
          bool isSelected = false}) =>
      Row(
        children: [
          Icon(icondata,
              color: isSelected
                  ? Get.theme.colorScheme.primary
                  : Get.theme.colorScheme.onPrimary),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                  color: isSelected
                      ? Get.theme.colorScheme.primary
                      : Get.theme.colorScheme.onPrimary,
                  fontWeight: FontWeight.w700),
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
