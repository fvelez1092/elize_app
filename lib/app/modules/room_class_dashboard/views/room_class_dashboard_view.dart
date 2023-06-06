import 'package:elize/app/modules/room_class_dashboard/controllers/room_class_dashboard_controller.dart';
import 'package:elize/app/modules/utils/modules.dart';
import 'package:elize/app/modules/utils/modulesRoomClass.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/modules/widgets/my_drawer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardRoomClassView extends GetView<DashboardRoomClassController> {
  DashboardRoomClassView({super.key});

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
          // const MyAppBarWidget(),
          Expanded(
            child: Obx(
              //for repaint page of item bottom navigation bar selected
              () => IndexedStack(
                index: controller.selectedIndex.value,
                children: [
                  ...controller.modulos // call all my modules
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
          items: controller.modulos
              .map(
                (e) => BottomNavigationBarItem(
                  icon: Icon(
                    myIconsModulesRoomClass[e.icono],
                    size: 30,
                    color: Get.theme.colorScheme.onPrimary,
                  ),
                  label: e.modulo,
                  backgroundColor: Get.theme.colorScheme.surface,
                  activeIcon: Icon(myIconsModulesRoomClass[e.icono],
                      size: 30, color: Get.theme.colorScheme.primary),
                ),
              )
              .toList()
              .cast<BottomNavigationBarItem>(),
          // items: [
          //   BottomNavigationBarItem(
          //     icon: Icon(
          //       myIconsModulesRoomClass["resume"],
          //       size: 30,
          //       color: Get.theme.colorScheme.onPrimary,
          //     ),
          //     label: "resume",
          //     backgroundColor: Get.theme.colorScheme.surface,
          //     activeIcon: Icon(myIconsModulesRoomClass["resume"],
          //         size: 30, color: Get.theme.colorScheme.primary),
          //   ),
          //   BottomNavigationBarItem(
          //     icon: Icon(
          //       myIconsModulesRoomClass["resume"],
          //       size: 30,
          //       color: Get.theme.colorScheme.onPrimary,
          //     ),
          //     label: "resume",
          //     backgroundColor: Get.theme.colorScheme.surface,
          //     activeIcon: Icon(myIconsModulesRoomClass["resume"],
          //         size: 30, color: Get.theme.colorScheme.primary),
          //   ),
          // ],
          currentIndex: controller.selectedIndex.value,
          onTap: controller.onItemTapped,
          elevation: 0,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          // type: BottomNavigationBarType.fixed,
          // useLegacyColorScheme: true,
        ),
      ),

      // drawer: MyDrawer(),
    );
  }
}
