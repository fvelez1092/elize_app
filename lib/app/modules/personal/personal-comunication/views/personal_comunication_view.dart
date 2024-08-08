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
      child: Column(
        children: [
          SelectTabWidget(
            isFirstActivate: controller.isActive,
            items: const [
              "Representante",
              "Personal",
            ],
          ),
          SizedBox(height: GlobalMemory.to.padding.left),
          FilterWidget(items: itemsFilter()),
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
                sc: controller.isActive.value == 0 ? controller.scrollController1 : controller.scrollController2,
                isRepre: controller.isActive.value == 0,
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> itemsFilter() {
    return [
      BoxFilterWidget(
        text: "Categoría",
        onTap: () => modalBottomSelectItems(
          Get.context,
          list: controller.fcategories,
          title: "categorías",
        ),
      ),
      BoxFilterWidget(
        text: "Tipos",
        onTap: () => modalBottomSelectItems(
          Get.context,
          list: controller.ftypes,
          title: "Tipos",
        ),
      ),
      BoxFilterWidget(
        text: "Prioridad",
        onTap: () => modalBottomSelectItems(
          Get.context,
          list: controller.fpriorities,
          title: "Prioridad",
        ),
      ),
      BoxFilterWidget(
        text: "Archivos",
        onTap: () => modalBottomSelectItems(
          Get.context,
          list: controller.ffiles,
          title: "Archivos",
        ),
      ),
      const BoxFilterWidget(
        text: "Fechas",
      ),
    ];
  }
}
