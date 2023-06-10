import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/utils/modules.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/modules/widgets/my_drawer.dart';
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
      body: Column(
        children: [
          // simulate safeArea
          SizedBox(
            height: MediaQuery.of(context).padding.top,
            // color: Get.theme.colorScheme.surface,
          ),
          const MyAppBarWidget(showChangeRepresentative: true),
          //  SizedBox(height: GlobalMemory.to.height < 750 ? 7 : 10),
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
                  icon: Icon(
                    myIconsModules[e.icono],
                    size: 30,
                    color: Get.theme.colorScheme.onPrimary,
                  ),
                  label: e.modulo,
                  backgroundColor: Get.theme.colorScheme.surface,
                  activeIcon: Icon(myIconsModules[e.icono],
                      size: 30, color: Get.theme.colorScheme.primary),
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
    );
  }
}
