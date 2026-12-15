import 'package:elize/app/modules/widgets/elize_navigation.dart';
import 'package:elize/app/modules/representative/room_class_dashboard/controllers/room_class_dashboard_controller.dart';
import 'package:elize/app/modules/utils/modules_room_class.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/themes/dark_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardRoomClassView extends GetView<DashboardRoomClassController> {
  const DashboardRoomClassView({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        children: [
          // simulate safeArea
          SizedBox(
            height: MediaQuery.of(context).padding.top,
            // color: Get.theme.colorScheme.surface,
          ),
          MyAppBarWidget(
            text: controller.classRoom.asignatura,
            onPressedBack: Get.back,
            showChangeRepresentative: false,
          ),
          Expanded(
            child: Obx(
              //for repaint page of item bottom navigation bar selected
              () => IndexedStack(
                index: controller.selectedIndex.value,
                children: [
                  ...controller.modulos // call all my modules
                      .map((e) => myModulesRoomClass[e.icono] ?? const Text('no hay widget'))
                      .toList()
                      .cast<Widget>(),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Obx(
        () => ElizeFloatingNavigation(child: BottomNavigationBar(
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
                  activeIcon: Icon(myIconsModulesRoomClass[e.icono], size: 30, color: Get.theme.colorScheme.primary),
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
          selectedLabelStyle: TextStyle(
            fontSize: Get.height < 750 ? 11 : 13,
            fontWeight: FontWeight.w700,
            color: Get.theme.colorScheme.primary,
          ),
          // selectedItemColor: Get.theme.colorScheme.primary,
          // fixedColor: Get.theme.colorScheme.primary,
          // selectedItemColor: Get.theme.colorScheme.primary,
          // unselectedItemColor: Get.theme.colorScheme.onPrimary,
          backgroundColor: Colors.transparent,
          unselectedLabelStyle: TextStyle(
            fontSize: Get.height < 750 ? 10.5 : 12.5,
            fontWeight: FontWeight.w800,
            color: ColorsApp.blue,
          ),
          currentIndex: controller.selectedIndex.value,
          onTap: controller.onItemTapped,
          elevation: 0,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,
          // useLegacyColorScheme: true,
        )),
      ),

      // drawer: MyDrawer(),
    );
  }
}
