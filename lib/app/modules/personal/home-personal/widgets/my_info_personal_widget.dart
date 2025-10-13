import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:elize/app/modules/personal/widgets/period_partial_widget.dart';
import 'package:elize/app/modules/personal/widgets/text_skeleton_animated_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import encrypt

class MyInfoPersonalWidget extends StatelessWidget {
  const MyInfoPersonalWidget({
    super.key,
    required this.loadingTotal,
    this.totalComunications,
    required this.totalActivities,
    required this.selectedPartial,
    required this.loadingActivePartial,
    this.isHome = false,
  });

  final bool loadingTotal;
  final RxBool loadingActivePartial;
  final int? totalComunications;
  final int totalActivities;
  final RxString selectedPartial;
  final bool isHome;

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          CircleAvatar(
              backgroundColor: Colors.transparent,
              radius: Get.height < 750 ? 27 : 31,
              child: Obx(
                () => ConnectionSubscriptionController.to.status.value ==
                            ConnecctionStatus.online &&
                        dashboardController.modules.fotoPerfil != null
                    ? Image.network(
                        "${ApiConfig.filesUrl}/${dashboardController.modules.fotoPerfil!.path}",
                        fit: BoxFit.contain,
                      )
                    : Image.asset(
                        "assets/images/icon-elize-sinfondo.png",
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
                Text("Hola, Bienvenido(a) 👋🏽",
                    style: TextStyle(
                        fontSize: Get.height < 750 ? 14 : 16,
                        color: Get.theme.colorScheme.onPrimary,
                        fontWeight: FontWeight.normal)),
                const SizedBox(
                  height: 5,
                ),
                Text(GlobalMemory.to.institution.nombresUsuario,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        fontSize: Get.height < 750 ? 14 : 16,
                        color: Get.theme.colorScheme.onPrimary,
                        fontWeight: FontWeight.w900)),
                const SizedBox(
                  height: 5,
                ),
                Text(
                  GlobalMemory.to.rol.rol,
                  style: TextStyle(
                      fontSize: Get.height < 750 ? 12 : 14,
                      color: Get.theme.colorScheme.onSurface,
                      fontWeight: FontWeight.normal),
                ),
              ],
            ),
          )
        ],
      ),
      SizedBox(
        height: Get.height < 750 ? 12 : 15,
      ),
      isHome
          ? Container(
              decoration: BoxDecoration(
                color: Get.theme.colorScheme.primary,
                borderRadius: BorderRadius.circular(borderRadius),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  dropDownPeriod(),
                  SizedBox(
                    height: Get.height < 750 ? 10 : 12,
                  ),
                  Obx(() => TextSkeletonAnimatedWidet(
                      width: double.infinity,
                      isLoading: loadingActivePartial.value,
                      value: selectedPartial.value,
                      height: Get.height < 750 ? 15 : 17,
                      style: TextStyle(
                        color: Get.theme.colorScheme.surface,
                        fontWeight: FontWeight.w500,
                        fontSize: Get.height < 750 ? 12 : 14,
                      ))),
                  // si en los modulos tengo el modulo con id 27
                ],
              ),
            )
          : PeriodPartialWidget(
              selectedPartial: selectedPartial,
              isLoading: loadingActivePartial),
    ]);
  }

  Container dropDownPeriod() {
    return Container(
        decoration: BoxDecoration(
          color: Get.theme.colorScheme.surface. withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(25),
        ),
        height: Get.height < 750 ? 35 : 40,
        width: double.infinity,
        alignment: Alignment.center,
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
}
