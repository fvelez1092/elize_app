import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/representative/justification/widgets/card_justification_widget.dart';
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
    return Scaffold(
        backgroundColor: Get.theme.colorScheme.inverseSurface,
        body: SafeArea(
          child: Column(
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
            height: Get.height < 750 ? 45 : 50,
            width: Get.height < 750 ? 50 : 55,
            margin: const EdgeInsets.only(bottom: 15, right: 10),
            child: Icon(
              Icons.edit_outlined,
              color: Get.theme.colorScheme.surface,
              size: Get.height < 750 ? 25 : 28,
            ),
          ),
        ));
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
          child:
              controller.justifications.isEmpty && !controller.isLoading.value
                  ? const SingleChildScrollView(
                      physics: AlwaysScrollableScrollPhysics(),
                      child: DontDataWidget(
                        svgDir: 'assets/svgs/icon-dont-justification.svg',
                        textTitle: "Sin justificaciones",
                        textSubtitle:
                            "¡Al parecer aún no has enviado justificaciones!",
                        // height: Get.height < 750 ? 70 : 80,
                        // width: Get.height < 750 ? 70 : 80,
                      ),
                    )
                  : ListView.builder(
                      physics: const AlwaysScrollableScrollPhysics(),
                      itemCount: controller.isLoading.value
                          ? 5
                          : controller.justifications.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          child: CardJustificationWidget(
                            justification: controller.isLoading.value
                                ? null
                                : controller.justifications[index],
                            loafing: controller.isLoading.value,
                          ),
                          onTap: () {
                            if (controller.isLoading.value) return;
                            Get.toNamed(Routes.justificationDetail,
                                arguments: controller.justifications[index]);
                          },
                        );
                      },
                    ),
        ) // Es
      ],
    );
  }
}
