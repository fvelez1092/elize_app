import 'package:elize/app/data/models/representative/class_room_response_model.dart';
import 'package:elize/app/data/models/global/modules_response_model.dart';
import 'package:get/get.dart';

class DashboardRoomClassController extends GetxController {
  final selectedIndex = 0.obs;

  late ClassRoom classRoom;
  late List<Module> modulos;
  @override
  void onInit() {
    classRoom = Get.arguments as ClassRoom;
    modulos = [
      Module(
          id: 1,
          modulo: "Resumen",
          icono: "resume",
          gestion: "gestion",
          url: "url",
          menu: true,
          descripcion: "descripcion",
          modulosDetalle: null),
      Module(
          id: 1,
          modulo: "Tareas",
          icono: "task",
          gestion: "gestion",
          url: "url",
          menu: true,
          descripcion: "descripcion",
          modulosDetalle: null),
      Module(
          id: 1,
          modulo: "Actividades",
          icono: "activity",
          gestion: "gestion",
          url: "url",
          menu: true,
          descripcion: "descripcion",
          modulosDetalle: null),
      Module(
          id: 1,
          modulo: "Recursos",
          icono: "resource",
          gestion: "gestion",
          url: "url",
          menu: true,
          descripcion: "descripcion",
          modulosDetalle: null),
    ];
    super.onInit();
  }

  void onItemTapped(int index) {
    selectedIndex.value = index;
  }
  // @override
  // void onReady() {
  //   super.onReady();
  // }

  @override
  void onClose() {}
}
