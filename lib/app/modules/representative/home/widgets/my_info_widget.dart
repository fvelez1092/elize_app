import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:elize/app/modules/representative/home/controllers/home_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/enabled_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
// import 'package:skeletons/skeletons.dart';
// import encrypt

class MyInfoWidget extends StatelessWidget {
  const MyInfoWidget({
    super.key,
    required this.loadingTotal,
  });

  final RxBool loadingTotal;
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(50),
            child: CircleAvatar(
                backgroundColor: Colors.transparent,
                radius: Get.height < 750 ? 25 : 27,
                child: Obx(
                  () {
                    // Verificar si hay foto del representante seleccionado
                    final rutaFoto = dashboardController.representativeSelected?.rutaFoto;
                    final bool hasFoto = rutaFoto != null && rutaFoto.isNotEmpty;
                    
                    return ConnectionSubscriptionController.to.status.value ==
                                ConnecctionStatus.online && hasFoto
                        ? FadeInImage.assetNetwork(
                            fadeInCurve: Curves.easeIn,
                            placeholder: "assets/images/icon-elize-sinfondo.png",
                            fit: BoxFit.cover,
                            image: "${ApiConfig.filesUrl}/$rutaFoto",
                            height: Get.height < 750 ? 50 : 54,
                            width: Get.height < 750 ? 50 : 54,
                            imageErrorBuilder: (context, error, stackTrace) {
                              // Si falla al cargar la imagen, mostrar logo de Elize
                              return Image.asset(
                                "assets/images/icon-elize-sinfondo.png",
                                fit: BoxFit.contain,
                              );
                            },
                          )
                        : Image.asset(
                            "assets/images/icon-elize-sinfondo.png",
                            fit: BoxFit.contain,
                          );
                  }
                )),
          ),
          const SizedBox(
            width: 10,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                    dashboardController.representativeSelected?.estudiante ??
                        "Mi nombre de profe",
                    style: TextStyle(
                        fontSize: Get.height < 750 ? 12 : 15,
                        color: Get.theme.colorScheme.onPrimary,
                        fontWeight: FontWeight.w900)),
                const SizedBox(
                  height: 5,
                ),
                Text(
                  // "${dashboardController.representativeSelected!.curso} - ${dashboardController.representativeSelected!.paralelo} [${dashboardController.representativeSelected!.seccion}]",
                  dashboardController.representativeSelected?.cursoParalelo ??
                      "Curso",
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
            // si en los modulos tengo el modulo con id 27
            SizedBox(
              height: Get.height < 750 ? 10 : 15,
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
          color: Get.theme.colorScheme.surface. withValues(alpha: 0.5),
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
          // e,
          dashboardController.representativeSelected?.periodo ?? "2024---",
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
    HomeController controller = Get.find();
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        !GlobalMemory.to.isStudent
            ? Flexible(
                flex: 2,
                child: EnableWidget(
                  absorber: !dashboardController.modules.modulos
                      .any((element) => element.id == 27),
                  child: GestureDetector(
                    onTap: () => Get.toNamed(Routes.collecting),
                    child: Container(
                      color: Colors.transparent,
                      child: Obx(
                        () => subItem(
                          icon: Icons.account_balance_wallet_outlined,
                          text: controller.totalDeuda.value == 0
                              ? "Sin"
                              : "Deuda",
                          value: controller.totalDeuda.value == 0
                              ? "deuda"
                              : "\$${controller.totalDeuda.value.toStringAsFixed(2)}",
                        ),
                      ),
                    ),
                  ),
                ),
              )
            : Flexible(
                flex: 2,
                child: GestureDetector(
                  onTap: () => dashboardController.onItemTappedDrawer(
                      dashboardController.modules.modulos
                          .firstWhere((element) =>
                              // url de tareas
                              element.url == "mis_comunicaciones")),
                  child: Container(
                    color: Colors.transparent,
                    child: Obx(
                      () => subItem(
                        icon: Icons.local_post_office_outlined,
                        text: "Comunicaciones jeje para test",
                        value:
                            controller.dontReadComunications.length.toString(),
                      ),
                    ),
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
        Flexible(
          flex: 2,
          child: GestureDetector(
            onTap: () {
              // ir a tareas
              dashboardController.onItemTappedDrawer(
                  dashboardController.modules.modulos.firstWhere((element) =>
                      // url de tareas
                      element.url == "mis_tareas"));
            },
            child: Container(
              margin: const EdgeInsets.only(left: 10),
              color: Colors.transparent,
              child: Obx(
                () => subItem(
                  icon: Icons.school_outlined,
                  text: controller.totalTareas.value == 0 ? "Sin" : "Tareas",
                  value: controller.totalTareas.value == 0
                      ? "tareas"
                      : controller.totalTareas.value.toString(),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget subItem(
      {required String text, required IconData icon, required String value}) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        // SizedBox(
        //   width: 10,
        // ),
        Container(
          // width: double.infinity,
          padding: EdgeInsets.all(Get.height < 750 ? 7 : 12),
          // color: Get.theme.colorScheme.surface. withValues(alpha: 0.5),
          decoration: BoxDecoration(
            color: Get.theme.colorScheme.surface. withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Icon(
            // icon papel
            icon,
            color: Get.theme.colorScheme.surface,
            size: Get.height < 750 ? 20 : 25,
          ),
        ),
        const SizedBox(
          width: 10,
        ),
        Expanded(
          // color: Colors.red,
          // width: 100,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // loadingTotal.value
              //     ? SkeletonLine(
              //         style: SkeletonLineStyle(
              //           width: 40,
              //           height: Get.height < 750 ? 12 : 15,
              //           borderRadius: BorderRadius.circular(5),
              //         ),
              //       )
              //     :
              Skeletonizer(
                enabled: loadingTotal.value,
                child: Text(
                  text,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: TextStyle(
                    color: Get.theme.colorScheme.surface,
                    fontWeight: FontWeight.w500,
                    fontSize: Get.height < 750 ? 12 : 15,
                  ),
                ),
              ),
              const SizedBox(
                height: 3,
              ),
              // loadingTotal.value
              //     ? SkeletonLine(
              //         style: SkeletonLineStyle(
              //           width: 30,
              //           height: Get.height < 750 ? 12 : 15,
              //           borderRadius: BorderRadius.circular(5),
              //         ),
              //       )
              //     :
              Skeletonizer(
                enabled: loadingTotal.value,
                child: Text(
                  value,
                  style: TextStyle(
                    color: Get.theme.colorScheme.surface,
                    fontWeight: value == "tareas" || value == "deuda"
                        ? FontWeight.normal
                        : FontWeight.w700,
                    fontSize: Get.height < 750 ? 12 : 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
