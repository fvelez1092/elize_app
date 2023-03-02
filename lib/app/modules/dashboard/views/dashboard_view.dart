import 'package:elize_app/app/modules/room-class/views/room_class_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:elize_app/app/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:elize_app/app/modules/home/views/home_view.dart';
import 'package:elize_app/app/modules/widgets/my_app_bar_widget.dart';

class DashboardView extends StatelessWidget {
  final DashboardController controller = Get.put(DashboardController());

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
          MyAppBar(),
          Expanded(
            child: Container(
              // color: Colors.blue.shade100,
              padding: const EdgeInsets.symmetric(horizontal:20.0),
              child: Obx(
                () => IndexedStack(
                  index: controller.selectedIndex.value,
                  // alignment: Alignment.bottomCenter,
                  children: [
                    HomeView(),
                    RoomClassView(),
                    Text("xd"),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Obx(() => BottomNavigationBar(
            items: const <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: 'Página 1',
              ),
              BottomNavigationBarItem(
                // icon: ,
                // icon from png
                // icon: Image.asset(
                //   'assets/images/aula.png',
                //   width: 30,
                //   height: 30,
                // ),
                icon: Icon(Icons.school),

                label: 'Página 2',
              ),
              BottomNavigationBarItem(
                backgroundColor: Colors.red,
                activeIcon: Icon(Icons.person),
                icon: Icon(Icons.person),
                label: 'Página 3',
              ),
            ],
            currentIndex: controller.selectedIndex.value,
            onTap: controller.onItemTapped,
          )),
    );
  }
}
