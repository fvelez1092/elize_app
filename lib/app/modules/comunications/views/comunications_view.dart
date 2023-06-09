import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/comunication_response_model.dart';
import 'package:elize/app/modules/collecting/widgets/select_tab_widget.dart';
import 'package:elize/app/modules/home/widgets/comunication_widget.dart';
import 'package:elize/app/modules/home/widgets/comunications_widget.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:elize/app/modules/widgets/refresh_widget.dart';
import 'package:elize/app/modules/widgets/search_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/comunications_controller.dart';

class ComunicationsView extends GetView<ComunicationsController> {
  const ComunicationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: GlobalMemory.to.padding,
      child: Column(
        children: [
          SelectTabWidget(
            isFirstActivate: controller.isActive,
            items: const [
              "Pendientes",
              "Finalizadas",
            ],
          ),
          Expanded(
            child: Obx(
              () => controller.isActive.value == 0
                  ? columActivities(
                      list: controller.coonicationsDontRead,
                      isLoading: controller.isLoading,
                      onRefresh: controller.fetchActiveTask,
                      onSearchChanged: controller.onSearchChanged,
                      clearSearch: controller.clearSearch,
                      searchcontroller: controller.searchController,
                      scrollController: controller.scrollController,
                      titledontData: "Sin actividades pendientes",
                      subtitleDontData:
                          "¡Genial!, no tienes actividades por hacer",
                      urlSvgDontData: 'assets/svgs/ballot-paper 1.svg',
                    )
                  : columActivities(
                      list: controller.comunicationsRead,
                      isLoading: controller.isLoading2,
                      onRefresh: controller.fetchFinishTask,
                      onSearchChanged: controller.onSearchChanged2,
                      clearSearch: controller.clearSearch2,
                      searchcontroller: controller.searchController2,
                      scrollController: controller.scrollController2,
                      titledontData: "Sin actividades finalizadas",
                      subtitleDontData:
                          "¡Genial!, por el momento no tienes actividades finalizadas",
                      urlSvgDontData: 'assets/svgs/check 1.svg',
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget columActivities({
    required List<Comunication> list,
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
          SizedBox(
            height: GlobalMemory.to.height < 750 ? 7 : 10,
          ),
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
                      return GestureDetector(
                        onTap: () {
                          controller.onTapComunication(list[index],
                              fromHome: false);
                        },
                        child: ComunicationWidget(
                          comunication: list[index],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
