import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/personal/partial_curse_response_model.dart';
import 'package:elize/app/modules/personal/home-personal/controllers/home_personal_controller.dart';
import 'package:elize/app/modules/personal/personal-classroom/widgets/card_curse_widget.dart';
import 'package:elize/app/modules/personal/personal-classroom/widgets/skeleton_widget.dart';
import 'package:elize/app/modules/personal/widgets/period_partial_widget.dart';
import 'package:elize/app/modules/widgets/search_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
// import 'package:skeletons/skeletons.dart';

import '../controllers/personal_classroom_controller.dart';

class PersonalClassRoomView extends GetView<PersonalClassRoomController> {
  PersonalClassRoomView({super.key});
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var homeController = Get.find<HomePersonalController>();
    return Padding(
      padding: GlobalMemory.to.padding,
      child: Column(
        children: [
          PeriodPartialWidget(
              selectedPartial: controller.partialSelectedText,
              isLoading: Get.find<HomePersonalController>().isLoadingDP),
          SizedBox(height: GlobalMemory.to.padding.right),
          SearchWidget(
            controller: searchController,
            onSearchChanged: onSearchChanged,
            clearSearch: cleanSearch,
            isSearching: controller.isLoading,
            isOffline: true,
          ),
          // SizedBox(height: Get.height < 750 ? 4 : 5),
          Expanded(
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Skeletonizer(
                enabled: homeController.isLoadingDP.value,
                // skeleton: const SkeletonWidget(),

                child: Obx(
                  () => homeController.isLoadingDP.value
                      ? const SkeletonWidget()
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          // ignore: invalid_use_of_protected_member
                          children: _buildList(
                              // ignore: invalid_use_of_protected_member
                              cursosParalelos: controller.cursosParalelosView.value,
                              cursos: controller.dataPartial?.cursos ?? []),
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

    list.add(
      SizedBox(height: GlobalMemory.to.padding.right),
    );

    for (var item in cursosView) {
      var cursesParaleloFilteredByCurse = cursosParalelos.where((element) => element.idCurso == item.idCurso).toList();
      var text = Text(item.nombre ?? "sin nombre",
          style: TextStyle(
              fontSize: Get.height < 750 ? 14 : 16,
              fontWeight: FontWeight.w600,
              color: Get.theme.colorScheme.primaryContainer));

      list.add(text);
      // spacing
      list.add(const SizedBox(
        height: 10,
      ));
      for (var item2 in cursesParaleloFilteredByCurse) {
        var subjects = controller.dataPartial?.clases
                ?.where((element) => element.idCursoParalelo == item2.idCursoParalelo)
                .toList() ??
            <Clase>[];
        list.add(
          Container(
            margin: !(cursesParaleloFilteredByCurse.indexOf(item2) == cursesParaleloFilteredByCurse.length - 1)
                ? EdgeInsets.only(bottom: GlobalMemory.to.padding.right)
                : null,
            child: CardCurseWidget(
              curse: item2,
              subjects: subjects,
            ),
          ),
        );
        // list.add(SizedBox(
        //   height: GlobalMemory.to.padding.right,
        // ));
      }
      list.add(
        SizedBox(height: GlobalMemory.to.padding.right),
      );
    }
    return list;
  }

  void onSearchChanged({bool first = false}) {
    // filtrar por nombre
    // if (!first) return;

    controller.cursosParalelosView.value = controller.dataPartial?.cursosParalelos
            ?.where((element) =>
                element.cursoParalelo?.toLowerCase().contains(searchController.text.toLowerCase()) ?? false)
            .toList() ??
        <CursoParalelo>[];
  }

  void cleanSearch() {
    searchController.clear();
    Get.focusScope!.unfocus();
    controller.cursosParalelosView.value = controller.dataPartial?.cursosParalelos ?? <CursoParalelo>[];
    // quitar el foco
    // clear focus and close keyboard
  }
}
