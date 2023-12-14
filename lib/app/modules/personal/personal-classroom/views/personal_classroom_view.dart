import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/personal/partial_curse_response_model.dart';
import 'package:elize/app/modules/personal/home-personal/controllers/home_personal_controller.dart';
import 'package:elize/app/modules/personal/personal-classroom/widgets/card_curse_widget.dart';
import 'package:elize/app/modules/widgets/search_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletons/skeletons.dart';

import '../controllers/personal_classroom_controller.dart';

class PersonalClassRoomView extends GetView<PersonalClassRoomController> {
  PersonalClassRoomView({super.key});
  final TextEditingController searchController = TextEditingController();
  final HomePersonalController homePersonalController = Get.find<HomePersonalController>();
  final RxList<Curso> cursosView = <Curso>[].obs;
  final RxList<CursoParalelo> cursoParaleloView = <CursoParalelo>[].obs;
  @override
  Widget build(BuildContext context) {
    var controller = Get.find<HomePersonalController>();

    return Padding(
      padding: GlobalMemory.to.padding,
      child: Column(
        children: [
          SearchWidget(
            controller: searchController,
            onSearchChanged: onSearchChanged,
            clearSearch: cleanSearch,
            isSearching: false.obs,
          ),
          SizedBox(height: Get.height < 750 ? 4 : 5),
          Expanded(
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Obx(
                () => Skeleton(
                  isLoading: controller.isLoadingc.value,
                  skeleton: skeleton(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: _buildList(),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Column skeleton() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: Get.width / 4,
          height: 20,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        Container(
          width: Get.width,
          height: 75,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        Container(
          width: Get.width,
          height: 75,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        Container(
          width: Get.width,
          height: 75,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        Container(
          width: Get.width / 4,
          height: 20,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        Container(
          width: Get.width,
          height: 75,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        Container(
          width: Get.width / 4,
          height: 20,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        Container(
          width: Get.width,
          height: 75,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        Container(
          width: Get.width,
          height: 75,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ],
    );
  }

  List<Widget> _buildList() {
    List<Widget> list = [];
    cursosView.value = homePersonalController.dataPartial?.cursos ?? <Curso>[];
    cursoParaleloView.value = homePersonalController.dataPartial?.cursosParalelos ?? <CursoParalelo>[];
    // filtrar por search
    onSearchChanged(first: true);
    // solo dejar los cursos que tengan paralelos
    cursosView.value = cursosView
        .where((element) => cursoParaleloView.any((element2) => element2.idCurso == element.idCurso))
        .toList();

    for (var item in cursosView) {
      var cursesParaleloFilteredByCurse =
          cursoParaleloView.where((element) => element.idCurso == item.idCurso).toList();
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
    if (first) return;
    cursoParaleloView.value = homePersonalController.dataPartial?.cursosParalelos
            ?.where((element) =>
                element.cursoParalelo?.toLowerCase().contains(searchController.text.toLowerCase()) ?? false)
            .toList() ??
        <CursoParalelo>[];
  }

  void cleanSearch() {
    cursoParaleloView.value = homePersonalController.dataPartial?.cursosParalelos ?? <CursoParalelo>[];
    searchController.clear();
  }
}
