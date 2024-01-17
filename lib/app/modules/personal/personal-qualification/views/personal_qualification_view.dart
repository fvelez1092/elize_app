import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/personal/personal-qualification/widgets/header_data_widget.dart';
import 'package:elize/app/modules/personal/personal-qualification/widgets/student_row_qualification_widget.dart';
import 'package:elize/app/modules/personal/widgets/text_skeleton_animated_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/modal_botton_personal.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/themes/dark_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/personal_qualification_controller.dart';

class PersonalQualificationView extends GetView<PersonalQualificationController> {
  const PersonalQualificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: WillPopScope(
        onWillPop: () async => !controller.isLoading.value,
        child: Scaffold(
          backgroundColor: Get.theme.colorScheme.background,
          body: RefreshIndicator(
            onRefresh: () async {
              if (controller.isLoading.value) return;
              await controller.getQualification();
            },
            child: Column(
              children: [
                MyAppBarWidget(
                  text: "Calificar actividad",
                  onPressedBack: () {
                    // if (controller.isLoading.value) return;
                    Get.back();
                  },
                  actions: [
                    IconButton(
                      onPressed: () async {
                        if (controller.isLoading.value) return;
                        var response = await confirmAlert(
                            text: "Confirmar calificar actividad",
                            ask: "¿Estás seguro de registrar calificaciones de la actividad?");
                        if (response == true) {
                          // controller.createActivitie();
                          controller.saveQualifications();
                        }
                      },
                      icon: const Icon(Icons.save_outlined),
                    ),
                  ],
                  showChangeRepresentative: false,
                ),
                HeaderDataWidget(
                  average: controller.data?.totales?.promedio ?? 0,
                  delivered: controller.data?.totales?.entregado ?? 0,
                  qualified: controller.data?.totales?.calificado ?? 0,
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
                itemCount: controller.isLoading.value ? 10 : (controller.data?.estudiantes?.length ?? 0) + 1,
                itemBuilder: (context, index) {
                  return index == 0
                      ? topAllStudents(context)
                      : StudentRowQualificationWidget(
                          isloading: controller.isLoading,
                          student: controller.isLoading.value ? null : controller.data?.estudiantes?[index - 1],
                          texteditindController: controller.isLoading.value || !controller.isCuantitative
                              ? null
                              : controller.listQualification[index - 1],
                          delivered: controller.deliveredQualification.isEmpty
                              ? null
                              : controller.deliveredQualification[index - 1],
                          maxNote: (double.parse(controller.data?.notaMaxima ?? "0.0")),
                          decimals: controller.data?.decimals ?? 2,
                        );
                },
              ),
      ),
    );
  }

  Widget topAllStudents(context) {
    return Container(
      // color: Colors.blue.shade100,
      // height: height,
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Obx(() => GestureDetector(
                    onTap: () {
                      controller.allStudents.value = !controller.allStudents.value;
                    },
                    child: Container(
                      height: 18,
                      width: 18,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(
                          color:
                              controller.allStudents.value ? Get.theme.colorScheme.onPrimaryContainer : ColorsApp.black,
                          width: 1,
                        ),
                        color: controller.allStudents.value
                            ? Get.theme.colorScheme.onPrimaryContainer
                            : Colors.transparent,
                      ),
                    ),
                  )),
              const SizedBox(width: 10),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  // color: Get.theme.colorScheme.onSurface,
                ),
                width: Get.height < 750 ? 40 : 45,
                height: Get.height < 750 ? 40 : 45,
                child:
                    // image from assets
                    Image.asset(
                  "assets/images/boy_1.png",
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: TextSkeletonAnimatedWidet(isLoading: false.obs, value: "Todos los estudiantes")),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        // if (student?.archivoIcono ?? false)
                        Icon(
                          Icons.attach_file,
                          color: Get.theme.colorScheme.onPrimary,
                          size: Get.height < 750 ? 10 : 12,
                        ),
                        // if (student?.comentarioIcono ?? false)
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
              GestureDetector(
                onTap: () {
                  modalQualificationAllStudents(
                    context,
                    onTapSave: (note, observation) {
                      controller.noteAllstudents = note;
                      controller.observationAllstudents = observation;
                    },
                    decimal: controller.data?.decimals ?? 2,
                    note: controller.noteAllstudents,
                    observation: controller.observationAllstudents,
                    maxNote: (double.parse(controller.data?.notaMaxima ?? "5")),
                  );
                },
                child: Container(
                    decoration: BoxDecoration(
                      color: Get.theme.colorScheme.onPrimaryContainer,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Icon(
                        Icons.arrow_drop_down,
                        color: Get.theme.colorScheme.onPrimary,
                      ),
                    )),
              )
            ],
          ),
          SizedBox(
            height: Get.height < 750 ? 7 : 10,
          ),
          Divider(
            color: Get.theme.colorScheme.background,
            thickness: 1,
            height: 1,
          )
        ],
      ),
    );
  }
}
