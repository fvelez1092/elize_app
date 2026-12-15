import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/global/receptors_comunication_response_model.dart';
import 'package:elize/app/modules/personal/widgets/row_check_widget.dart';
import 'package:elize/app/modules/personal/widgets/text_skeleton_animated_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/modules/widgets/search_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/student_pick_controller.dart';

class StudentPickView extends GetView<StudentPickController> {
  const StudentPickView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(
          children: [
            Obx(() => MyAppBarWidget(
                  text: controller.title != null
                      ? "${controller.title} (${controller.students.where((element) => element.selected.value == true).length})"
                      : "Seleccionar estudiantes (${controller.students.where((element) => element.selected.value == true).length})",
                  onPressedBack: () {
                    // if (controller.isLoading.value) return;
                    Get.back();
                  },
                  showChangeRepresentative: false,
                )),
            if (controller.searchMultiple ?? false)
              Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: GlobalMemory.to.padding.left,
                    vertical: GlobalMemory.to.padding.left / 1.5,
                  ),
                  child: Column(
                    children: [
                      SearchWidget(
                        controller: controller.searchController,
                        onSearchChanged: controller.onSearchChanged,
                        clearSearch: controller.clearSearch,
                        isSearching: controller.isLoading,
                        isOffline: true,
                      ),
                    ],
                  )),
            Expanded(
                child: Container(
              // height: 500,
              margin: EdgeInsets.only(
                  bottom: GlobalMemory.to.padding.right,
                  left: GlobalMemory.to.padding.left,
                  right: GlobalMemory.to.padding.right),
              // width: 200,
              decoration: BoxDecoration(
                color: Get.theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(15),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: GlobalMemory.to.padding.left,
                vertical: GlobalMemory.to.padding.left / 1.5,
              ),
              child: Obx(
                () => Column(
                  children: [
                    if (controller.searchMultiple ?? false)
                      // Solo mostrar "Seleccionar todos" si NO es representante
                      if (!(controller.isRepresentative ?? false))
                        Row(
                          children: [
                            Obx(() => Checkbox(
                                value: controller.allStudents.value,
                                onChanged: (value) =>
                                    controller.onSelectAllStudents(value!))),
                            // const SizedBox(width: 5),
                            Container(
                                decoration: BoxDecoration(
                                  color: Get.theme.colorScheme.onInverseSurface,
                                  borderRadius: BorderRadius.circular(100),
                                ),
                                width: Get.height < 700
                                    ? 40
                                    : Get.height < 750
                                        ? 44
                                        : 48,
                                height: Get.height < 700
                                    ? 40
                                    : Get.height < 750
                                        ? 44
                                        : 48,
                                child: Icon(
                                  Icons.groups_outlined,
                                  color: Get.theme.colorScheme.onPrimary,
                                )),
                            const SizedBox(width: 5),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  TextSkeletonAnimatedWidet(
                                      isLoading: false,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15),
                                      value: controller.title!.split(" ")[1] ==
                                              "personal"
                                          ? "Todo el personal"
                                          : "Todos los estudiantes"),
                                ],
                              ),
                            ),
                          ],
                        ),

                    if (controller.isRepresentative ?? false)
                      Text(
                        "Selecciona un receptor",
                        style: TextStyle(
                            fontSize: 18, color: Get.theme.colorScheme.onPrimary),
                      ),

                    const SizedBox(height: 4),
                    SizedBox(
                      width: double.infinity,
                      child: Divider(
                        color: Get.theme.colorScheme.inverseSurface,
                        thickness: 3,
                        height: 3,
                      ),
                    ),
                    // const SizedBox(height: 2),
                    Expanded(
                      child: ListView.builder(
                        physics: const AlwaysScrollableScrollPhysics(
                            parent: BouncingScrollPhysics()
                            // parent: ClampingScrollPhysics()
                            ),
                        itemCount: controller.studentsView.length,
                        itemBuilder: (BuildContext context, int index) {
                          return Container(
                            margin: const EdgeInsets.symmetric(vertical: 3.0),
                            child: GestureDetector(
                              onTap: () => controller.onCheckboxChanged(
                                  controller.studentsView[index],
                                  !controller
                                      .studentsView[index].selected.value),
                              child: AbsorbPointer(
                                // Absorber eventos internos del RowCheckWidget
                                child: RowCheckWidget(
                                  withoutHeight: true,
                                  value:
                                      controller.studentsView[index].selected,
                                  urlImage: controller.studentsView[index]
                                              .runtimeType ==
                                          Repector
                                      ? controller
                                          .studentsView[index].foto?.path
                                      : null,
                                  initialName:
                                      controller.studentsView[index].nombre[0],
                                  onTap: null, // No usar el onTap interno
                                  // height: 100,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        controller.studentsView[index].nombre,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold),
                                      ),
                                      if (controller.studentsView[index]
                                                  .runtimeType ==
                                              Repector &&
                                          controller.studentsView[index]
                                                  .cursoParalelo !=
                                              null)
                                        Text(
                                          controller.studentsView[index]
                                              .cursoParalelo,
                                          style: TextStyle(
                                              color: Get
                                                  .theme.colorScheme.onPrimary,
                                              fontSize: 11),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }
}
