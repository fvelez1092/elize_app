import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/personal/personal-comunication/widgets/filter_widget.dart';
import 'package:elize/app/modules/personal/widgets/info_subject_widget.dart';
import 'package:elize/app/modules/widgets/card_generic_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_tag_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

// import 'package:skeletons/skeletons.dart';

import '../controllers/personal_subject_dashboard_controller.dart';

class PersonalSubjectDashboardView
    extends GetView<PersonalSubjectDashboardController> {
  const PersonalSubjectDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Scaffold(
      backgroundColor: Colors.transparent,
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
          Container(
            padding: GlobalMemory.to.padding,
            height: Get.height < 700
                ? 27
                : Get.height < 750
                    ? 30
                    : 34,
            // color: Colors.red,
            child: Obx(
              () => AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: controller.isLoading.value
                    ? skeletonMenu()
                    : FilterWidget(
                        items: itemsFilter(),
                      ),
              ),
            ),
          ),
          SizedBox(
            height: GlobalMemory.to.padding.left,
          ),
          Expanded(
              child: RefreshIndicator(
            onRefresh: () async {
              await controller.getData();
            },
            child: BodyWidget(
              children: [
                InfoSubjectWidget(
                  title: "Información de la clase",
                  subject: controller.subject.asignatura,
                  teacher: controller.subject.docente,
                  cursoParalelo: controller.cursoParalelo.cursoParalelo,
                  partial: controller.partialSelected,
                ),
                SizedBox(
                  height: GlobalMemory.to.padding.left,
                ),
                cardGeneral(),
                SizedBox(
                  height: GlobalMemory.to.padding.left,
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

  Widget skeletonMenu() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Skeletonizer(
            enabled: true,
            child: ContainerTag(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              // color: e.id == 1 ? Get.theme.colorScheme.primary : ColorsApp.titles2,
              // onPressed:
              //     e.id == 2 ? () => Get.toNamed(Routes.personalActivity, arguments: controller.subject.idClase) : null,
              child: Text(
                "desconocido",
                style: TextStyle(
                    color: Get.theme.colorScheme.onSurface,
                    fontSize: Get.height < 750 ? 10 : 14),
              ),
            ),
          ),
          const SizedBox(
            width: 15,
          ),
          Skeletonizer(
            enabled: true,
            child: ContainerTag(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              // color: e.id == 1 ? Get.theme.colorScheme.primary : ColorsApp.titles2,
              // onPressed:
              //     e.id == 2 ? () => Get.toNamed(Routes.personalActivity, arguments: controller.subject.idClase) : null,
              child: Text(
                "desconocido",
                style: TextStyle(
                    color: Get.theme.colorScheme.onSurface,
                    fontSize: Get.height < 750 ? 10 : 14),
              ),
            ),
          ),
          const SizedBox(
            width: 15,
          ),
          Skeletonizer(
            enabled: true,
            child: ContainerTag(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              // color: e.id == 1 ? Get.theme.colorScheme.primary : ColorsApp.titles2,
              // onPressed:
              //     e.id == 2 ? () => Get.toNamed(Routes.personalActivity, arguments: controller.subject.idClase) : null,
              child: Text(
                "desconocido",
                style: TextStyle(
                    color: Get.theme.colorScheme.onSurface,
                    fontSize: Get.height < 750 ? 10 : 14),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Column cardActivities() {
    var styleSubTitle = TextStyle(
        fontSize: Get.height < 750 ? 12 : 14,
        fontWeight: FontWeight.w400,
        color: Get.theme.colorScheme.onPrimary);

    var styleNumber = TextStyle(
        // color: Get.theme.colorScheme.onSecondary,
        fontSize: Get.height < 750 ? 14 : 16,
        fontWeight: FontWeight.bold);
    return Column(
      children: [
        Container(
          padding:
              const EdgeInsets.only(top: 15, left: 15, bottom: 15, right: 15),
          decoration: BoxDecoration(
            color: Get.theme.colorScheme.surface,
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(borderRadius),
                topRight: Radius.circular(borderRadius)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Resumen de mis actividades",
                style: TextStyle(
                  fontSize: Get.height < 750 ? 14 : 16,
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
                  Text("Actividades y estudiantes sin calificar",
                      style: styleSubTitle),
                  Obx(() => Skeletonizer(
                        enabled: controller.isLoading.value,
                        // skeleton: Container(
                        //     decoration: BoxDecoration(
                        //       borderRadius: BorderRadius.circular(50),
                        //       color: Get.theme.colorScheme.inverseSurface,
                        //     ),
                        //     width: 30,
                        //     height: styleNumber.fontSize),
                        child: Text(
                          controller
                                  .resume?.actividades?.estudiantesSinCalificar
                                  ?.toString() ??
                              "140",
                          style: styleNumber,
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
                  Text("Estudiantes con correcciones pendientes",
                      style: styleSubTitle),
                  Obx(() => Skeletonizer(
                        enabled: controller.isLoading.value,
                        // skeleton: Container(
                        //     decoration: BoxDecoration(
                        //       borderRadius: BorderRadius.circular(50),
                        //       color: Get.theme.colorScheme.inverseSurface,
                        //     ),
                        //     width: 30,
                        //     height: styleNumber.fontSize),

                        child: Text(
                            controller.resume?.actividades
                                    ?.estudiantesConCorreccion
                                    ?.toString() ??
                                "140",
                            style: styleNumber),
                      ))
                ],
              ),
              SizedBox(
                height: Get.height < 750 ? 5 : 7,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Estudiantes que no han entregado",
                      style: styleSubTitle),
                  Obx(() => Skeletonizer(
                        enabled: controller.isLoading.value,
                        // skeleton: Container(
                        //   decoration: BoxDecoration(
                        //     borderRadius: BorderRadius.circular(50),
                        //     color: Get.theme.colorScheme.inverseSurface,
                        //   ),
                        //   width: 30,
                        //   height: Get.height < 750 ? 14 : 16,
                        // ),
                        child: Text(
                            controller
                                    .resume?.actividades?.estudiantesSinEntregar
                                    ?.toString() ??
                                "140",
                            style: styleNumber),
                      ))
                ],
              ),
            ],
          ),
        ),
        Divider(
          height: 2,
          thickness: 2,
          color: Get.theme.colorScheme.surface,
        ),
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Get.theme.colorScheme.surface,
            borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(borderRadius),
                bottomRight: Radius.circular(borderRadius)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Actividades activas", style: styleSubTitle),
                  Obx(() => Skeletonizer(
                        enabled: controller.isLoading.value,
                        // skeleton: Container(
                        //   decoration: BoxDecoration(
                        //     borderRadius: BorderRadius.circular(50),
                        //     color: Get.theme.colorScheme.inverseSurface,
                        //   ),
                        //   width: 30,
                        //   height: Get.height < 750 ? 14 : 16,
                        // ),
                        child: Text(
                          controller.resume?.actividades?.actividadesActivas
                                  ?.toString() ??
                              "140",
                          style: TextStyle(
                            color: ColorsApp.green,
                            fontSize: Get.height < 750 ? 16 : 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ))
                ],
              ),
              SizedBox(
                height: Get.height < 750 ? 2 : 3,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Actividades que finalizan hoy", style: styleSubTitle),
                  Obx(() => Skeletonizer(
                        enabled: controller.isLoading.value,
                        // skeleton: Container(
                        //   decoration: BoxDecoration(
                        //     borderRadius: BorderRadius.circular(50),
                        //     color: Get.theme.colorScheme.inverseSurface,
                        //   ),
                        //   width: 30,
                        //   height: Get.height < 750 ? 14 : 16,
                        // ),
                        child: Text(
                          controller
                                  .resume?.actividades?.actividadesFinalizanHoy
                                  ?.toString() ??
                              "140",
                          style: TextStyle(
                            color: Get.theme.colorScheme.error,
                            fontSize: Get.height < 750 ? 16 : 18,
                            fontWeight: FontWeight.bold,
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
        fontSize: Get.height < 750 ? 12 : 14,
        fontWeight: FontWeight.w400,
        color: Get.theme.colorScheme.onPrimary);

    var styleNumber = TextStyle(
        // color: Get.theme.colorScheme.onSecondary,
        fontSize: Get.height < 750 ? 14 : 16,
        fontWeight: FontWeight.bold);
    return CardGenericWidget(
        isExpanded: true,
        padding:
            const EdgeInsets.only(top: 15, left: 15, bottom: 15, right: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Resumen general",
              style: TextStyle(
                fontSize: Get.height < 750 ? 14 : 16,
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
                  () => Skeletonizer(
                    enabled: controller.isLoading.value,
                    // skeleton: Container(
                    //   decoration: BoxDecoration(
                    //     borderRadius: BorderRadius.circular(50),
                    //     color: Get.theme.colorScheme.inverseSurface,
                    //   ),
                    //   width: 30,
                    //   height: Get.height < 750 ? 14 : 16,
                    // ),
                    child: Text(
                      controller.cursoParalelo.totalesEstudiantes?.matriculados
                              .toString() ??
                          "140",
                      style: styleNumber,
                    ),
                  ),
                )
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
                  () => Skeletonizer(
                    enabled: controller.isLoading.value,

                    // skeleton: Container(
                    //   decoration: BoxDecoration(
                    //     borderRadius: BorderRadius.circular(50),
                    //     color: Get.theme.colorScheme.inverseSurface,
                    //   ),
                    //   width: 30,
                    //   height: Get.height < 750 ? 14 : 16,
                    // ),
                    child: Text(
                        controller.resume?.actividades?.totalActividades
                                ?.toString() ??
                            "140",
                        style: styleNumber),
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
                  () => Skeletonizer(
                    enabled: controller.isLoading.value,
                    // skeleton: Container(
                    //   decoration: BoxDecoration(
                    //     borderRadius: BorderRadius.circular(50),
                    //     color: Get.theme.colorScheme.inverseSurface,
                    //   ),
                    //   width: 30,
                    //   height: Get.height < 750 ? 14 : 16,
                    // ),
                    child: Text(
                        controller.resume?.resumen?.incidencias?.toString() ??
                            "140",
                        style: styleNumber),
                  ),
                )
              ],
            ),
            SizedBox(
              height: Get.height < 750 ? 5 : 7,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Justificaciones", style: styleSubTitle),
                Obx(() => Skeletonizer(
                      enabled: controller.isLoading.value,
                      // skeleton: Container(
                      //   decoration: BoxDecoration(
                      //     borderRadius: BorderRadius.circular(50),
                      //     color: Get.theme.colorScheme.inverseSurface,
                      //   ),
                      //   width: 30,
                      //   height: Get.height < 750 ? 14 : 16,
                      // ),
                      child: Text(
                          controller.resume?.resumen?.justificaciones
                                  ?.toString() ??
                              "140",
                          style: styleNumber),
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
                Obx(() => Skeletonizer(
                      enabled: controller.isLoading.value,
                      // skeleton: Container(
                      //   decoration: BoxDecoration(
                      //     borderRadius: BorderRadius.circular(50),
                      //     color: Get.theme.colorScheme.inverseSurface,
                      //   ),
                      //   width: 30,
                      //   height: Get.height < 750 ? 14 : 16,
                      // ),
                      child: Text(
                          controller.resume?.resumen?.recursos?.toString() ??
                              "140",
                          style: styleNumber),
                    ))
              ],
            ),
          ],
        ));
  }

  List<Widget> itemsFilter() {
    List<Widget> items = controller.resume?.menu?.map((e) {
          return ContainerTag(
            padding: EdgeInsets.symmetric(
                horizontal: 20, vertical: Get.height < 700 ? 5 : 7),
            color:
                e.id == 1 ? Get.theme.colorScheme.primary : Get.theme.colorScheme.onSecondary,
            onPressed: () {
              switch (e.id) {
                case 2:
                  Get.toNamed(Routes.personalActivity,
                      arguments: controller.subject.idClase);
                  break;
                case 7:
                  Get.toNamed(Routes.personalResource,
                      arguments: controller.subject.idClase);
                  break;
                case 4:
                  Get.toNamed(Routes.perosnalAttendace, arguments: {
                    "idclase": controller.subject.idClase,
                    "idparcial": controller.partialSelected.idParcial,
                    "idcursoparalelo": controller.cursoParalelo.idCursoParalelo
                  });
                  break;
                default:
                  break;
              }
            },
            child: Text(
              e.nombre ?? "desconocido",
              style: TextStyle(
                  color: e.id == 1
                      ? Get.theme.colorScheme.surface
                      : Get.theme.colorScheme.onSurface,
                  fontSize: Get.height < 750 ? 14 : 16),
            ),
          );
        }).toList() ??
        [];
    // items.add(ContainerTag(
    //   padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 7),
    //   color: ColorsApp.titles2,
    //   onPressed: () {
    //     Get.toNamed(Routes.perosnalAttendace, arguments: {
    //       "idclase": controller.subject.idClase,
    //       "idparcial": controller.partialSelected.idParcial,
    //       "idcursoparalelo": controller.cursoParalelo.idCursoParalelo
    //     });
    //   },
    //   child: Text(
    //     "Asistencia",
    //     style: TextStyle(color: ColorsApp.black, fontSize: Get.height < 750 ? 14 : 16),
    //   ),
    // ));
    return items;
  }
}
