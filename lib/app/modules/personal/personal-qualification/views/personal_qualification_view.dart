import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/personal/personal-qualification/widgets/header_data_widget.dart';
import 'package:elize/app/modules/personal/personal-qualification/widgets/student_row_qualification_widget.dart';
import 'package:elize/app/modules/personal/widgets/text_skeleton_animated_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/modules/widgets/alerts_personal.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/personal_qualification_controller.dart';

class PersonalQualificationView
    extends GetView<PersonalQualificationController> {
  const PersonalQualificationView({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return PopScope(
      canPop: false,
      onPopInvoked: (value) async {
        if (value) return;
        bool canPop = false;
        if (controller.isLoading.value) {
          canPop = false;
        } else {
          var studentsChangedNote = controller.studentsChangedNote();
          if (!studentsChangedNote.isNotEmpty) {
            canPop = true;
          } else {
            var response = await confirmAlert(
                text:
                    "Tiene estudiantes con notas modificadas, ¿Desea salir sin guardar?",
                colorBtnConfirm: Get.theme.colorScheme.primary);

            canPop = response ?? false;
          }
        }
        canPop ? Get.back() : null;
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: RefreshIndicator(
            onRefresh: () async {
              if (controller.isLoading.value) return;
              await controller.getQualification();
            },
            child: Column(
              children: [
                MyAppBarWidget(
                  text: "Calificar actividad",
                  onPressedBack: () async {
                    // if (controller.isLoading.value) return;
                    var studentsChangedNote = controller.studentsChangedNote();
                    if (studentsChangedNote.isNotEmpty) {
                      var response = await confirmAlert(
                          text:
                              "Tiene estudiantes con notas modificadas, ¿Desea salir sin guardar?",
                          colorBtnConfirm: Get.theme.colorScheme.primary);
                      if (response ?? false) {
                        Get.back();
                      }
                    } else {
                      Get.back();
                    }
                  },
                  actions: [
                    InkWell(
                      onTap: () async {
                        if (controller.isLoading.value) return;
                        var response = await confirmAlert(
                          text: "¿Estás seguro de guardar las calificaciones?",
                          colorBtnConfirm: Get.theme.colorScheme.primary,
                          textBtnConfirm: "Guardar",
                        );
                        if (response == true) {
                          // controller.createActivitie();
                          controller.saveQualifications();
                        }
                      },
                      child: Container(
                          margin: const EdgeInsets.only(right: 5),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Get.theme.colorScheme.surface,
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: const Icon(Icons.save_outlined)),
                    ),
                  ],
                  showChangeRepresentative: false,
                ),
                HeaderDataWidget(
                  totales: controller.totales,
                  isLoading: controller.isLoading,
                ),
                SizedBox(
                  height: Get.height < 750 ? 7 : 10,
                ),
                Expanded(
                  child: students(),
                ),
                SizedBox(
                  height: Get.height < 750 ? 7 : 10,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Container students() {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: GlobalMemory.to.padding.left),
      // padding: EdgeInsets.symmetric(
      //     horizontal: GlobalMemory.to.padding.left, vertical: GlobalMemory.to.padding.left),
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Obx(
        () => !controller.isLoading.value &&
                (controller.data == null ||
                    controller.data?.estudiantes == null ||
                    controller.data!.estudiantes!.isEmpty)
            ? const SingleChildScrollView(
                physics: AlwaysScrollableScrollPhysics(),
                child: DontDataWidget(
                  svgDir: "assets/svgs/si-comunication.svg",
                  textTitle: "Sin estudiantes",
                  textSubtitle: "¡ohh!, no tienes estudiantes.",
                ),
              )
            : ListView.builder(
                itemCount: controller.isLoading.value
                    ? 10
                    : (controller.data?.estudiantes?.length ?? 0) + 1,
                itemBuilder: (context, index) {
                  return index == 0
                      ? topAllStudents(context)
                      : StudentRowQualificationWidget(
                          isloading: controller.isLoading,
                          value: controller.isLoading.value
                              ? null
                              : controller.studentsSelected[index - 1],
                          student: controller.isLoading.value
                              ? null
                              : controller.data?.estudiantes?[index - 1],
                          texteditindController: controller.isLoading.value ||
                                  !controller.isCuantitative
                              ? null
                              : controller.listQualification[index - 1],
                          delivered: controller.isLoading.value ||
                                  controller.isCuantitative
                              ? null
                              : controller.deliveredQualification[index - 1],
                          maxNote: (double.parse(
                              controller.data?.notaMaxima ?? "10.0")),
                          minNote: (double.parse(
                              controller.data?.notaMinima ?? "0.0")),
                          decimals: controller.data?.decimals ?? 2,
                          showChecbox: controller.allStudents);
                },
              ),
      ),
    );
  }

  Widget topAllStudents(context) {
    return Container(
      // color: Colors.blue.shade100,
      // height: height,
      margin: const EdgeInsets.only(top: 10, bottom: 10, right: 15),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Obx(() => Checkbox(
                  value: controller.allStudents.value,
                  onChanged: (value) =>
                      controller.onSelectAllStudents(value!))),
              const SizedBox(width: 5),
              Container(
                  decoration: BoxDecoration(
                    color: Get.theme.colorScheme.onInverseSurface,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(
                      Icons.groups_outlined,
                      color: Get.theme.colorScheme.onPrimary,
                    ),
                  )),
              const SizedBox(width: 5),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const TextSkeletonAnimatedWidet(
                        isLoading: false, value: "Todos los estudiantes"),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        // if (student?.archivoIcono ?? false)
                        Obx(
                          () => Text(controller.filestotal.value.toString(),
                              style: TextStyle(
                                  color: Get.theme.colorScheme.onPrimary,
                                  fontSize: Get.height < 750 ? 10 : 12,
                                  fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(width: 5),
                        Icon(
                          Icons.attach_file,
                          color: Get.theme.colorScheme.onPrimary,
                          size: Get.height < 750 ? 10 : 12,
                        ),
                        const SizedBox(width: 10),
                        // if (student?.comentarioIcono ?? false)
                        Obx(
                          () => Text(controller.commentstotal.value.toString(),
                              style: TextStyle(
                                  color: Get.theme.colorScheme.onPrimary,
                                  fontSize: Get.height < 750 ? 10 : 12,
                                  fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(width: 5),
                        Icon(
                          Icons.comment_outlined,
                          color: Get.theme.colorScheme.onPrimary,
                          size: Get.height < 750 ? 10 : 12,
                        ),
                      ],
                    )
                  ],
                ),
              ),
              const SizedBox(width: 10),
              // Obx(
              //   () => controller.studentsSelected.any((element) => element.value == true)
              //       ?
              Obx(
                () => controller.allStudents.value
                    ? Wrap(spacing: 5, children: [
                        GestureDetector(
                          onTap: () {
                            modalHabilitarAllStudents(
                              context,
                              onTapSave: controller.putHabilitarDeber,
                              activa: controller.activa,
                            );
                          },
                          child: Container(
                              decoration: BoxDecoration(
                                color: Get.theme.colorScheme.onInverseSurface,
                                borderRadius: BorderRadius.circular(100),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(
                                  Icons.timer_outlined,
                                  color: Get.theme.colorScheme.onPrimary,
                                ),
                              )),
                        ),
                        GestureDetector(
                          onTap: () {
                            modalQualificationAllStudents(
                              context,
                              onTapSave: controller.putNoteAllStudents,
                              decimal: controller.data?.decimals ?? 2,
                              note: controller.noteAllstudents,
                              observation: controller.observationAllstudents,
                              maxNote: (double.parse(
                                  controller.data?.notaMaxima ?? "10")),
                              minNote: (double.parse(
                                  controller.data?.notaMinima ?? "0")),
                              isCuantitative: controller.isCuantitative,
                              activa: controller.activa,
                            );
                          },
                          child: Container(
                              decoration: BoxDecoration(
                                color: Get.theme.colorScheme.onInverseSurface,
                                borderRadius: BorderRadius.circular(100),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(
                                  Icons.fact_check_outlined,
                                  color: Get.theme.colorScheme.onPrimary,
                                ),
                              )),
                        ),
                      ])
                    : const SizedBox.shrink(),
              )
              // : const SizedBox.shrink(),
              // )
            ],
          ),
          SizedBox(
            height: Get.height < 750 ? 7 : 10,
          ),
          Divider(
            color: Get.theme.colorScheme.inverseSurface,
            thickness: 1,
            height: 1,
          )
        ],
      ),
    );
  }
}
