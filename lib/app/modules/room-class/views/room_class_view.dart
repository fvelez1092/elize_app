import 'package:elize_app/app/data/global_memory.dart';
import 'package:elize_app/app/modules/room-class/widgets/subject_card_widget.dart';
import 'package:elize_app/app/modules/widgets/container_section_widget.dart';
import 'package:elize_app/app/modules/widgets/my_title_bar_widget.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/room_class_controller.dart';

class RoomClassView extends GetView<RoomClassController> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            height: 10,
          ),
          Text(GlobalMemory.to.institution.institucion,
              style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: Get.theme.colorScheme.onPrimary),
              textAlign: TextAlign.end),
          SizedBox(
            height: 10,
          ),
          ContainerSectionWidget(
            children: [
              MyTitleBarWidget(
                title: "Aula de clases",
                // height: 30,
              ),
              SizedBox(
                height: 15,
              ),
              SubjectCardWidget(
                subject: "ANÁLISIS MATEMÁTICO I ",
                teacher: "MARTIN LUTHER KING",
                countActivities: "10",
                conutActivitiesActive: 5,
                countActivitiesPending: 1,
              ),
              SizedBox(
                height: 15,
              ),
              SubjectCardWidget(
                subject: "Matemáticas",
                teacher: "Juan Pérez",
                countActivities: "10",
                conutActivitiesActive: 5,
                countActivitiesPending: 0,
              ),
              SizedBox(
                height: 15,
              ),
              SubjectCardWidget(
                subject: "Matemáticas",
                teacher: "Juan Pérez",
                countActivities: "10",
                conutActivitiesActive: 5,
                countActivitiesPending: 0,
              ),
              SizedBox(
                height: 15,
              ),
              SubjectCardWidget(
                subject: "Matemáticas",
                teacher: "Juan Pérez",
                countActivities: "10",
                conutActivitiesActive: 5,
                countActivitiesPending: 0,
              ),
              SizedBox(
                height: 15,
              ),
              SubjectCardWidget(
                subject: "Matemáticas",
                teacher: "Juan Pérez",
                countActivities: "10",
                conutActivitiesActive: 5,
                countActivitiesPending: 0,
              ),
              SizedBox(
                height: 15,
              ),
              SubjectCardWidget(
                subject: "Matemáticas",
                teacher: "Juan Pérez",
                countActivities: "10",
                conutActivitiesActive: 5,
                countActivitiesPending: 0,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
