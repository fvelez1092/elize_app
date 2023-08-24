import 'dart:io';

import 'package:elize/app/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:elize/app/modules/utils/modules.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/modules/widgets/my_drawer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:upgrader/upgrader.dart';

class DashboardView extends StatelessWidget {
  final DashboardController controller = Get.put(DashboardController());

  DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return UpgradeAlert(
      upgrader: Upgrader(
        dialogStyle: Platform.isIOS ? UpgradeDialogStyle.cupertino : UpgradeDialogStyle.material,
        durationUntilAlertAgain: const Duration(minutes: 30),
        showIgnore: false,
      ),
      navigatorKey: Get.key,
      key: const Key('upgrade_alert'),
      child: Scaffold(
        backgroundColor: Get.theme.colorScheme.background,
        body: Column(
          children: [
            // simulate safeArea
            SizedBox(
              height: MediaQuery.of(context).padding.top,
              // color: Get.theme.colorScheme.surface,
            ),
            const MyAppBarWidget(showChangeRepresentative: true),
            //  SizedBox(height: Get.height < 750 ? 7 : 10),
            Expanded(
              child: Obx(
                //for repaint page of item bottom navigation bar selected
                () => IndexedStack(
                  index: controller.selectedIndex.value,
                  children: [
                    ...controller.modules.modulos
                        .where((element) => element.menuMovil) // call all my modules
                        .map((e) => myModules[e.icono] ?? const Text('no hay widget'))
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
                .where((element) => element.menuMovil)
                .map(
                  (e) => BottomNavigationBarItem(
                    icon: Icon(
                      myIconsModules[e.icono],
                      size: 30,
                      color: Get.theme.colorScheme.onPrimary,
                    ),
                    label: e.modulo,
                    backgroundColor: Get.theme.colorScheme.surface,
                    activeIcon: Icon(myIconsModules[e.icono], size: 30, color: Get.theme.colorScheme.primary),
                  ),
                )
                .toList()
                .cast<BottomNavigationBarItem>(),
            backgroundColor: Get.theme.colorScheme.surface,
            currentIndex: controller.selectedIndex.value,
            onTap: controller.onItemTapped,
            elevation: 0,
            showSelectedLabels: false,
            showUnselectedLabels: false,
            type: BottomNavigationBarType.fixed,
          ),
        ),
        drawer: MyDrawer(),
      ),
    );
  }
}
