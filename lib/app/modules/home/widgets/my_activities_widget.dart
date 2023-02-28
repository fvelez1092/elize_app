import 'package:flutter/material.dart';

import 'package:elize_app/app/modules/widgets/my_title_bar_widget.dart';
import 'package:elize_app/app/modules/home/widgets/comunication_dont_see_widget.dart';

class MyActivitiesWidget extends StatelessWidget {
  const MyActivitiesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      // margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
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

          
        ],
          
      ),
    );
  }

 
}
