import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/personal/widgets/text_skeleton_animated_widget.dart';
import 'package:elize/app/modules/representative/room_class_dashboard/controllers/room_class_dashboard_controller.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletons/skeletons.dart';

import '../controllers/room_class_home_controller.dart';

class RoomClassHomeView extends GetView<RoomClassHomeController> {
  const RoomClassHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final DashboardRoomClassController dashboardController = Get.find();
    final styleTitle = TextStyle(
        fontSize: Get.height < 750 ? 12 : 14, fontWeight: FontWeight.w700, color: Get.theme.colorScheme.primary);
    final styleTitle2 = TextStyle(
        fontSize: Get.height < 750 ? 12 : 14,
        fontWeight: FontWeight.w700,
        color: Get.theme.colorScheme.primaryContainer);
    final styleSubTitle = TextStyle(
        fontSize: Get.height < 750 ? 10 : 12, fontWeight: FontWeight.w400, color: Get.theme.colorScheme.onPrimary);
    final styleSubTitle2 = TextStyle(
        fontSize: Get.height < 750 ? 10 : 12, fontWeight: FontWeight.w400, color: Get.theme.colorScheme.onSecondary);
    return RefreshIndicator(
      onRefresh: controller.fetchResume,
      child: Obx(
        () => BodyWidget(
          children: [
            ContainerSectionWidget(
              file: Get.find<DashboardRoomClassController>().classRoom.fotoClase,
              children: [
                Text(
                  'Información de la clase',
                  style: styleTitle,
                ),
                SizedBox(height: Get.height < 750 ? 5 : 7),
                Skeleton(
                  isLoading: controller.isLoading.value,
                  skeleton: Container(
                    width: Get.width * 0.4,
                    height: Get.height < 750 ? 12 : 14,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    controller.resume?.detalleClase.clase ?? "",
                    style: styleTitle2.copyWith(
                        color: Get.find<DashboardRoomClassController>().classRoom.fotoClase != null
                            ? Get.theme.colorScheme.surface
                            : Get.theme.colorScheme.primaryContainer),
                  ),
                ),
                SizedBox(height: Get.height < 750 ? 5 : 7),
                Skeleton(
                  isLoading: controller.isLoading.value,
                  skeleton: Container(
                    width: Get.width * 0.4,
                    height: Get.height < 750 ? 10 : 12,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    controller.resume?.detalleClase.docente ?? "",
                    style: styleSubTitle.copyWith(
                        color: Get.find<DashboardRoomClassController>().classRoom.fotoClase != null
                            ? Get.theme.colorScheme.surface
                            : Get.theme.colorScheme.onPrimary),
                  ),
                ),
                if (dashboardController.classRoom.descripcionClase != null) SizedBox(height: Get.height < 750 ? 5 : 7),
                if (dashboardController.classRoom.descripcionClase != null &&
                    dashboardController.classRoom.descripcionClase!.isNotEmpty)
                  Skeleton(
                    isLoading: controller.isLoading.value,
                    skeleton: Container(
                      width: Get.width * 0.4,
                      height: Get.height < 750 ? 10 : 12,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      dashboardController.classRoom.descripcionClase ?? "",
                      style: styleSubTitle2.copyWith(
                        color: Get.theme.colorScheme.surface.withOpacity(0.7),
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
            ),
            SizedBox(height: GlobalMemory.to.padding.right),
            ContainerSectionWidget(
              children: [
                Text(
                  'Información del estudiante',
                  style: styleTitle,
                ),
                SizedBox(height: Get.height < 750 ? 5 : 7),
                Skeleton(
                  isLoading: controller.isLoading.value,
                  skeleton: Container(
                    width: Get.width * 0.4,
                    height: Get.height < 750 ? 12 : 14,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    controller.resume?.detalleClase.estudiante ?? "",
                    style: styleTitle2,
                  ),
                ),
                SizedBox(height: Get.height < 750 ? 5 : 7),
                Skeleton(
                  isLoading: controller.isLoading.value,
                  skeleton: Container(
                    width: Get.width * 0.4,
                    height: Get.height < 750 ? 10 : 12,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    controller.resume?.detalleClase.cursoParalelo ?? "",
                    style: styleSubTitle,
                  ),
                ),
              ],
            ),
            SizedBox(height: GlobalMemory.to.padding.right),
            ContainerSectionWidget(
              children: [
                Text(
                  'Resumen de mis tareas',
                  style: styleTitle,
                ),
                SizedBox(height: Get.height < 750 ? 5 : 7),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Tareas activas",
                      style: styleSubTitle,
                    ),
                    TextSkeletonAnimatedWidet(
                      width: 30,
                      // height: 25,
                      isLoading: controller.isLoading.value,
                      value: controller.isLoading.value && controller.resume == null
                          ? ""
                          : controller.resume!.tareas.activas.toString(),
                      style: styleTitle2.copyWith(color: ColorsApp.success),
                    ),
                  ],
                ),
                SizedBox(height: Get.height < 750 ? 5 : 7),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Tareas que finalizan hoy",
                      style: styleSubTitle,
                    ),
                    TextSkeletonAnimatedWidet(
                      width: 30,
                      // height: 25,
                      isLoading: controller.isLoading.value,
                      value: controller.isLoading.value && controller.resume == null
                          ? ""
                          : controller.resume!.tareas.finalizanHoy.toString(),

                      style: styleTitle2.copyWith(color: ColorsApp.danger),
                    ),
                  ],
                ),
                SizedBox(height: Get.height < 750 ? 5 : 7),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Tareas con retraso de entrega",
                      style: styleSubTitle,
                    ),
                    TextSkeletonAnimatedWidet(
                      width: 30,
                      // height: 25,
                      isLoading: controller.isLoading.value,
                      value: controller.isLoading.value && controller.resume == null
                          ? ""
                          : controller.resume!.tareas.retraso.toString(),
                      style: styleTitle2.copyWith(color: ColorsApp.danger),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: GlobalMemory.to.padding.right),
            ContainerSectionWidget(
              padding: const EdgeInsets.all(0),
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Resumen de mis actividades',
                        style: styleTitle,
                      ),
                      SizedBox(height: Get.height < 750 ? 5 : 7),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Actividades activas",
                            style: styleSubTitle,
                          ),
                          TextSkeletonAnimatedWidet(
                            width: 30,
                            // height: 25,
                            isLoading: controller.isLoading.value,
                            value: controller.isLoading.value && controller.resume == null
                                ? ""
                                : controller.resume!.actividades.activas.toString(),
                            style: styleTitle2.copyWith(color: ColorsApp.success),
                          ),
                        ],
                      ),
                      SizedBox(height: Get.height < 750 ? 5 : 7),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Actividades que finalizan hoy",
                            style: styleSubTitle,
                          ),
                          TextSkeletonAnimatedWidet(
                            width: 30,
                            // height: 25,
                            isLoading: controller.isLoading.value,
                            value: controller.isLoading.value && controller.resume == null
                                ? ""
                                : controller.resume!.actividades.finalizanHoy.toString(),
                            style: styleTitle2.copyWith(color: ColorsApp.danger),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: Get.height < 750 ? 5 : 10),
                Divider(
                  height: 0.5,
                  color: Get.theme.colorScheme.onSecondary,
                  thickness: 0.5,
                ),
                SizedBox(height: Get.height < 750 ? 5 : 10),
                ContainerSectionWidget(padding: const EdgeInsets.all(0), children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Actividades con retraso de entrega",
                              style: styleSubTitle,
                            ),
                            TextSkeletonAnimatedWidet(
                              width: 30,
                              // height: 25,
                              isLoading: controller.isLoading.value,
                              value: controller.isLoading.value && controller.resume == null
                                  ? ""
                                  : controller.resume!.actividades.retraso.toString(),
                              style: styleTitle2.copyWith(color: ColorsApp.danger),
                            ),
                          ],
                        ),
                        SizedBox(height: Get.height < 750 ? 5 : 7),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Actividades que debes corregir",
                              style: styleSubTitle,
                            ),
                            TextSkeletonAnimatedWidet(
                              width: 30,
                              // height: 25,
                              isLoading: controller.isLoading.value,
                              value: controller.isLoading.value && controller.resume == null
                                  ? ""
                                  : controller.resume!.actividades.correcciones.toString(),
                              style: styleTitle2.copyWith(color: Get.theme.colorScheme.primary.withOpacity(0.8)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ])
              ],
            ),
            SizedBox(height: GlobalMemory.to.padding.right),
          ],
        ),
      ),
    );
  }

  // Text circleNumber(String number, TextStyle styleTitle2) {
  //   return
  //       //  CircleAvatar(
  //       //   backgroundColor: Get.theme.colorScheme.background,
  //       //   radius: 12,
  //       //   child:
  //       Text(
  //     number,
  //     style: styleTitle2,
  //   );
  //   // );
  // }
}
