import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/resource_response_model.dart';
import 'package:elize/app/modules/class-activities/widgets/card_resurce_widget.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/search_widget.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/room_class_resource_controller.dart';

class RoomClassResourceView extends GetView<RoomClassResourceController> {
  const RoomClassResourceView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: GlobalMemory.to.padding,
      child: Obx(() => columActivities(
                  list: controller.listActivitiesFinish,
                  isLoading: controller.isLoading2,
                  onRefresh: controller.fetchFinishTask,
                  onSearchChanged: controller.onSearchChanged2,
                  clearSearch: controller.clearSearch2,
                  searchcontroller: controller.searchController2,
                  scrollController: controller.scrollController2,
                  titledontData: "Sin recursos",
                  subtitleDontData:
                      "No se encontraron recursos para esta clase",
                  urlSvgDontData: 'assets/svgs/wireframe 1.svg',
                ),),
    );
  }

  Widget columActivities({
    required List<Resource> list,
    required RxBool isLoading,
    required Function({bool isFirst}) onRefresh,
    required VoidCallback onSearchChanged,
    required VoidCallback clearSearch,
    required TextEditingController searchcontroller,
    required ScrollController scrollController,
    required String urlSvgDontData,
    required String titledontData,
    required String subtitleDontData,
  }) {
    return RefreshIndicator(
      onRefresh: () async {
        await onRefresh(isFirst: true);
      },
      child: Column(
        children: [
          // Otros elementos arriba
          // SizedBox(
          //   height: GlobalMemory.to.height < 750 ? 7 : 10,
          // ),
          SearchWidget(
            controller: searchcontroller,
            onSearchChanged: onSearchChanged,
            clearSearch: clearSearch,
            isSearching: isLoading,
          ),
          SizedBox(
            height: GlobalMemory.to.height < 750 ? 7 : 10,
          ), // Espacio para elementos superiores

          Expanded(
            child: list.isEmpty
                ? SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: DontDataWidget(
                      svgDir: urlSvgDontData,
                      textTitle: titledontData,
                      textSubtitle: subtitleDontData,
                      height: GlobalMemory.to.height < 750 ? 70 : 80,
                      width: GlobalMemory.to.height < 750 ? 70 : 80,
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(0),
                    controller: scrollController,
                    // shrinkWrap: true,
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: isLoading.value && list.isNotEmpty
                        ? list.length + 1
                        : list.length,
                    itemBuilder: (context, index) {
                      if (isLoading.value &&
                          index == list.length &&
                          list.isNotEmpty) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      }
                      return CardResourseWidget(
                        resource: list[index],
                        onTap: () {
                          Get.toNamed(Routes.classActivityResourceDetail,
                              arguments: list[index]);
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
