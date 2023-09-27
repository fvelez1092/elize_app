import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateActivitieController extends GetxController {
  final isLoading  = false.obs;

  final subjectSelected = "0".obs;

  List subjects = [
    {"id": "0", "name": "Seleccione una materia"},
    {"id": "1", "name": "Matematicas"},
    {"id": "2", "name": "Español"},
    {"id": "3", "name": "Ingles"},
    {"id": "4", "name": "Ciencias"},
    {"id": "5", "name": "Sociales"},
    {"id": "6", "name": "Etica"},
    {"id": "7", "name": "Religion"},
    {"id": "8", "name": "Informatica"},
    {"id": "9", "name": "Educacion fisica"},
    {"id": "10", "name": "Artes"},
  ];

  TextEditingController nameActivitie = TextEditingController();

}
