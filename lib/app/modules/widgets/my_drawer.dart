import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/providers/user_provider.dart';
import 'package:elize/app/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:elize/app/modules/utils/modules.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/card_representate_widget.dart';
import 'package:elize/app/modules/widgets/modal_botton.dart';
import 'package:elize/app/modules/widgets/my_title_bar_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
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
        child: ListView(
          padding: const EdgeInsets.all(15),
          children: <Widget>[
            MyTitleBarWidget(
              title: 'Perfil del representante',
              textColor: Get.theme.colorScheme.primary,
              lineColor: ColorsApp.lineDrawer,
              paddingbottom: 8,
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.transparent,
                    radius: 23,
                    child: Image.network(
                      "$filesUrl/${dashboardController.representativeSelected.rutaFoto}",
                      // width: 50,
                      // height: 50,
                      fit: BoxFit.contain,
                      // color: Get.theme.colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      dashboardController.modules.nombresUsuario,
                      // "Nombre del representante que es largo",
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: ColorsApp.titleDrawer,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.fade,
                      softWrap: false,
                    ),
                  ),
                  const SizedBox(width: 10),
                  IconButton(
                    onPressed: () => Get.toNamed(Routes.PROFILE),
                    icon: Icon(
                      Icons.edit,
                      color: Get.theme.colorScheme.primary,
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 8),
            MyTitleBarWidget(
              title: 'Representados',
              textColor: Get.theme.colorScheme.primary,
              lineColor: ColorsApp.lineDrawer,
              paddingbottom: 8,
              actions: [
                IconButton(
                  onPressed: () => heightAnimatedContainer.value =
                      !heightAnimatedContainer.value,
                  icon: Icon(Icons.keyboard_arrow_down,
                      size: 20, color: Get.theme.colorScheme.onPrimary),
                ),
              ],
            ),
            const SizedBox(height: 8),
            _animatedContainerRepresentatives(),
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
            const Divider(
              color: ColorsApp.lineDrawer,
              height: 1,
              thickness: 1,
            ),
            const SizedBox(height: 8),
            ..._rowOptionMore(),
            const SizedBox(height: 8),
            MyTitleBarWidget(
              title: 'Elize C.L versión ${dashboardController.modules.version}',
              textColor: Get.theme.colorScheme.primary,
              lineColor: ColorsApp.lineDrawer,
              paddingbottom: 8,
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _rowOptionModules() => dc.modules.modulos
      .map((e) => GestureDetector(
            onTap: () {
              dc.onItemTapped(dc.modules.modulos.indexOf(e));
              Get.back();
            },
            child: Container(
                // sombra si esta seleccionado
                // color: dc.modules.modulos.indexOf(e) == dc.selectedIndex.value
                //     ? Get.theme.colorScheme.primary.withOpacity(0.2)
                //     : Colors.transparent,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                margin: const EdgeInsets.symmetric(vertical: 3),
                child: _itemRow(
                  isSelected:
                      dc.modules.modulos.indexOf(e) == dc.selectedIndex.value,
                  icondata: myIconsModules[e.icono] ?? Icons.help_outline,
                  text: e.modulo,
                )),
          ))
      .toList();
  List<Widget> _rowOptionMore() => [
        GestureDetector(
          onTap: () => Get.toNamed(Routes.SUGGESTIONS_MAILBOX),
          child: _containerItem(
            _itemRow(
              icondata: Icons.inbox,
              text: 'Buzón de sugerencias',
            ),
          ),
        ),
        GestureDetector(
          onTap: () => Get.toNamed(Routes.TERMS_CONDITIONS),
          child: _containerItem(
            _itemRow(
              icondata: Icons.info,
              text: 'Términos y condiciones',
            ),
          ),
        ),
        GestureDetector(
          onTap: () => Get.toNamed(Routes.CHANGE_REGISTERS),
          child: _containerItem(
            _itemRow(
              icondata: Icons.code,
              text: 'Registro de cambios',
            ),
          ),
        ),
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
          child: _containerItem(
            _itemRow(
              icondata: Icons.logout,
              text: 'Cerrar sesión',
            ),
          ),
        ),
      ];

  Container _containerItem(Widget child) => Container(
      // color: Colors.red,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      margin: const EdgeInsets.symmetric(vertical: 3),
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
                  : ColorsApp.botonIcons),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                  color: isSelected
                      ? Get.theme.colorScheme.primary
                      : ColorsApp.titleDrawer,
                  fontWeight: FontWeight.w700),
            ),
          ),
          // const Icon(
          //   Icons.arrow_forward_ios_sharp,
          //   size: 16,
          // )
        ],
      );

  Widget _animatedContainerRepresentatives() {
    return Obx(
      () => AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        height: heightAnimatedContainer.value ? 200 : 0,
        // width: 100,
        // color: Colors.red,
        child: ListView.builder(
            itemCount: dashboardController.representativesActives.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  dc.onTapCardChangeRepresentative(index);
                },
                child: CardRepresentateWidget(
                  names: dashboardController
                      .representativesActives[index].estudiante,
                  course:
                      dashboardController.representativesActives[index].curso,
                  urlImage: dashboardController
                      .representativesActives[index].rutaFoto,
                  paralelo: dashboardController
                      .representativesActives[index].paralelo,
                  modality:
                      "[${dashboardController.representativesActives[index].seccion}]",
                ),
              );
            }),
      ),
    );
  }
}
