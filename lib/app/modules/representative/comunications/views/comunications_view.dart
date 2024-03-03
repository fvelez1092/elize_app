import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/representative/collecting/widgets/select_tab_widget.dart';
import 'package:elize/app/modules/representative/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/representative/comunications/widgets/list_comunications_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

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
              "No leídas",
              "Leídas",
            ],
          ),
          SizedBox(
            height: Get.height < 750 ? 7 : 10,
          ),
          Expanded(
            child: Obx(
              () => controller.isActive.value == 0
                  ? ListComunicationsWidget(
                      // ignore: invalid_use_of_protected_member
                      list: controller.coonicationsDontRead.value,
                      // list: const [],
                      isLoading: controller.isLoading,
                      onRefresh: controller.fetchActiveTask,
                      onSearchChanged: controller.onSearchChanged,
                      clearSearch: controller.clearSearch,
                      searchcontroller: controller.searchController,
                      scrollController: controller.scrollController,
                      titledontData: "Sin comunicaciones no leídas",
                      subtitleDontData: "¡Genial!, no tienes comunicaciones por leer",
                      urlSvgDontData: 'assets/svgs/si-comunication.svg',
                    )
                  : ListComunicationsWidget(
                      // ignore: invalid_use_of_protected_member
                      list: controller.comunicationsRead.value,
                      isLoading: controller.isLoading2,
                      onRefresh: controller.fetchFinishTask,
                      onSearchChanged: controller.onSearchChanged2,
                      clearSearch: controller.clearSearch2,
                      searchcontroller: controller.searchController2,
                      scrollController: controller.scrollController2,
                      titledontData: "Sin comunicaciones leídas",
                      subtitleDontData: "¡Aún no hay comunicaciones leídas!",
                      urlSvgDontData: 'assets/svgs/no-comunication.svg',
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
