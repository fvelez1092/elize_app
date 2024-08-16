import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/personal/personal-comunication/widgets/box_filter_widget.dart';
import 'package:elize/app/modules/personal/personal-comunication/widgets/filter_widget.dart';
import 'package:elize/app/modules/personal/personal-comunication/widgets/list_comunication_personal.dart';
import 'package:elize/app/modules/representative/collecting/widgets/select_tab_widget.dart';
import 'package:elize/app/modules/widgets/modal_botton_personal.dart';
import 'package:elize/app/modules/widgets/search_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/personal_comunication_controller.dart';

class PersonalComunicationView extends GetView<PersonalComunicationController> {
  const PersonalComunicationView({super.key});

  // se puede seleccionar varias categorias

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: GlobalMemory.to.padding,
      child: RefreshIndicator(
        onRefresh: () async {
          controller.page = 1;
          controller.noMoreData = false;
          // controller.fetchActiveTask(isFirst: true);
          if (controller.isPerso.value == 0) {
            controller.fetchComunicationsRepre(
              isFirst: true,
            );
          } else {
            controller.fetchComunicationsPerso(
              isFirst: true,
            );
          }
        },
        child: Column(
          children: [
            SelectTabWidget(
              isFirstActivate: controller.isPerso,
              items: const [
                "Representante",
                "Personal",
              ],
            ),
            SizedBox(height: GlobalMemory.to.padding.left),
            FilterWidget(items: itemsFilter(), isReactive: true),
            SizedBox(height: GlobalMemory.to.padding.left),
            SearchWidget(
              controller: controller.searchController,
              onSearchChanged: controller.onSearchChanged,
              clearSearch: controller.clearSearch,
              isSearching: controller.isLoading,
            ),
            SizedBox(height: GlobalMemory.to.padding.left),
            Expanded(
              child: Obx(
                () => ListComunicationPersonal(
                  sc: controller.isPerso.value == 0 ? controller.scrollController1 : controller.scrollController2,
                  isRepre: controller.isPerso.value == 0,
                  loading: controller.isPerso.value == 0 ? controller.isLoading.value : controller.isLoadingPerso.value,
                  comunications: controller.isPerso.value == 0 ? controller.comunicationsRepre : controller.comunicationsPerso,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> itemsFilter() {
    return [
      Obx(
        () => controller.isPerso.value == 0
            ? BoxFilterWidget(
                text: "Categoría",
                onTap: () => modalBottomSelectItems(
                  Get.context,
                  list: controller.filterComunication?.categoriasRepresentante ?? [],
                  itemSelected: controller.categorySelectedRepre,
                  title: "categorías",
                ),
              )
            : BoxFilterWidget(
                text: "categoria",
                onTap: () => modalBottomSelectItems(
                  Get.context,
                  list: controller.filterComunication?.categoriasPersonal ?? [],
                  itemSelected: controller.categorySelectedPerso,
                  title: "categorías",
                ),
              ),
      ),
      Obx(
        () => controller.isPerso.value == 0
            ? BoxFilterWidget(
                text: "Tipos",
                onTap: () => modalBottomSelectItems(
                  Get.context,
                  list: controller.filterComunication?.tiposRepresentante ?? [],
                  itemSelected: controller.typeSelectedRepre,
                  title: "Tipos",
                ),
              )
            : BoxFilterWidget(
                text: "Tipos",
                onTap: () => modalBottomSelectItems(
                  Get.context,
                  list: controller.filterComunication?.tiposPersonal ?? [],
                  itemSelected: controller.typeSelectedPerso,
                  title: "Tipos",
                ),
              ),
      ),
      BoxFilterWidget(
        text: "Prioridad",
        onTap: () => modalBottomSelectItems(
          Get.context,
          list: controller.filterComunication?.prioridad ?? [],
          itemSelected: controller.prioritySelected,
          title: "Prioridad",
        ),
      ),
      BoxFilterWidget(
        text: "Archivos",
        onTap: () => modalBottomSelectItems(
          Get.context,
          list: controller.filterComunication?.archivos ?? [],
          itemSelected: controller.fileSelected,
          title: "Archivos",
        ),
      ),
      const BoxFilterWidget(
        text: "Fechas",
      ),
    ];
  }
}
