import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/personal/personal-comunication/widgets/filter_widget.dart';
import 'package:elize/app/modules/personal/subject-list-personal/controllers/subject_list_personal_controller.dart';
import 'package:elize/app/modules/representative/home/widgets/card_generic_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_tag_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletons/skeletons.dart';

import '../controllers/personal_subject_dashboard_controller.dart';

class PersonalSubjectDashboardView extends GetView<PersonalSubjectDashboardController> {
  const PersonalSubjectDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Get.theme.colorScheme.background,
      body: Column(
        children: [
          // simulate safeArea
          SizedBox(
            height: MediaQuery.of(context).padding.top,
            // color: Get.theme.colorScheme.surface,
          ),
          MyAppBarWidget(
            text: "Aula de ${controller.subject.asignatura ?? "desconosicda"}",
            onPressedBack: Get.back,
            showChangeRepresentative: false,
          ),
          Padding(
            padding: GlobalMemory.to.padding,
            child: Obx(() => Skeleton(
                  isLoading: controller.isLoading.value,
                  skeleton: skeletonMenu(),
                  child: controller.isLoading.value
                      ? const SizedBox(
                          height: 30,
                        )
                      : FilterWidget(
                          items: itemsFilter(),
                        ),
                )),
          ),
          SizedBox(
            height: Get.height < 750 ? 10 : 15,
          ),
          Expanded(
              child: RefreshIndicator(
            onRefresh: () async {
              await controller.getData();
            },
            child: BodyWidget(
              children: [
                cardHeader(),
                SizedBox(
                  height: Get.height < 750 ? 7 : 10,
                ),
                cardGeneral(),
                SizedBox(
                  height: Get.height < 750 ? 7 : 10,
                ),
                cardActivities()
              ],
            ),
          )),
        ],
      ),
      // drawer: MyDrawer(),
    );
  }

  Row skeletonMenu() {
    return Row(
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            color: Get.theme.colorScheme.background,
          ),
          width: 70,
          height: Get.height < 750 ? 12 : 30,
        ),
        const SizedBox(
          width: 15,
        ),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            color: Get.theme.colorScheme.background,
          ),
          width: 110,
          height: Get.height < 750 ? 12 : 30,
        ),
        const SizedBox(
          width: 15,
        ),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            color: Get.theme.colorScheme.background,
          ),
          width: 60,
          height: Get.height < 750 ? 12 : 30,
        ),
      ],
    );
  }

  Column cardActivities() {
    var styleSubTitle = TextStyle(
        fontSize: Get.height < 750 ? 10 : 12, fontWeight: FontWeight.w300, color: Get.theme.colorScheme.onPrimary);
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.only(top: 15, left: 15, bottom: 15, right: 22),
          decoration: BoxDecoration(
            color: Get.theme.colorScheme.surface,
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(borderRadius), topRight: Radius.circular(borderRadius)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Resumen de mis actividades",
                style: TextStyle(
                  fontSize: 14,
                  color: Get.theme.colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: Get.height < 750 ? 7 : 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Actividades y estudiantes sin calificar", style: styleSubTitle),
                  Obx(() => Skeleton(
                        isLoading: controller.isLoading.value,
                        skeleton: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: Get.theme.colorScheme.background,
                          ),
                          width: 30,
                          height: Get.height < 750 ? 12 : 14,
                        ),
                        child: Text(
                          controller.resume?.actividades?.estudiantesSinCalificar?.toString() ?? "0",
                          style: TextStyle(
                            // color: Get.theme.colorScheme.onSecondary,
                            fontSize: Get.height < 750 ? 12 : 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ))
                ],
              ),
              SizedBox(
                height: Get.height < 750 ? 5 : 7,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Estudiantes con correcciones pendientes", style: styleSubTitle),
                  Obx(() => Skeleton(
                        isLoading: controller.isLoading.value,
                        skeleton: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: Get.theme.colorScheme.background,
                          ),
                          width: 30,
                          height: Get.height < 750 ? 12 : 14,
                        ),
                        child: Text(
                          controller.resume?.actividades?.estudiantesConCorreccion?.toString() ?? "0",
                          style: TextStyle(
                            color: ColorsApp.warning,
                            fontSize: Get.height < 750 ? 12 : 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ))
                ],
              ),
              SizedBox(
                height: Get.height < 750 ? 5 : 7,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Estudiantes que no han entregado", style: styleSubTitle),
                  Obx(() => Skeleton(
                        isLoading: controller.isLoading.value,
                        skeleton: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: Get.theme.colorScheme.background,
                          ),
                          width: 30,
                          height: Get.height < 750 ? 12 : 14,
                        ),
                        child: Text(
                          controller.resume?.actividades?.estudiantesSinEntregar?.toString() ?? "0",
                          style: TextStyle(
                            color: Get.theme.colorScheme.onSecondary,
                            fontSize: Get.height < 750 ? 12 : 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ))
                ],
              ),
            ],
          ),
        ),
        Divider(
          height: 2,
          thickness: 2,
          color: Get.theme.colorScheme.background,
        ),
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Get.theme.colorScheme.surface,
            borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(borderRadius), bottomRight: Radius.circular(borderRadius)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Actividades activas", style: styleSubTitle),
                  Obx(() => Skeleton(
                        isLoading: controller.isLoading.value,
                        skeleton: Container(
                            width: 22,
                            height: 22,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: Get.theme.colorScheme.background,
                            )),
                        child: Container(
                          alignment: Alignment.center,
                          height: 22,
                          width: 22,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: Get.theme.colorScheme.background,
                          ),
                          child: Text(
                            controller.resume?.actividades?.actividadesActivas?.toString() ?? "0",
                            style: TextStyle(
                              color: ColorsApp.green,
                              fontSize: Get.height < 750 ? 12 : 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ))
                ],
              ),
              SizedBox(
                height: Get.height < 750 ? 5 : 7,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Actividades que finalizan hoy", style: styleSubTitle),
                  Obx(() => Skeleton(
                        isLoading: controller.isLoading.value,
                        skeleton: Container(
                            width: 22,
                            height: 22,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: Get.theme.colorScheme.background,
                            )),
                        child: Container(
                          // padding: const EdgeInsets.all(5),
                          alignment: Alignment.center,
                          height: 22,
                          width: 22,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: Get.theme.colorScheme.background,
                          ),
                          child: Text(
                            controller.resume?.actividades?.actividadesFinalizanHoy?.toString() ?? "0",
                            style: TextStyle(
                              color: Get.theme.colorScheme.error,
                              fontSize: Get.height < 750 ? 12 : 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ))
                ],
              ),
              SizedBox(
                height: Get.height < 750 ? 5 : 7,
              ),
            ],
          ),
        ),
      ],
    );
  }

  CardGenericWidget cardGeneral() {
    var styleSubTitle = TextStyle(
        fontSize: Get.height < 750 ? 10 : 12, fontWeight: FontWeight.w400, color: Get.theme.colorScheme.onPrimary);
    return CardGenericWidget(
        isExpanded: true,
        padding: const EdgeInsets.only(top: 15, left: 15, bottom: 15, right: 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Resumen general",
              style: TextStyle(
                fontSize: 14,
                color: Get.theme.colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: Get.height < 750 ? 7 : 10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Estudiantes", style: styleSubTitle),
                Obx(
                  () => Skeleton(
                    isLoading: controller.isLoading.value,
                    skeleton: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: Get.theme.colorScheme.background,
                      ),
                      width: 30,
                      height: Get.height < 750 ? 12 : 14,
                    ),
                    child: Text(
                      Get.find<SubjectListPersonalController>()
                              .cursoParalelo
                              .totalesEstudiantes
                              ?.matriculados
                              .toString() ??
                          "0",
                      style: TextStyle(
                        // color: Get.theme.colorScheme.onSecondary,
                        fontSize: Get.height < 750 ? 12 : 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: Get.height < 750 ? 5 : 7,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Actividades", style: styleSubTitle),
                Obx(
                  () => Skeleton(
                    isLoading: controller.isLoading.value,
                    skeleton: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: Get.theme.colorScheme.background,
                      ),
                      width: 30,
                      height: Get.height < 750 ? 12 : 14,
                    ),
                    child: Text(
                      controller.resume?.actividades?.totalActividades?.toString() ?? "0",
                      style: TextStyle(
                        // color: Get.theme.colorScheme.onSecondary,
                        fontSize: Get.height < 750 ? 12 : 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: Get.height < 750 ? 5 : 7,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Incidencias", style: styleSubTitle),
                Obx(
                  () => Skeleton(
                    isLoading: controller.isLoading.value,
                    skeleton: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: Get.theme.colorScheme.background,
                      ),
                      width: 30,
                      height: Get.height < 750 ? 12 : 14,
                    ),
                    child: Text(
                      controller.resume?.resumen?.incidencias?.toString() ?? "0",
                      style: TextStyle(
                        // color: Get.theme.colorScheme.onSecondary,
                        fontSize: Get.height < 750 ? 12 : 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: Get.height < 750 ? 5 : 7,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Justificaciones", style: styleSubTitle),
                Obx(() => Skeleton(
                      isLoading: controller.isLoading.value,
                      skeleton: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: Get.theme.colorScheme.background,
                        ),
                        width: 30,
                        height: Get.height < 750 ? 12 : 14,
                      ),
                      child: Text(
                        controller.resume?.resumen?.justificaciones?.toString() ?? "0",
                        style: TextStyle(
                          // color: Get.theme.colorScheme.onSecondary,
                          fontSize: Get.height < 750 ? 12 : 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ))
              ],
            ),
            SizedBox(
              height: Get.height < 750 ? 5 : 7,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Recursos", style: styleSubTitle),
                Obx(() => Skeleton(
                      isLoading: controller.isLoading.value,
                      skeleton: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: Get.theme.colorScheme.background,
                        ),
                        width: 30,
                        height: Get.height < 750 ? 12 : 14,
                      ),
                      child: Text(
                        controller.resume?.resumen?.recursos?.toString() ?? "0",
                        style: TextStyle(
                          // color: Get.theme.colorScheme.onSecondary,
                          fontSize: Get.height < 750 ? 12 : 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ))
              ],
            ),
          ],
        ));
  }

  CardGenericWidget cardHeader() {
    return CardGenericWidget(
      isExpanded: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "información de la clase",
            style: TextStyle(
              fontSize: 14,
              color: Get.theme.colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(
            height: Get.height < 750 ? 7 : 10,
          ),
          Text(
            controller.subject.asignatura ?? "desconocido",
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(
            height: Get.height < 750 ? 5 : 7,
          ),
          Text(
            controller.subject.docente ?? "desconocido",
            style: TextStyle(
              color: Get.theme.colorScheme.onSecondary,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(
            height: Get.height < 750 ? 5 : 7,
          ),
          Text(
            Get.find<SubjectListPersonalController>().cursoParalelo.cursoParalelo ?? "desconocido",
            style: TextStyle(
              color: Get.theme.colorScheme.onPrimary,
              fontSize: 12,
              fontWeight: FontWeight.w300,
            ),
          ),
          SizedBox(
            height: Get.height < 750 ? 5 : 7,
          ),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              ContainerTag(
                color: Get.theme.colorScheme.onSecondaryContainer,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                child: Text(
                  "${controller.partialSelected.nombre!} - ${controller.partialSelected.modalidadDetalle!}",
                  style: const TextStyle(
                    // color: Get.theme.colorScheme.onPrimary,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              // const SizedBox(
              //   width: 10,
              // ),
              if (controller.partialSelected.enCurso ?? false)
                ContainerTag(
                  color: Get.theme.colorScheme.onPrimaryContainer,
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  child: Text(
                    "En curso",
                    style: TextStyle(
                      color: Get.theme.colorScheme.surface,
                      fontSize: 10,
                      // fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  List<Widget> itemsFilter() {
    return controller.resume?.menu?.map((e) {
          return ContainerTag(
            color: e.id == 1 ? Get.theme.colorScheme.primary : ColorsApp.titles2,
            onPressed: e.id == 2 ? () => Get.toNamed(Routes.personalActivitie, arguments: controller.subject.idClase) : null,
            child: Text(
              e.nombre ?? "desconocido",
              style: TextStyle(color: e.id == 1 ? Get.theme.colorScheme.surface : ColorsApp.black),
            ),
          );
        }).toList() ??
        [];
  }
}
