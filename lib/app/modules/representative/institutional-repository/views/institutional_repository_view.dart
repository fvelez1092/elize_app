import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/representative/institutional-repository/card_resource_institutional_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/institutional_repository_controller.dart';

class InstitutionalRepositoryView extends GetView<InstitutionalRepositoryController> {
  const InstitutionalRepositoryView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          backgroundColor: Get.theme.colorScheme.background,
          body: Column(
            children: [
              MyAppBarWidget(
                text: "Mis repositorio institucional",
                onPressedBack: Get.back,
              ),
              Expanded(
                child: Padding(
                  padding: GlobalMemory.to.padding,
                  child: RefreshIndicator(
                    onRefresh: controller.fetchRepositories,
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
              height: Get.height < 750 ? 45 : 50,
              width: Get.height < 750 ? 50 : 55,
              margin: const EdgeInsets.only(bottom: 15, right: 10),
              child: Icon(
                Icons.edit_outlined,
                color: Get.theme.colorScheme.surface,
                size: Get.height < 750 ? 25 : 28,
              ),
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
          child: controller.institutionalRepositories.isEmpty && !controller.isLoading.value
              ? const SingleChildScrollView(
                  physics: AlwaysScrollableScrollPhysics(),
                  child: DontDataWidget(
                    svgDir: 'assets/svgs/icon-dont-justification.svg',
                    textTitle: "Sin justificaciones",
                    textSubtitle: "¡Al parecer aún no has enviado justificaciones!",
                    // height: Get.height < 750 ? 70 : 80,
                    // width: Get.height < 750 ? 70 : 80,
                  ),
                )
              : ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: controller.isLoading.value ? 5 : controller.institutionalRepositories.length,
                  itemBuilder: (context, index) {
                    return CardResourceInstitutionalWidget(
                      resource: controller.isLoading.value ? null : controller.institutionalRepositories[index],
                      loading: controller.isLoading.value,
                      // onTap: () {
                      //   Get.toNamed(Routes.classActivityResourceDetail,
                      //       arguments: controller.institutionalRepositories[index]);
                      // },
                    );
                  },
                ),
        ) // Es
      ],
    );
  }
}
