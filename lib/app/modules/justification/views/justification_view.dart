import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/justification/widgets/card_justification_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/justification_controller.dart';

class JustificationView extends GetView<JustificationController> {
  const JustificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          backgroundColor: Get.theme.colorScheme.background,
          body: Column(
            children: [
              MyAppBarWidget(
                text: "Mis justificaciones",
                onPressedBack: Get.back,
              ),
              Expanded(
                child: Padding(
                  padding: GlobalMemory.to.padding,
                  child: RefreshIndicator(
                    onRefresh: controller.fetchJustifications,
                    child: Obx(
                      () => myList(),
                    ),
                  ),
                ),
              ),
            ],
          ),
          floatingActionButton: InkWell(
            onTap: () {
              Get.toNamed(Routes.justificationRegister);
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(borderRadius),
                color: Get.theme.colorScheme.primary,

                // boxShadow: [
                //   BoxShadow(
                //     color: Colors.black.withOpacity(0.2),
                //     spreadRadius: 1,
                //     blurRadius: 5,
                //     offset: const Offset(0, 3), // changes position of shadow
                //   ),
                // ],
              ),
              height: 50,
              width: 50,
              child: const Icon(Icons.add),
            ),
          )),
    );
  }

  Column myList() {
    return Column(
      children: [
        // SearchWidget(
        //   controller: controller.searchController2,
        //   onSearchChanged: controller.onSearchChanged2,
        //   clearSearch: controller.clearSearch2,
        //   isSearching: controller.isLoading,
        // ),
        // SizedBox(
        //   height: Get.height < 750 ? 7 : 10,
        // ),
        Expanded(
          child: controller.justifications.isEmpty
              ? const SingleChildScrollView(
                  physics: AlwaysScrollableScrollPhysics(),
                  child: DontDataWidget(
                    svgDir: 'assets/svgs/work-note 1.svg',
                    textTitle: "Sin asignaturas configuradas",
                    textSubtitle: "¡Al parecer aún no tienes asignaturas registradas!",
                    // height: Get.height < 750 ? 70 : 80,
                    // width: Get.height < 750 ? 70 : 80,
                  ),
                )
              : ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: controller.justifications.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      child: CardJustificationWidget(justification: controller.justifications[index]),
                      onTap: () {
                        if (controller.isLoading.value) return;
                        Get.toNamed(Routes.justificationDetail, arguments: controller.justifications[index]);
                      },
                    );
                  },
                ),
        ) // Es
      ],
    );
  }
}
