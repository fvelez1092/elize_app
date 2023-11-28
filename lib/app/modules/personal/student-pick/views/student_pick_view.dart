import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/personal/student_pick_response_model.dart';
import 'package:elize/app/modules/personal/widgets/row_check_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/student_pick_controller.dart';

class StudentPickView extends GetView<StudentPickController> {
  const StudentPickView({super.key});

  @override
  Widget build(BuildContext context) {
    var students = Get.arguments as List<StudentPick>;
    return Scaffold(
      backgroundColor: Get.theme.colorScheme.background,
      body: SafeArea(
        child: Column(
          children: [
            MyAppBarWidget(
              text: "Seleccionar estudiantes",
              onPressedBack: () {
                // if (controller.isLoading.value) return;
                Get.back();
              },
              showChangeRepresentative: false,
            ),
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
                  return RowCheckWidget(
                    value: students[index].selected,
                    child: Text(students[index].estudiante),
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
