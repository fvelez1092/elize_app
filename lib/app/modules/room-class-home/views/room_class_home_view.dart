import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/room_class_dashboard/controllers/room_class_dashboard_controller.dart';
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
        fontSize: GlobalMemory.to.height < 750 ? 12 : 14,
        fontWeight: FontWeight.w700,
        color: Get.theme.colorScheme.primary);
    final styleTitle2 = TextStyle(
        fontSize: GlobalMemory.to.height < 750 ? 12 : 14,
        fontWeight: FontWeight.w700,
        color: Get.theme.colorScheme.primaryContainer);
    final styleSubTitle = TextStyle(
        fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
        fontWeight: FontWeight.w400,
        color: Get.theme.colorScheme.onPrimary);
    final styleSubTitle2 = TextStyle(
        fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
        fontWeight: FontWeight.w400,
        color: Get.theme.colorScheme.onSecondary);
    return RefreshIndicator(
      onRefresh: controller.fetchResume,
      child: Obx(
        () => BodyWidget(
          children: [
            ContainerSectionWidget(
              children: [
                Text(
                  'Información de la clase',
                  style: styleTitle,
                ),
                SizedBox(height: GlobalMemory.to.height < 750 ? 10 : 15),
                Skeleton(
                  isLoading: controller.isLoading.value,
                  skeleton: Container(
                    width: GlobalMemory.to.width * 0.4,
                    height: GlobalMemory.to.height < 750 ? 12 : 14,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    controller.resume?.detalleClase.clase ?? "",
                    style: styleTitle2,
                  ),
                ),
                SizedBox(height: GlobalMemory.to.height < 750 ? 5 : 7),
                Skeleton(
                  isLoading: controller.isLoading.value,
                  skeleton: Container(
                    width: GlobalMemory.to.width * 0.4,
                    height: GlobalMemory.to.height < 750 ? 10 : 12,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    controller.resume?.detalleClase.docente ?? "",
                    style: styleSubTitle,
                  ),
                ),
                if (dashboardController.classRoom.descripcionClase != null)
                  SizedBox(height: GlobalMemory.to.height < 750 ? 5 : 7),
                if (dashboardController.classRoom.descripcionClase != null)
                  Skeleton(
                    isLoading: controller.isLoading.value,
                    skeleton: Container(
                      width: GlobalMemory.to.width * 0.4,
                      height: GlobalMemory.to.height < 750 ? 10 : 12,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      dashboardController.classRoom.descripcionClase,
                      style: styleSubTitle2,
                    ),
                  ),
              ],
            ),
            SizedBox(
              height: GlobalMemory.to.height < 750 ? 10 : 15,
            ),
            ContainerSectionWidget(
              children: [
                Text(
                  'Información del estudiante',
                  style: styleTitle,
                ),
                SizedBox(height: GlobalMemory.to.height < 750 ? 10 : 15),
                Skeleton(
                  isLoading: controller.isLoading.value,
                  skeleton: Container(
                    width: GlobalMemory.to.width * 0.4,
                    height: GlobalMemory.to.height < 750 ? 12 : 14,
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
                SizedBox(height: GlobalMemory.to.height < 750 ? 5 : 7),
                Skeleton(
                  isLoading: controller.isLoading.value,
                  skeleton: Container(
                    width: GlobalMemory.to.width * 0.4,
                    height: GlobalMemory.to.height < 750 ? 10 : 12,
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
            SizedBox(
              height: GlobalMemory.to.height < 750 ? 10 : 15,
            ),
            ContainerSectionWidget(
              children: [
                Text(
                  'Resumen de mis tareas',
                  style: styleTitle,
                ),
                SizedBox(height: GlobalMemory.to.height < 750 ? 10 : 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Tareas activas",
                      style: styleSubTitle,
                    ),
                    Skeleton(
                      isLoading: controller.isLoading.value,
                      skeleton: CircleAvatar(
                        backgroundColor: Colors.grey[300],
                        radius: 12,
                      ),
                      child: circleNumber(
                        controller.isLoading.value && controller.resume == null
                            ? ""
                            : controller.resume!.tareas.activas.toString(),
                        styleTitle2.copyWith(color: ColorsApp.success),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: GlobalMemory.to.height < 750 ? 10 : 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Tareas que finalizan hoy",
                      style: styleSubTitle,
                    ),
                    Skeleton(
                      isLoading: controller.isLoading.value,
                      skeleton: CircleAvatar(
                        backgroundColor: Colors.grey[300],
                        radius: 12,
                      ),
                      child: circleNumber(
                          controller.isLoading.value && controller.resume == null
                              ? ""
                              : controller.resume!.tareas.finalizanHoy.toString(),
                          styleTitle2.copyWith(color: ColorsApp.danger)),
                    ),
                  ],
                ),
                SizedBox(height: GlobalMemory.to.height < 750 ? 10 : 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Tareas con retraso de entrega",
                      style: styleSubTitle,
                    ),
                    Skeleton(
                      isLoading: controller.isLoading.value,
                      skeleton: CircleAvatar(
                        backgroundColor: Colors.grey[300],
                        radius: 12,
                      ),
                      child: circleNumber(
                          controller.isLoading.value && controller.resume == null
                              ? ""
                              : controller.resume!.tareas.retraso.toString(),
                          styleTitle2.copyWith(color: ColorsApp.danger)),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(
              height: GlobalMemory.to.height < 750 ? 10 : 15,
            ),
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
                      SizedBox(height: GlobalMemory.to.height < 750 ? 10 : 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Actividades activas",
                            style: styleSubTitle,
                          ),
                          Skeleton(
                            isLoading: controller.isLoading.value,
                            skeleton: CircleAvatar(
                              backgroundColor: Colors.grey[300],
                              radius: 12,
                            ),
                            child: circleNumber(
                                controller.isLoading.value && controller.resume == null
                                    ? ""
                                    : controller.resume!.actividades.activas.toString(),
                                styleTitle2.copyWith(color: ColorsApp.success)),
                          ),
                        ],
                      ),
                      SizedBox(height: GlobalMemory.to.height < 750 ? 10 : 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Actividades que finalizan hoy",
                            style: styleSubTitle,
                          ),
                          Skeleton(
                            isLoading: controller.isLoading.value,
                            skeleton: CircleAvatar(
                              backgroundColor: Colors.grey[300],
                              radius: 12,
                            ),
                            child: circleNumber(
                                controller.isLoading.value && controller.resume == null
                                    ? ""
                                    : controller.resume!.actividades.finalizanHoy.toString(),
                                styleTitle2.copyWith(color: ColorsApp.danger)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: GlobalMemory.to.height < 750 ? 5 : 10),
                Divider(
                  height: 0.5,
                  color: Get.theme.colorScheme.onSecondary,
                  thickness: 0.5,
                ),
                SizedBox(height: GlobalMemory.to.height < 750 ? 5 : 10),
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
                            Skeleton(
                              isLoading: controller.isLoading.value,
                              skeleton: CircleAvatar(
                                backgroundColor: Colors.grey[300],
                                radius: 12,
                              ),
                              child: circleNumber(
                                  controller.isLoading.value && controller.resume == null
                                      ? ""
                                      : controller.resume!.actividades.retraso.toString(),
                                  // "150",
                                  styleTitle2.copyWith(color: ColorsApp.danger)),
                            ),
                          ],
                        ),
                        SizedBox(height: GlobalMemory.to.height < 750 ? 10 : 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Actividades que debes corregir",
                              style: styleSubTitle,
                            ),
                            Skeleton(
                              isLoading: controller.isLoading.value,
                              skeleton: CircleAvatar(
                                backgroundColor: Colors.grey[300],
                                radius: 12,
                              ),
                              child: circleNumber(
                                  controller.isLoading.value && controller.resume == null
                                      ? ""
                                      : controller.resume!.actividades.correcciones.toString(),
                                  styleTitle2.copyWith(color: Get.theme.colorScheme.primary.withOpacity(0.8))),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ])
              ],
            ),
            SizedBox(
              height: GlobalMemory.to.height < 750 ? 10 : 15,
            ),
          ],
        ),
      ),
    );
  }

  CircleAvatar circleNumber(String number, TextStyle styleTitle2) {
    return CircleAvatar(
      backgroundColor: Get.theme.colorScheme.background,
      radius: 12,
      child: Text(
        number,
        style: styleTitle2,
      ),
    );
  }
}
