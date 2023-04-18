import 'package:elize/app/modules/utils/modules.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/modules/widgets/my_drawer.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:elize/app/modules/dashboard/controllers/dashboard_controller.dart';

class DashboardView extends StatelessWidget {
  final DashboardController controller = Get.put(DashboardController());

  DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Get.theme.colorScheme.background,
      appBar:  PreferredSize(
        preferredSize: Size.fromHeight(50 + MediaQuery.of(context).padding.top),

        child: const MyAppBar(),
      ),
      body: Column(
        children: [
          // simulate safeArea
          // Container(
          //   height: MediaQuery.of(context).padding.top,
          //   color: Get.theme.colorScheme.surface,
          // ),
          // const MyAppBar(),
          Expanded(
            child: Obx(
              //for repaint page of item bottom navigation bar selected
              () => IndexedStack(
                index: controller.selectedIndex.value,
                children: [
                  ...controller.modules.modulos // call all my modules
                      .map((e) =>
                          myModules[e.icono] ?? const Text('no hay widget'))
                      .toList()
                      .cast<Widget>(),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          items: controller.modules.modulos
              .map(
                (e) => BottomNavigationBarItem(
                  icon: Icon(myIconsModules[e.icono],
                      size: 30, color: ColorsApp.botonIcons),
                  label: "a",
                  backgroundColor: Get.theme.colorScheme.surface,
                  activeIcon: Icon(myIconsModules[e.icono],
                      size: 30, color: Get.theme.colorScheme.primary),
                ),
              )
              .toList()
              .cast<BottomNavigationBarItem>(),
          currentIndex: controller.selectedIndex.value,
          onTap: controller.onItemTapped,
          elevation: 0,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          type: BottomNavigationBarType.fixed,
          useLegacyColorScheme: true,
        ),
      ),
      drawer: MyDrawer(),
    );
  }
}
