import 'package:elize/app/data/models/personal/partial_curse_response_model.dart';
import 'package:elize/app/modules/personal/home-personal/controllers/home_personal_controller.dart';
import 'package:elize/app/modules/personal/personal-activitie/widgets/card_curse_widget.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/personal_activitie_controller.dart';

class PersonalActivitieView extends GetView<PersonalActivitieController> {
  const PersonalActivitieView({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = Get.find<HomePersonalController>();
    return Obx(
      () => controller.isLoadingc.value
          ? const CircularProgressIndicator()
          : BodyWidget(
              children: _buildList(),
            ),
    );
  }

  List<Widget> _buildList() {
    List<Widget> list = [];
    var data = Get.find<HomePersonalController>().dataPartial;
    var cursosParalelos = data?.cursosParalelos;
    // for (var i = 0; i < cursosParalelos.length; i++) {
    //   var item = cursosParalelos[i];
    //   list.add(Text(item.cursoParalelo ?? 'no hay data'));
    // }
    for (var item in cursosParalelos ?? <CursoParalelo>[]) {
      var totalSubject = data?.clases?.where((element) => element.idCursoParalelo == item.idCursoParalelo).length ?? 0;
      list.add(
        CardCurseWidget(
          curse: item,
          totalSubject: totalSubject,
        ),
      );
    }
    return list;
  }
}
