import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/personal/personal-qualification/widgets/header_data_widget.dart';
import 'package:elize/app/modules/personal/personal-qualification/widgets/student_row_qualification_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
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
                  text: "Registrar actividad",
                  onPressedBack: () {
                    // if (controller.isLoading.value) return;
                    Get.back();
                  },
                  actions: [
                    IconButton(
                      onPressed: () async {
                        if (controller.isLoading.value) return;
                        var response = await confirmAlert(
                            text: "Confirmar registro de actividad", ask: "¿Estás seguro de registrar la actividad?");
                        if (response == true) {
                          // controller.createActivitie();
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
                // SizedBox(
                //   height: Get.height < 750 ? 7 : 10,
                // ),
                Expanded(
                  child: Container(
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
                          ? const DontDataWidget(
                              svgDir: "assets/svgs/si-comunication.svg",
                              textTitle: "Sin estudiantes",
                              textSubtitle: "¡ohh!, no tienes estudiantes.",
                            )
                          : ListView.builder(
                              itemCount: controller.isLoading.value ? 10 : controller.data?.estudiantes?.length,
                              itemBuilder: (context, index) {
                                return !controller.isLoading.value &&
                                        (controller.data == null ||
                                            controller.data?.estudiantes == null ||
                                            controller.data!.estudiantes!.isEmpty)
                                    ? const DontDataWidget(
                                        svgDir: "assets/svgs/si-comunication.svg",
                                        textTitle: "Sin estudiantes",
                                        textSubtitle: "¡ohh!, no tienes estudiantes.",
                                      )
                                    : StudentRowQualificationWidget(
                                        isloading: controller.isLoading,
                                        student:
                                            controller.isLoading.value ? null : controller.data?.estudiantes?[index],
                                        texteditindController:
                                            controller.isLoading.value ? null : controller.listQualification[index],
                                        maxNote: (double.parse(controller.data?.notaMaxima ?? "0.0")),
                                      );
                              },
                            ),
                    ),
                  ),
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
}
