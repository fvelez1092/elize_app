import 'package:elize_app/app/modules/utils/modules.dart';
import 'package:elize_app/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize_app/app/modules/widgets/my_drawer.dart';
import 'package:elize_app/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:elize_app/app/modules/dashboard/controllers/dashboard_controller.dart';

class DashboardView extends StatelessWidget {
  final DashboardController controller = Get.put(DashboardController());

  DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: MyAppBar(),
      //   // centerTitle: true,
      //   backgroundColor: Get.theme.colorScheme.surface,
      //   elevation: 0,
      // ),
      backgroundColor: Get.theme.colorScheme.background,
      body: Column(
        children: [
          SizedBox(
            // calculate the height of the status bar
            height: MediaQuery.of(context).padding.top,
          ),
          const MyAppBar(),
          Expanded(
            child: Container(
              // color: Colors.blue.shade100,
              // padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Obx(
                () => IndexedStack(
                  index: controller.selectedIndex.value,
                  // alignment: Alignment.bottomCenter,
                  children: [
                    // const HomeView(),
                    // const RoomClassView(),
                    // ElevatedButton(
                    //     onPressed: () {
                    //       controller.logOut();
                    //     },
                    //     child: const Text('deslogearse')),
                    ...controller.modules.modulos
                        .map((e) =>
                            myModules[e.icono] ?? const Text('no hay widget'))
                        .toList()
                        .cast<Widget>(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      drawer: MyDrawer(),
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
          // backgroundColor: Get.theme.colorScheme.primary,
          // selectedItemColor: Get.theme.colorScheme.secondary,
          // unselectedItemColor: Get.theme.colorScheme.primary,
          elevation: 0,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          type: BottomNavigationBarType.fixed,
          useLegacyColorScheme: true,
        ),
      ),
    );
  }
}
