import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/modules/utils/const_personal.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/tikect_rounded_widget.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletons/skeletons.dart';
// import encrypt

class MyInfoPersonalWidget extends StatelessWidget {
  const MyInfoPersonalWidget({
    super.key,
    required this.loadingTotal,
    this.totalComunications,
    required this.totalActivities,
    required this.selectedPartial,
  });

  final bool loadingTotal;
  final int? totalComunications;
  final int totalActivities;
  final RxString selectedPartial;

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          CircleAvatar(
              backgroundColor: Colors.transparent,
              radius: Get.height < 750 ? 25 : 30,
              child: Obx(
                () => ConnectionSubscriptionController.to.status.value == ConnecctionStatus.online
                    ? Image.network(
                        "$filesUrl/${GlobalMemory.to.periodSelected.logoPeriodo!.path}",
                        fit: BoxFit.contain,
                      )
                    : Image.asset(
                        "assets/images/boy_1.png",
                        width: Get.height < 750 ? 50 : 60,
                        height: Get.height < 750 ? 50 : 60,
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
                Text(GlobalMemory.to.institution.nombresUsuario,
                    style: TextStyle(
                        fontSize: Get.height < 750 ? 12 : 15,
                        color: Get.theme.colorScheme.onPrimary,
                        fontWeight: FontWeight.w900)),
                const SizedBox(
                  height: 5,
                ),
                Text(
                  GlobalMemory.to.rol.rol,
                  style: TextStyle(
                      fontSize: Get.height < 750 ? 11 : 14,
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
      // Container(
      //   decoration: BoxDecoration(
      //     color: Get.theme.colorScheme.primary,
      //     borderRadius: BorderRadius.circular(borderRadius),
      //   ),
      //   padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      //   child: Column(
      //     crossAxisAlignment: CrossAxisAlignment.start,
      //     children: [
      //       dropDownPeriod(),
      //       SizedBox(
      //         height: Get.height < 750 ? 10 : 15,
      //       ),
      //       buttons(),
      //     ],
      //   ),
      // ),
      TicketRoundedWidget(
        backgroundColor: Get.theme.colorScheme.surface,
        margin: const EdgeInsets.symmetric(
          horizontal: 15,
        ),
        width: double.infinity,
        // child: Text(
        text: GlobalMemory.to.periodSelected.periodo,
        //   style: TextStyle(
        //     color: Get.theme.colorScheme.onPrimary,
        //     fontWeight: FontWeight.bold,
        //     fontSize: Get.height < 750 ? 12 : 14,
        //   ),
        // ),
        style: TextStyle(
          color: Get.theme.colorScheme.onPrimary,
          fontWeight: FontWeight.bold,
          fontSize: Get.height < 750 ? 12 : 14,
        ),
      ),
      SizedBox(
        height: Get.height < 750 ? 10 : 15,
      ),
      Obx(
        () => Text(
          selectedPartial.value,
          style: TextStyle(
            color: Get.theme.colorScheme.primaryContainer,
            fontWeight: FontWeight.bold,
            fontSize: Get.height < 750 ? 12 : 14,
          ),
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
        height: Get.height < 750 ? 40 : 45,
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
          GlobalMemory.to.periodSelected.periodo,
          style: TextStyle(
            color: Get.theme.colorScheme.surface,
            fontWeight: FontWeight.w500,
            fontSize: Get.height < 750 ? 12 : 14,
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
    // HomeController controller = Get.find();
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () => dashboardController.onItemTappedDrawer(dashboardController.modules.modulos.firstWhere(
              (element) =>
                  // url de tareas
                  element.id == idComunications,
            )),
            child: Container(
              color: Colors.transparent,
              child: subItem(
                  icon: Icons.account_balance_wallet_outlined,
                  text:
                      //  controller.totalDeuda.value == 0 ? "Sin" : "Deuda",
                      "Comunicaciones",
                  value:
                      // controller.totalDeuda.value == 0 ? "deuda" : "\$${controller.totalDeuda.value.toStringAsFixed(2)}",
                      totalComunications?.toString() ?? "0"),
            ),
          ),
        ),
        SizedBox(
          // width: 10,
          height: Get.height < 750 ? 30 : 35,
          child: VerticalDivider(
            color: Get.theme.colorScheme.surface,
            width: 5,
            thickness: 1,
          ),
        ),
        Expanded(
          child: GestureDetector(
            onTap: () {
              // ir a tareas
              dashboardController.onItemTappedDrawer(dashboardController.modules.modulos.firstWhere(
                (element) =>
                    // url de tareas
                    element.id == idClassroom,
              ));
            },
            child: Container(
              color: Colors.transparent,
              margin: const EdgeInsets.only(left: 10),
              child: subItem(
                  icon: Icons.school_outlined,
                  text:
                      //  controller.totalTareas.value == 0 ? "Sin" : "Tareas",
                      "Actividades",
                  value:
                      // controller.totalTareas.value == 0 ? "tareas" : controller.totalTareas.value.toString(),
                      totalActivities.toString()),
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
          padding: EdgeInsets.all(Get.height < 750 ? 7 : 12),
          // color: Get.theme.colorScheme.surface.withOpacity(0.5),
          decoration: BoxDecoration(
            color: Get.theme.colorScheme.surface.withOpacity(0.5),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Icon(
            // icon papel
            icon,
            color: Get.theme.colorScheme.surface,
            size: Get.height < 750 ? 20 : 25,
          ),
        ),

        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                loadingTotal
                    ? SkeletonLine(
                        style: SkeletonLineStyle(
                          width: 40,
                          height: Get.height < 750 ? 12 : 15,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      )
                    : Text(
                        text,
                        style: TextStyle(
                          color: Get.theme.colorScheme.surface,
                          fontWeight: FontWeight.w500,
                          fontSize: Get.height < 750 ? 12 : 15,
                        ),
                        // softWrap: true,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                const SizedBox(
                  height: 3,
                ),
                loadingTotal
                    ? SkeletonLine(
                        style: SkeletonLineStyle(
                          width: 30,
                          height: Get.height < 750 ? 12 : 15,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      )
                    : Text(
                        value,
                        style: TextStyle(
                          color: Get.theme.colorScheme.surface,
                          fontWeight: value == "tareas" || value == "deuda" ? FontWeight.normal : FontWeight.w700,
                          fontSize: Get.height < 750 ? 12 : 14,
                        ),
                      ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
