import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DontCantSeeNotesWidget extends StatelessWidget {
  const DontCantSeeNotesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width,
      margin: const EdgeInsets.only(top: 10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.warning_amber_rounded,
            size: 50,
            color: Colors.red,
          ),
          const SizedBox(
            height: 10,
          ),
          Text(
            "Sin permiso para visualizar notas",
            style: TextStyle(
              fontSize: Get.height < 750 ? 16 : 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          const Text(
            "Comuníquese con su institución",
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
