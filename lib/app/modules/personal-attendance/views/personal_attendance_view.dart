import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/modules/personal-attendance/widgets/student_row_attendance_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/item_splash_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/personal_attendance_controller.dart';

class PersonalAttendanceView extends GetView<PersonalAttendanceController> {
  const PersonalAttendanceView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: PopScope(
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
                  text: "Tiene estudiantes con notas modificadas, ¿Desea salir sin guardar?",
                  colorBtnConfirm: Get.theme.colorScheme.primary);

              canPop = response ?? false;
            }
          }
          canPop ? Get.back() : null;
        },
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
                  text: "Toma de asistencia",
                  onPressedBack: () async {
                    // if (controller.isLoading.value) return;
                    var studentsChangedNote = controller.studentsChangedNote();
                    if (studentsChangedNote.isNotEmpty) {
                      var response = await confirmAlert(
                          text: "Tiene asistencias modificadas, ¿Desea salir sin guardar?",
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
                          text: "¿Estás seguro de guardar la asistencia?",
                          colorBtnConfirm: Get.theme.colorScheme.primary,
                          textBtnConfirm: "Guardar",
                        );
                        if (response == true) {
                          // controller.createActivitie();
                          controller.saveAttendance();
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

                // SizedBox(
                //   height: Get.height < 750 ? 7 : 10,
                // ),
                pickDate(context),
                SizedBox(
                  height: Get.height < 750 ? 10 : 14,
                ),
                Expanded(child: students()),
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

  Widget pickDate(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: GlobalMemory.to.padding.left,
      ),
      width: double.infinity,
      child: Obx(() => Row(
              mainAxisAlignment: controller.dayTaken.value ? MainAxisAlignment.spaceAround : MainAxisAlignment.center,
              children: [
                Center(
                  child: ItemSplashWidget(
                    onTap: () async {
                      var response = await showPickDateTime(
                          lastDate: DateTime.now(), firstDate: DateTime.now().subtract(const Duration(days: 366)));
                      if (response != null) {
                        controller.dateSelected.value = response;
                        controller.getQualification();
                      }
                    },
                    decoration: BoxDecoration(
                      color: Get.theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(borderRadius),
                    ),
                    child: Container(
                      // margin: EdgeInsets.only(
                      //   right: GlobalMemory.to.padding.left,
                      //   left: GlobalMemory.to.padding.left,
                      // ),
                      padding: EdgeInsets.symmetric(
                        horizontal: GlobalMemory.to.padding.left,
                        vertical: GlobalMemory.to.padding.left,
                      ),
                      // decoration: BoxDecoration(
                      //   color: Get.theme.colorScheme.surface,
                      //   borderRadius: BorderRadius.circular(borderRadius),
                      // ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.calendar_today_outlined,
                            color: Get.theme.colorScheme.onSurface,
                          ),
                          const SizedBox(width: 5),
                          Obx(
                            () => Text(
                              formatDate(date: controller.dateSelected.value, showTime: false),
                              style: TextStyle(
                                color: Get.theme.colorScheme.onSurface,
                                fontSize: Get.height < 750 ? 12 : 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 5),
                          Icon(
                            Icons.arrow_drop_down,
                            color: Get.theme.colorScheme.onSurface,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                // Positioned(
                //     right: 0,
                //     top: 0,
                //     bottom: 0,
                //     child: Center(
                //       child:

                Obx(() => controller.dayTaken.value
                    ? Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: Get.theme.colorScheme.surface,
                        ),
                        child: const Icon(
                          Icons.check,
                          color: Colors.red,
                        ),
                      )
                    : const SizedBox()),
                // ))
              ])),
    );
  }

  Container students() {
    return Container(
      // width: double.infinity,
      margin: EdgeInsets.symmetric(
        horizontal: GlobalMemory.to.padding.left,
      ),
      padding:
          EdgeInsets.symmetric(horizontal: GlobalMemory.to.padding.left, vertical: GlobalMemory.to.padding.left / 2),
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Obx(
        () => !controller.isLoading.value && (controller.estudiantes.isEmpty)
            ? const SingleChildScrollView(
                physics: AlwaysScrollableScrollPhysics(),
                child: DontDataWidget(
                  svgDir: "assets/svgs/si-comunication.svg",
                  textTitle: "Sin estudiantes",
                  textSubtitle: "¡ohh!, no tienes estudiantes.",
                ),
              )
            : ListView.builder(
                itemCount: controller.isLoading.value ? 10 : (controller.estudiantes.length)
                //  + 1
                ,
                itemBuilder: (context, index) {
                  return
                      // index == 0
                      //     ? topAllStudents(context)
                      // :
                      StudentRowAttendanceWidget(
                    isloading: controller.isLoading,
                    // value: controller.isLoading.value
                    //     ? null
                    //     : controller.studentsSelected[index
                    //         // - 1
                    //         ],
                    student: controller.isLoading.value
                        ? null
                        : controller.estudiantes[index
                            //  - 1
                            ],
                    attendance: controller.isLoading.value
                        ? null
                        : controller.estudiantesChecked[index
                            // - 1
                            ],
                  );
                },
              ),
      ),
    );
  }
}
