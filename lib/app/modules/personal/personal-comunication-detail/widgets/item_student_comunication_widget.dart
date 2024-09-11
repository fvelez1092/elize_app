import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ItemStudentComunicationWidget extends StatelessWidget {
  const ItemStudentComunicationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          CircleAvatar(
            radius: Get.height < 700
                ? 20
                : Get.height < 750
                    ? 22
                    : 24,
            backgroundColor: Colors.grey,
            child: const Icon(
              Icons.person,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 7),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Nombre del estudiante",
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Get.theme.colorScheme.onPrimary,
                    fontSize: Get.height < 700
                        ? 12
                        : Get.height < 750
                            ? 13
                            : 14,
                    height: 1.2),
              ),
              // SizedBox(height: 5),
              Text(
                "Curso",
                style: TextStyle(
                    color: Get.theme.colorScheme.onSecondary,
                    fontSize: Get.height < 700
                        ? 10
                        : Get.height < 750
                            ? 11
                            : 12,
                    height: 1.2),
              ),
              // represnetante
              Text(
                "Nombre del representante",
                style: TextStyle(
                    color: Get.theme.colorScheme.onPrimary,
                    fontSize: Get.height < 700
                        ? 10
                        : Get.height < 750
                            ? 11
                            : 12,
                    height: 1.2),
              ),
              // fecha enq ue vio la com
              Text(
                "Fecha de visualización",
                style: TextStyle(
                    color: Get.theme.colorScheme.onPrimaryContainer,
                    fontSize: Get.height < 700
                        ? 8
                        : Get.height < 750
                            ? 9
                            : 10,
                    height: 1.2),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
