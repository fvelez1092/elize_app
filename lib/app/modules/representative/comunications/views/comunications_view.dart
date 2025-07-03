import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/representative/comunication/representative_filter_comunication_response_model.dart';
import 'package:elize/app/modules/representative/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/representative/comunications/widgets/list_comunications_widget.dart';
import 'package:flutter/material.dart';
import 'package:elize/app/modules/widgets/modal_botton.dart';
import 'package:elize/app/modules/representative/comunications/widgets/representative_filter_widget.dart';
import 'package:elize/app/modules/representative/comunications/widgets/box_filter_widget.dart';
import 'package:get/get.dart';

class RepresentativeComunicationsView extends GetView<ComunicationsController> {
  const RepresentativeComunicationsView({super.key});

  @override
  Widget build(BuildContext context) {
    List<Widget> itemsFilter() {
      return [
        Obx(() => BoxFilterWidget(
            text: 'Estado',
            onTap: () => modalBottomSelectItems(Get.context,
                list: controller.estadosData.isNotEmpty
                    ? controller.estadosData
                    : [
                        Item(id: 0, nombre: "Todos"),
                      ],
                itemSelected: controller.stateSelected,
                title: "Estados",
                onSelectionChanged: (int stateId) =>
                    controller.onStateChanged(stateId)),
            isSelect: controller.stateSelected.value != 0)),
        Obx(() => BoxFilterWidget(
              text: 'Categoría',
              onTap: () => modalBottomSelectItems(Get.context,
                  list: controller.categoriasData.isNotEmpty
                      ? controller.categoriasData
                      : [
                          Item(id: 0, nombre: "Todos"),
                        ],
                  itemSelected: controller.categorySelected,
                  title: "Categorías",
                  onSelectionChanged: (int categoryId) =>
                      controller.onCategoryChanged(categoryId)),
              isSelect: controller.categorySelected.value != 0,
            )),
        Obx(() => BoxFilterWidget(
              text: 'Tipos',
              onTap: () => modalBottomSelectItems(Get.context,
                  list: controller.tiposData.isNotEmpty
                      ? controller.tiposData
                      : [
                          Item(id: 0, nombre: "Todos"),
                        ],
                  itemSelected: controller.typeSelected,
                  title: "Tipos",
                  onSelectionChanged: (int typeId) =>
                      controller.onTypeChanged(typeId)),
              isSelect: controller.typeSelected.value != 0,
            )),
        Obx(() => BoxFilterWidget(
              text: 'Prioridad',
              onTap: () => modalBottomSelectItems(Get.context,
                  list: controller.prioridadData.isNotEmpty
                      ? controller.prioridadData
                      : [
                          Item(id: 0, nombre: "Todos"),
                        ],
                  itemSelected: controller.prioritySelected,
                  title: "Prioridad",
                  onSelectionChanged: (int priorityId) =>
                      controller.onPriorityChanged(priorityId)),
              isSelect: controller.prioritySelected.value != 0,
            )),
        Obx(() => BoxFilterWidget(
              text: 'Archivos',
              onTap: () => modalBottomSelectItems(Get.context,
                  list: controller.archivosData.isNotEmpty
                      ? controller.archivosData
                      : [
                          Item(id: 0, nombre: "Todos"),
                        ],
                  itemSelected: controller.fileSelected,
                  title: "Archivos",
                  onSelectionChanged: (int fileId) =>
                      controller.onFileChanged(fileId)),
              isSelect: controller.fileSelected.value != 0,
            )),
      ];
    }

    return Padding(
      padding: GlobalMemory.to.padding,
      child: Column(
        children: [
          RepresentativeFilterWidget(items: itemsFilter(), isReactive: true),
          SizedBox(
            height: Get.height < 750 ? 7 : 10,
          ),
          Expanded(
            child: ListComunicationsWidget(
              list: controller.allComunications,
              isLoading: controller.isLoading,
              onRefresh: controller.fetchComunications,
              onSearchChanged: controller.onSearchChanged,
              clearSearch: controller.clearSearch,
              searchcontroller: controller.searchController,
              scrollController: controller.scrollController,
              titledontData: "Sin comunicaciones",
              subtitleDontData: "¡No hay comunicaciones disponibles!",
              urlSvgDontData: 'assets/svgs/no-comunication.svg',
            ),
          ),
        ],
      ),
    );
  }
}
