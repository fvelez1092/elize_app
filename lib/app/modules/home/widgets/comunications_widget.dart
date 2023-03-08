import 'package:flutter/material.dart';

import 'package:elize_app/app/modules/widgets/my_title_bar_widget.dart';
import 'package:elize_app/app/modules/home/widgets/comunication_dont_see_widget.dart';
import 'package:elize_app/app/modules/widgets/container_section_widget.dart';

class ComunicationsWidget extends StatelessWidget {
  const ComunicationsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const ContainerSectionWidget(children: [
      MyTitleBarWidget(
        title: "Comunicaciones no leídas",
        // height: 30,
      ),
      SizedBox(
        height: 10,
      ),
      ComunicationDontSeeWidget(
        date1: "JUEVES 13",
        date2: "ENERO 2022",
        subject: "[ANÁLISIS MATEMÁTICO I]]",
        activity: "Actividad aula virtual",
        type: "Comunicacion personalizada...",
      ),
      ComunicationDontSeeWidget(
        date1: "JUEVES 13",
        date2: "ENERO 2022",
        subject: "Matemáticas",
        activity: "Actividad 1",
        type: "Tarea",
      ),
      ComunicationDontSeeWidget(
        date1: "JUEVES 13",
        date2: "ENERO 2022",
        subject: "Matemáticas",
        activity: "Actividad 1",
        type: "Tarea",
      ),
    ]);
  }
}
