import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/my_button_widget.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import encrypt

class MyInfoWidget extends StatelessWidget {
  const MyInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          CircleAvatar(
              backgroundColor: Colors.transparent,
              radius: GlobalMemory.to.height < 850 ? 30 : 35,
              child: Obx(
                () => ConnectionSubscriptionController.to.status.value ==
                        ConnecctionStatus.online
                    ? Image.network(
                        "$filesUrl/${dashboardController.representativeSelected.rutaFoto}",
                        fit: BoxFit.contain,
                      )
                    : Image.asset(
                        "assets/images/boy 1.png",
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
                        fontSize: GlobalMemory.to.height < 850 ? 12 : 14,
                        color: Get.theme.colorScheme.onPrimary,
                        fontWeight: FontWeight.w900)),
                const SizedBox(
                  height: 5,
                ),
                Text(
                  "${dashboardController.representativeSelected.curso} - ${dashboardController.representativeSelected.paralelo}",
                  style: TextStyle(
                      fontSize: 12,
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
          borderRadius: BorderRadius.circular(15),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            dropDownPeriod(),
            const SizedBox(
              height: 10,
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
      height: GlobalMemory.to.height < 850 ? 40 : 45,
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: DropdownButtonHideUnderline(
        child: DropdownButton(
          isExpanded: true,
          value: dashboardController.periodSelected.value,
          onChanged: (value) {
            dashboardController.periodSelected.value = value as String;
          },
          items: dashboardController.periodos.map((e) {
            return DropdownMenuItem(
              value: dashboardController.periodos.indexOf(e).toString(),
              child: Text(
                e,
                style: TextStyle(
                  color: Get.theme.colorScheme.onPrimary,
                  fontWeight: FontWeight.w500,
                  fontSize: GlobalMemory.to.height < 850 ? 12 : 14,
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget buttons() {
    return Container(
      // color: Colors.blue,
      padding:  EdgeInsets.symmetric(horizontal: GlobalMemory.to.height < 850 ? 20 : 30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
          // SizedBox(
          //   width: 10,
          // ),
          CircleAvatar(
            // padding: const EdgeInsets.all(7),
            backgroundColor: Get.theme.colorScheme.surface.withOpacity(0.5),
            // decoration: BoxDecoration(
            //   color: Get.theme.colorScheme.surface.withOpacity(0.5),
            //   borderRadius: BorderRadius.circular(25),
            // ),
            child: Icon(
              // icon papel
              Icons.location_searching_outlined,
              color: Get.theme.colorScheme.surface,
              size: GlobalMemory.to.height < 850 ? 20 : 22,
            ),
          ),
          const SizedBox(
            width: 10,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Deuda",
                style: TextStyle(
                  color: Get.theme.colorScheme.surface,
                  fontWeight: FontWeight.w500,
                  fontSize: GlobalMemory.to.height < 850 ? 12 : 14,
                ),
              ),
              const SizedBox(
                height: 3,
              ),
              Text(
                "\$150,30",
                style: TextStyle(
                  color: Get.theme.colorScheme.surface,
                  fontWeight: FontWeight.w700,
                  fontSize: GlobalMemory.to.height < 850 ? 12 : 14,
                ),
              ),
            ],
          ),
            ],
          ),
          // SizedBox(
          //   // width: 10,
          //   height: GlobalMemory.to.height < 850 ? 30 : 35,
          //   child: VerticalDivider(
          //     color: Get.theme.colorScheme.surface,
          //     // width: 1,
          //     // thickness: 1,
          //   ),
          // ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
          CircleAvatar(
            // padding: const EdgeInsets.all(7),
            backgroundColor: Get.theme.colorScheme.surface.withOpacity(0.5),
            // decoration: BoxDecoration(
            //   color: Get.theme.colorScheme.surface.withOpacity(0.5),
            //   borderRadius: BorderRadius.circular(25),
            // ),
            child: Icon(
              // icon papel
              Icons.article_outlined,
              color: Get.theme.colorScheme.surface,
              size: GlobalMemory.to.height < 850 ? 20 : 22,
            ),
          ),
          const SizedBox(
            width: 10,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Tareas",
                style: TextStyle(
                  color: Get.theme.colorScheme.surface,
                  fontWeight: FontWeight.w500,
                  fontSize: GlobalMemory.to.height < 850 ? 12 : 14,
                ),
              ),
              const SizedBox(
                height: 3,
              ),
              Text(
                "5",
                style: TextStyle(
                  color: Get.theme.colorScheme.surface,
                  fontWeight: FontWeight.w700,
                  fontSize: GlobalMemory.to.height < 850 ? 12 : 14,
                ),
              ),
            ],
          ),
            ],
          ),
        ],
      ),
    );
  }
}
