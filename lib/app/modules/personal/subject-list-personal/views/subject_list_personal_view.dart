import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/personal/subject-list-personal/widgets/subjet_card_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/subject_list_personal_controller.dart';

class SubjectListPersonalView extends GetView<SubjectListPersonalController> {
  const SubjectListPersonalView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Get.theme.colorScheme.background,
      body: SafeArea(
        child: Column(
          children: [
            MyAppBarWidget(
              text: controller.cursoParalelo.cursoParalelo,
              onPressedBack: () {
                // if (controller.isLoading.value) return;
                Get.back();
              },
              showChangeRepresentative: false,
            ),
            Expanded(
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Padding(
                  padding: GlobalMemory.to.padding,
                  child: Column(
                    children: controller.clasesView
                        .map(
                          (e) => GestureDetector(
                            onTap: () {
                              // Get.toNamed(Routes.PERSONAL_CLASSROOM,
                              //     arguments: {"idclase": e.idClase, "idcursoparalelo": controller.idCursoparalelo});
                            },
                            child: SubjetCarWidget(clase: e),
                          ),
                        )
                        .toList(),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
