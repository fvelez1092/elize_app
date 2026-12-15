import 'package:elize/app/data/models/personal/partial_curse_response_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SubjetCarWidget extends StatelessWidget {
  const SubjetCarWidget({super.key, required this.clase});
  final Clase clase;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Get.theme.colorScheme.surface,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(clase.asignatura!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  const SizedBox(height: 5),
                  Text(clase.docente!, style: TextStyle(fontSize: 12, color: Get.theme.colorScheme.onSecondary)),
                  if (clase.descripcionClase != null) const SizedBox(height: 5),
                  if (clase.descripcionClase != null)
                    Text("clase.descripcionClase!",
                        style: TextStyle(fontSize: 12, color: Get.theme.colorScheme.onSecondary)),
                  const SizedBox(height: 10),
                ],
              )),
          // Text(clase.),
          Divider(
            height: 1,
            thickness: 1,
            color: Get.theme.colorScheme.inverseSurface,
          ),
          const SizedBox(height: 10),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              children: [Icon(Icons.woman), Text("10"), SizedBox(width: 5), Icon(Icons.man), Text("12")],
            ),
          )
        ],
      ),
    );
  }
}
