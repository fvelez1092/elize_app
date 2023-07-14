import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/modules/home/controllers/home_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletons/skeletons.dart';
// import encrypt

class MyInfoWidget extends StatelessWidget {
  MyInfoWidget({super.key});

  final homeController = Get.find<HomeController>();
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          CircleAvatar(
              backgroundColor: Colors.transparent,
              radius: GlobalMemory.to.height < 750 ? 30 : 35,
              child: Obx(
                () => ConnectionSubscriptionController.to.status.value == ConnecctionStatus.online
                    ? Image.network(
                        "$filesUrl/${dashboardController.representativeSelected.rutaFoto}",
                        fit: BoxFit.contain,
                      )
                    : Image.asset(
                        "assets/images/boy_1.png",
                        width: 80,
                        height: 80,
                        fit: BoxFit.contain,
                        // color: Get.theme.colorScheme.onSurface,
                      ),
              )),
          const SizedBox(
            width: 10,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(dashboardController.representativeSelected.estudiante,
                    style: TextStyle(
                        fontSize: GlobalMemory.to.height < 750 ? 12 : 15,
                        color: Get.theme.colorScheme.onPrimary,
                        fontWeight: FontWeight.w900)),
                const SizedBox(
                  height: 5,
                ),
                Text(
                  "${dashboardController.representativeSelected.curso} - ${dashboardController.representativeSelected.paralelo} [${dashboardController.representativeSelected.seccion}]]",
                  style: TextStyle(
                      fontSize: GlobalMemory.to.height < 750 ? 11 : 14,
                      color: Get.theme.colorScheme.onSurface,
                      fontWeight: FontWeight.normal),
                ),
              ],
            ),
          )
        ],
      ),
      const SizedBox(
        height: 10,
      ),
      Container(
        decoration: BoxDecoration(
          color: Get.theme.colorScheme.primary,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            dropDownPeriod(),
            SizedBox(
              height: GlobalMemory.to.height < 750 ? 10 : 15,
            ),
            buttons(),
          ],
        ),
      ),
    ]);
  }

  Container dropDownPeriod() {
    return Container(
        decoration: BoxDecoration(
          color: Get.theme.colorScheme.surface.withOpacity(0.5),
          borderRadius: BorderRadius.circular(25),
        ),
        height: GlobalMemory.to.height < 750 ? 40 : 45,
        width: double.infinity,
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child:
            //  DropdownButtonHideUnderline(
            // child: DropdownButton(
            //   isExpanded: true,
            //   value: dashboardController.periodSelected.value,
            //   onChanged: (value) {
            //     dashboardController.periodSelected.value = value as String;
            //   },
            //   icon: Icon(
            //     Icons.arrow_drop_down,
            //     color: Get.theme.colorScheme.onPrimary,
            //     size: 30,
            //   ),
            //   items: dashboardController.periodos.map((e) {
            //     return DropdownMenuItem(
            //       value: dashboardController.periodos.indexOf(e).toString(),
            //       child:
            Text(
          // e,
          dashboardController.representativeSelected.periodo,
          style: TextStyle(
            color: Get.theme.colorScheme.surface,
            fontWeight: FontWeight.w500,
            fontSize: GlobalMemory.to.height < 750 ? 12 : 14,
          ),
        )
        //         ),
        //       );
        //     }).toList(),
        //   ),
        // ),
        );
  }

  Widget buttons() {
    HomeController controller = Get.find();
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        GestureDetector(
          onTap: () => Get.toNamed(Routes.collecting),
          child: Container(
            color: Colors.transparent,
            child: Obx(
              () => subItem(
                icon: Icons.account_balance_wallet_outlined,
                text: controller.totalDeuda.value == 0 ? "Sin" : "Deuda",
                value:
                    controller.totalDeuda.value == 0 ? "deuda" : "\$${controller.totalDeuda.value.toStringAsFixed(2)}",
              ),
            ),
          ),
        ),
        SizedBox(
          // width: 10,
          height: GlobalMemory.to.height < 750 ? 30 : 35,
          child: VerticalDivider(
            color: Get.theme.colorScheme.surface,
            width: 5,
            thickness: 1,
          ),
        ),
        GestureDetector(
          onTap: () {
            // ir a tareas
            dashboardController.onItemTapped(
                dashboardController.modules.modulos.indexOf(dashboardController.modules.modulos.firstWhere((element) =>
                    // url de tareas
                    element.url == "mis_tareas")));
          },
          child: Container(
            color: Colors.transparent,
            child: Obx(
              () => subItem(
                icon: Icons.school_outlined,
                text: controller.totalTareas.value == 0 ? "Sin" : "Tareas",
                value: controller.totalTareas.value == 0 ? "tareas" : controller.totalTareas.value.toString(),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget subItem({required String text, required IconData icon, required String value}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        // SizedBox(
        //   width: 10,
        // ),
        Container(
          padding: EdgeInsets.all(GlobalMemory.to.height < 750 ? 7 : 12),
          // color: Get.theme.colorScheme.surface.withOpacity(0.5),
          decoration: BoxDecoration(
            color: Get.theme.colorScheme.surface.withOpacity(0.5),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Icon(
            // icon papel
            icon,
            color: Get.theme.colorScheme.surface,
            size: GlobalMemory.to.height < 750 ? 20 : 25,
          ),
        ),
        const SizedBox(
          width: 10,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            homeController.loadingTotal.value
                ? SkeletonLine(
                    style: SkeletonLineStyle(
                      width: 40,
                      height: GlobalMemory.to.height < 750 ? 12 : 15,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  )
                : Text(
                    text,
                    style: TextStyle(
                      color: Get.theme.colorScheme.surface,
                      fontWeight: FontWeight.w500,
                      fontSize: GlobalMemory.to.height < 750 ? 12 : 15,
                    ),
                  ),
            const SizedBox(
              height: 3,
            ),
            homeController.loadingTotal.value
                ? SkeletonLine(
                    style: SkeletonLineStyle(
                      width: 30,
                      height: GlobalMemory.to.height < 750 ? 12 : 15,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  )
                : Text(
                    value,
                    style: TextStyle(
                      color: Get.theme.colorScheme.surface,
                      fontWeight: value == "tareas" || value == "deuda" ? FontWeight.normal : FontWeight.w700,
                      fontSize: GlobalMemory.to.height < 750 ? 12 : 14,
                    ),
                  ),
          ],
        ),
      ],
    );
  }
}
