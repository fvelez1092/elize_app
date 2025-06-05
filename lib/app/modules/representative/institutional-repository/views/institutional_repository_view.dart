import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/representative/institutional-repository/card_resource_institutional_widget.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/institutional_repository_controller.dart';

class InstitutionalRepositoryView
    extends GetView<InstitutionalRepositoryController> {
  const InstitutionalRepositoryView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Get.theme.colorScheme.inverseSurface,
      body: SafeArea(
        child: Column(
          children: [
            MyAppBarWidget(
              text: "Mi repositorio institucional",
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
      ),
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
          child: controller.institutionalRepositories.isEmpty &&
                  !controller.isLoading.value
              ? const SingleChildScrollView(
                  physics: AlwaysScrollableScrollPhysics(),
                  child: DontDataWidget(
                    svgDir: 'assets/svgs/icon-dont-justification.svg',
                    textTitle: "Sin Documentos",
                    textSubtitle: "¡Al parecer no hay documentos disponibles!",
                    // height: Get.height < 750 ? 70 : 80,
                    // width: Get.height < 750 ? 70 : 80,
                  ),
                )
              : ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: controller.isLoading.value
                      ? 5
                      : controller.institutionalRepositories.length,
                  itemBuilder: (context, index) {
                    return CardResourceInstitutionalWidget(
                      resource: controller.isLoading.value
                          ? null
                          : controller.institutionalRepositories[index],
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
