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
          if (controller.isPersonal) {
            controller.fetchComunicationsPerso(
              isFirst: true,
            );
          } else {
            controller.fetchComunicationsRepre(
              isFirst: true,
            );
          }
        },
        child: Column(
          children: [
            SelectTabWidget(
                isFirstActivate: controller.isPerso,
                // items: const [
                //   "Representante",
                //   "Personal",
                // ],
                items: controller.aux),
            SizedBox(height: GlobalMemory.to.padding.left),
            Obx(() => controller.isLoadingFilters.value
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(8.0),
                      child: CircularProgressIndicator(),
                    ),
                  )
                : FilterWidget(items: itemsFilter(), isReactive: true)),
            SizedBox(height: GlobalMemory.to.padding.left),
            controller.aux.length == 1
                ? SearchWidget(
                    controller: controller.searchController,
                    onSearchChanged: controller.onSearchChanged,
                    clearSearch: controller.clearSearch,
                    isSearching: controller.isSearchingRepre,
                  )
                : Obx(
                    () => SearchWidget(
                      controller: controller.isPersonal
                          ? controller.searchControllerPerso
                          : controller.searchController,
                      onSearchChanged: controller.isPersonal
                          ? controller.onSearchChangedPerso
                          : controller.onSearchChanged,
                      clearSearch: controller.isPersonal
                          ? controller.clearSearchPerso
                          : controller.clearSearch,
                      isSearching: controller.isPersonal
                          ? controller.isSearchingPerso
                          : controller.isSearchingRepre,
                    ),
                  ),
            SizedBox(height: GlobalMemory.to.padding.left),
            Expanded(
              child: Obx(() => Stack(
                children: [
                   ListComunicationPersonal(
                     sc: !controller.isPersonal
                         ? controller.scrollController1
                         : controller.scrollController2,
                     isPerso: controller.isPersonal,
                     loading: !controller.isPersonal
                         ? controller.isLoadingRepre.value
                         : controller.isLoadingPerso.value,
                     comunications: !controller.isPersonal
                         ? controller.comunicationsRepre
                         : controller.comunicationsPerso,
                     isLoading: !controller.isPersonal
                         ? controller.isLoadingRepre
                         : controller.isLoadingPerso,
                     onRefresh: !controller.isPersonal
                         ? controller.fetchComunicationsRepre
                         : controller.fetchComunicationsPerso,
                   ),
                  // Overlay de loading para cambios de filtro
                  if (controller.isLoadingFilterChange.value)
                    Container(
                      color: Colors.black.withOpacity(0.3),
                      child: const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircularProgressIndicator(color: Colors.white),
                            SizedBox(height: 16),
                            Text(
                              'Aplicando filtros...',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              )),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> itemsFilter() {
    return [
      Obx(
        () => controller.isPersonal
            ? BoxFilterWidget(
                text: "Categoría",
                onTap: () => modalBottomSelectItems(
                  Get.context,
                  list: controller.filterComunication?.categoriasPersonal ?? [],
                  itemSelected: controller.categorySelectedPerso,
                  title: "Categorías",
                ),
                isSelect: controller.categorySelectedPerso.value != 0,
              )
            : BoxFilterWidget(
                text: "Categoría",
                onTap: () => modalBottomSelectItems(
                  Get.context,
                  list:
                      controller.filterComunication?.categoriasRepresentante ??
                          [],
                  itemSelected: controller.categorySelectedRepre,
                  title: "Categorías",
                ),
                isSelect: controller.categorySelectedRepre.value != 0,
              ),
      ),
      Obx(
        () => controller.isPersonal
            ? BoxFilterWidget(
                text: "Tipos",
                onTap: () => modalBottomSelectItems(
                  Get.context,
                  list: controller.filterComunication?.tiposPersonal ?? [],
                  itemSelected: controller.typeSelectedPerso,
                  title: "Tipos",
                ),
                isSelect: controller.typeSelectedPerso.value != 0,
              )
            : BoxFilterWidget(
                text: "Tipos",
                onTap: () => modalBottomSelectItems(
                  Get.context,
                  list: controller.filterComunication?.tiposRepresentante ?? [],
                  itemSelected: controller.typeSelectedRepre,
                  title: "Tipos",
                ),
                isSelect: controller.typeSelectedRepre.value != 0,
              ),
      ),
      Obx(
        () => controller.isPersonal
            ? BoxFilterWidget(
                text: "Prioridad",
                onTap: () => modalBottomSelectItems(
                  Get.context,
                  list: controller.filterComunication?.prioridad ?? [],
                  itemSelected: controller.prioritySelectedPerso,
                  title: "Prioridad",
                ),
                isSelect: controller.prioritySelectedPerso.value != 0,
              )
            : BoxFilterWidget(
                text: "Prioridad",
                onTap: () => modalBottomSelectItems(
                  Get.context,
                  list: controller.filterComunication?.prioridad ?? [],
                  itemSelected: controller.prioritySelectedRepre,
                  title: "Prioridad",
                ),
                isSelect: controller.prioritySelectedRepre.value != 0,
              ),
      ),
      Obx(
        () => controller.isPersonal
            ? BoxFilterWidget(
                text: "Archivos",
                onTap: () => modalBottomSelectItems(
                  Get.context,
                  list: controller.filterComunication?.archivos ?? [],
                  itemSelected: controller.fileSelectedPerso,
                  title: "Archivos",
                ),
                isSelect: controller.fileSelectedPerso.value != 0,
              )
            : BoxFilterWidget(
                text: "Archivos",
                onTap: () => modalBottomSelectItems(
                  Get.context,
                  list: controller.filterComunication?.archivos ?? [],
                  itemSelected: controller.fileSelectedRepre,
                  title: "Archivos",
                ),
                isSelect: controller.fileSelectedRepre.value != 0,
              ),
      ),
      // const BoxFilterWidget(
      //   text: "Fechas",
      //   isSelect: false,
      // ),
    ];
  }
}
