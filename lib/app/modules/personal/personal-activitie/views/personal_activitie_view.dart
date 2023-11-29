import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/personal_activitie_controller.dart';

class PersonalActivitieView extends GetView<PersonalActivitieController> {
  const PersonalActivitieView({super.key});

  @override
  Widget build(BuildContext context) {
    return BodyWidget(children: _buildList());
  }

  List<Widget> _buildList() {
    List<Widget> list = [];
    var cursosParalelos = controller.data?.cursosParalelos ?? [];
    for (var i = 0; i < cursosParalelos.length; i++) {
      var item = cursosParalelos[i];
      list.add(Text(item.cursoParalelo ?? 'no hay data'));
    }
    return list;
  }
}
