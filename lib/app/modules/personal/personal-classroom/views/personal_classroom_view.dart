import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/personal/partial_curse_response_model.dart';
import 'package:elize/app/modules/personal/home-personal/controllers/home_personal_controller.dart';
import 'package:elize/app/modules/personal/personal-classroom/widgets/card_curse_widget.dart';
import 'package:elize/app/modules/personal/personal-classroom/widgets/skeleton_widget.dart';
import 'package:elize/app/modules/widgets/search_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletons/skeletons.dart';

import '../controllers/personal_classroom_controller.dart';

class PersonalClassRoomView extends GetView<PersonalClassRoomController> {
  PersonalClassRoomView({super.key});
  final TextEditingController searchController = TextEditingController();
  final HomePersonalController homePersonalController = Get.find<HomePersonalController>();

  @override
  Widget build(BuildContext context) {
    var homeController = Get.find<HomePersonalController>();

    return Padding(
      padding: GlobalMemory.to.padding,
      child: Column(
        children: [
          SearchWidget(
            controller: searchController,
            onSearchChanged: onSearchChanged,
            clearSearch: cleanSearch,
            isSearching: controller.isLoading,
          ),
          SizedBox(height: Get.height < 750 ? 4 : 5),
          Expanded(
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Obx(
                () => Skeleton(
                  isLoading: homeController.isLoadingc.value,
                  skeleton: const SkeletonWidget(),
                  child: Obx(
                    () => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      // ignore: invalid_use_of_protected_member
                      children: _buildList(
                          // ignore: invalid_use_of_protected_member
                          cursosParalelos: homePersonalController.cursosParalelosView.value,
                          cursos: homePersonalController.dataPartial?.cursos ?? []),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildList({required List<CursoParalelo> cursosParalelos, required List<Curso> cursos}) {
    List<Widget> list = [];
    // filtrar por search
    // solo dejar los cursos que tengan paralelos
    var cursosView =
        cursos.where((element) => cursosParalelos.any((element2) => element2.idCurso == element.idCurso)).toList();
    // onSearchChanged();

    for (var item in cursosView) {
      var cursesParaleloFilteredByCurse = cursosParalelos.where((element) => element.idCurso == item.idCurso).toList();
      var text = Text(item.nombre ?? "sin nombre",
          style: TextStyle(
              fontSize: Get.height < 750 ? 13 : 15,
              fontWeight: FontWeight.w600,
              color: Get.theme.colorScheme.onSecondary));
      list.add(const SizedBox(
        height: 10,
      ));
      list.add(text);
      // spacing
      list.add(const SizedBox(
        height: 20,
      ));
      for (var item in cursesParaleloFilteredByCurse) {
        var totalSubject = homePersonalController.dataPartial?.clases
                ?.where((element) => element.idCursoParalelo == item.idCursoParalelo)
                .length ??
            0;
        list.add(
          CardCurseWidget(
            curse: item,
            totalSubject: totalSubject,
          ),
        );
      }
    }
    return list;
  }

  void onSearchChanged({bool first = false}) {
    // filtrar por nombre
    // if (!first) return;
    controller.isLoading.value = true;
    homePersonalController.cursosParalelosView.value = homePersonalController.dataPartial?.cursosParalelos
            ?.where((element) =>
                element.cursoParalelo?.toLowerCase().contains(searchController.text.toLowerCase()) ?? false)
            .toList() ??
        <CursoParalelo>[];
    controller.isLoading.value = false;
  }

  void cleanSearch() {
    homePersonalController.cursosParalelosView.value =
        homePersonalController.dataPartial?.cursosParalelos ?? <CursoParalelo>[];
    // quitar el foco
    FocusScope.of(Get.context!).unfocus();
    searchController.clear();
  }
}
