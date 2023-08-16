import 'dart:io';

import 'package:elize/app/modules/room-class/controllers/room_class_controller.dart';
import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';

class JustificationRegisterController extends GetxController {
  final isLoading = false.obs;

  final listTipoJustificativa = [
    {"name": "todo el dia", "id": "1"},
    {"name": "por clases", "id": "2"},
  ];

  late List<Map> listRoomclass;

  // array obx para guardar las clases seleccionadas
  final classSelected = <Map>[].obs;

  final tipoJustificacionSelected = "0".obs;

  final files = <File>[].obs;

  @override
  void onInit() {
    listRoomclass =
        Get.find<RoomClassController>().list.map((element) => {"name": element.asignatura, "id": element.id}).toList();
    super.onInit();
  }

  void pickFiles() async {
    FilePickerResult? result;
    try {
      result = await FilePicker.platform.pickFiles(allowMultiple: true);
    } catch (e) {
      // if (kDebugMode) {
      //   print(e);
      // }
    }

    if (result != null) {
      files.addAll(result.paths.map((path) => File(path!)));
      // print(file!.path);
    } else {
      // User canceled the picker
    }
  }

  void removeFile(File file) {
    files.remove(file);
  }

  Future<void> registerJustification() {
    isLoading.value = true;
    return Future.delayed(const Duration(seconds: 2)).then((value) => isLoading.value = false);
  }
}
