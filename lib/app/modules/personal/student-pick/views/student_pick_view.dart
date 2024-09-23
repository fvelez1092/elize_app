import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/personal/comunication/receptors_comunication_response_model.dart';
import 'package:elize/app/modules/personal/widgets/row_check_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/student_pick_controller.dart';

class StudentPickView extends GetView<StudentPickController> {
  const StudentPickView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var students = Get.arguments;
    final String? title = Get.parameters["title"];
    return Scaffold(
      backgroundColor: Get.theme.colorScheme.background,
      body: SafeArea(
        child: Column(
          children: [
            Obx(() => MyAppBarWidget(
                  text: title != null
                      ? "$title (${students.where((element) => element.selected.value == true).length})"
                      : "Seleccionar estudiantes (${students.where((element) => element.selected.value == true).length})",
                  onPressedBack: () {
                    // if (controller.isLoading.value) return;
                    Get.back();
                  },
                  showChangeRepresentative: false,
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
              child: ListView.builder(
                physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()
                    // parent: ClampingScrollPhysics()
                    ),
                itemCount: students.length,
                itemBuilder: (BuildContext context, int index) {
                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 3.0),
                    child: RowCheckWidget(
                      withoutHeight: true,
                      value: students[index].selected,
                      urlImage: students[index].runtimeType == Repector ? students[index].foto?.path : null,
                      initialName: students[index].nombre[0],
                      // height: 100,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            students[index].nombre,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          if (students[index].runtimeType == Repector && students[index].cursoParalelo != null)
                            Text(
                              students[index].cursoParalelo,
                              style: TextStyle(color: Get.theme.colorScheme.onPrimary, fontSize: 11),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            )),
          ],
        ),
      ),
    );
  }
}
