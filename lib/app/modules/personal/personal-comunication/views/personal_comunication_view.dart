import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/personal/personal-comunication/widgets/box_filter_widget.dart';
import 'package:elize/app/modules/personal/personal-comunication/widgets/filter_widget.dart';
import 'package:elize/app/modules/widgets/modal_botton_personal.dart';
import 'package:elize/app/modules/widgets/search_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/personal_comunication_controller.dart';

class PersonalComunicationView extends GetView<PersonalComunicationController> {
  PersonalComunicationView({super.key});

  // se puede seleccionar varias categorias

  final List<Map> categories = [
    {"id": "0", "name": "Categoría", "selected": true.obs},
    {"id": "1", "name": "Notificaciones", "selected": false.obs},
    {"id": "2", "name": "Comunicados", "selected": false.obs},
    {"id": "3", "name": "Tareas", "selected": false.obs},
    {"id": "4", "name": "Evaluaciones", "selected": false.obs},
    {"id": "5", "name": "Recursos", "selected": false.obs},
  ];

  final List<Map> people = [
    {"id": "0", "name": "De"},
    {"id": "1", "name": "Estudiantes", "selected": true.obs},
    {"id": "2", "name": "Representantes", "selected": false.obs},
  ];

  final people2Selected = "0".obs;
  final List people2 = [
    {"id": "0", "name": "Para", "selected": true.obs},
    {"id": "1", "name": "Estudiantes", "selected": false.obs},
    {"id": "2", "name": "Representantes", "selected": false.obs},
  ];

  final typeSelected = "0".obs;
  final List type = [
    {"id": "0", "name": "Tipo", "selected": true.obs},
    {"id": "1", "name": "Notificaciones", "selected": false.obs},
    {"id": "2", "name": "Comunicados", "selected": false.obs},
    {"id": "3", "name": "Tareas", "selected": false.obs},
    {"id": "4", "name": "Evaluaciones", "selected": false.obs},
    {"id": "5", "name": "Recursos", "selected": false.obs},
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: GlobalMemory.to.padding,
      child: Column(
        children: [
          SearchWidget(
            controller: controller.searchController,
            onSearchChanged: controller.onSearchChanged,
            clearSearch: controller.clearSearch,
            isSearching: controller.isLoading,
          ),
          SizedBox(height: Get.height < 750 ? 4 : 5),
          FilterWidget(items: itemsFilter()),
          // Expanded(
          //   child: ListComunicationsWidget(
          //     list: const [],
          //     isLoading: controller.isLoading,
          //     onRefresh: controller.fetchActiveTask,
          //     onSearchChanged: controller.onSearchChanged,
          //     clearSearch: controller.clearSearch,
          //     searchcontroller: controller.searchController,
          //     // scrollController: controller.scrollController,
          //     titledontData: "Sin comunicaciones no leídas",
          //     subtitleDontData: "¡Genial!, no tienes comunicaciones por leer",
          //     urlSvgDontData: 'assets/svgs/si-comunication.svg',
          //   ),
          // )
        ],
      ),
    );
  }

  List<Widget> itemsFilter() {
    return [
      InkWell(
          onTap: () => modalBottomSelectItems(
                Get.context,
                list: categories,
                title: "categorias",
              ),
          child: SizedBox(width: Get.width * 0.26, child: const BoxFilterWidget(text: "Categoría"))),
      SizedBox(width: Get.width * 0.18, child: const BoxFilterWidget(text: "De")),
      SizedBox(width: Get.width * 0.20, child: const BoxFilterWidget(text: "Para")),
      SizedBox(width: Get.width * 0.20, child: const BoxFilterWidget(text: "Tipo")),
      SizedBox(width: Get.width * 0.26, child: const BoxFilterWidget(text: "Prioridad")),
    ];
  }
}
