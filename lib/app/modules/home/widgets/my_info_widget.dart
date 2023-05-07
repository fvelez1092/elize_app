import 'package:elize/app/data/helper.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/my_button_widget.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import encrypt

class MyInfoWidget extends StatelessWidget {
  const MyInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ContainerSectionWidget(children: [
      Center(
        child: CircleAvatar(
            backgroundColor: Colors.transparent,
            radius: Get.width > 375 ? 45 : 40,
            child: Obx(
              () => ConnectionSubscriptionController.to.status.value ==
                      ConnecctionStatus.online
                  ? Image.network(
                      "$filesUrl/${dashboardController.representativeSelected.rutaFoto}",

                      // width: 50,
                      // height: 50,
                      fit: BoxFit.contain,
                      // color: Get.theme.colorScheme.onSurface,
                    )
                  : Image.asset(
                      "assets/images/boy 1.png",
                      width: 80,
                      height: 80,
                      fit: BoxFit.contain,
                      // color: Get.theme.colorScheme.onSurface,
                    ),
            )),
      ),
      const SizedBox(
        height: 10,
      ),
      Container(
        decoration: BoxDecoration(
          color: Get.theme.colorScheme.background,
          borderRadius: BorderRadius.circular(10),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 41, vertical: 26),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Estudiante:",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Get.theme.colorScheme.primary,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            row(dashboardController.representativeSelected.estudiante,
                Icons.person),
            const SizedBox(
              height: 10,
            ),
            Text(
              "Curso:",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Get.theme.colorScheme.primary,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            row(dashboardController.representativeSelected.curso, Icons.school),
            const SizedBox(
              height: 10,
            ),
            Text(
              "Periodo lectivo:",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Get.theme.colorScheme.primary,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            row(dashboardController.representativeSelected.periodo,
                Icons.calendar_today),
          ],
        ),
      ),
      const SizedBox(
        height: 10,
      ),
      buttons()
    ]);
  }

  Row buttons() {
    return Row(
      children: [
        Expanded(
          child: MyButtonWidget(
            onPressed: () {
              if (dashboardController.modules.modulos.contains(
                  dashboardController.modules.modulos
                      .firstWhere((element) => element.id == 22))) {
                dashboardController.onItemTapped(dashboardController
                    .modules.modulos
                    .indexOf(dashboardController.modules.modulos
                        .firstWhere((element) => element.id == 22)));
              }
            },
            text: "Aula de clases",
            icon: Icon(
              Icons.school,
              color: Get.theme.colorScheme.surface,
              size: Get.width < 370 ? 15 : 17,
            ),
            fontSize: Get.width < 370 ? 11 : 13,
            height: 35,
          ),
        ),
        const SizedBox(
          width: 9,
        ),
        Expanded(
          child: MyButtonWidget(
            onPressed: () {
              if (dashboardController.modules.modulos.contains(
                  dashboardController.modules.modulos
                      .firstWhere((element) => element.id == 18))) {
                dashboardController.onItemTapped(dashboardController
                    .modules.modulos
                    .indexOf(dashboardController.modules.modulos
                        .firstWhere((element) => element.id == 18)));
              }
            },
            text: "Calificaciones",
            icon: Icon(
              // icon papel
              Icons.article,
              color: Get.theme.colorScheme.surface,
              size: Get.width < 370 ? 15 : 17,
            ),
            fontSize: Get.width < 370 ? 11 : 13,
            height: 35,
          ),
        ),
      ],
    );
  }

  Container row(String text, IconData iconData) {
    return Container(
      padding: const EdgeInsets.only(bottom: 3),
      decoration: BoxDecoration(
        // color: Get.theme.colorScheme.background,
        // borderRadius: BorderRadius.circular(10),
        border: Border(
          bottom: BorderSide(
            color: Get.theme.colorScheme.onSurface,
            width: 1,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            iconData,
            color: Get.theme.colorScheme.onPrimary,
            size: 17,
          ),
          const SizedBox(
            width: 5,
          ),
          Expanded(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xff969696),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
