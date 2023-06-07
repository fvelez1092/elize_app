import 'package:elize/app/data/models/class_room_response_model.dart';
import 'package:elize/app/data/models/modules_response_model.dart';
import 'package:get/get.dart';

class DashboardRoomClassController extends GetxController {
  final selectedIndex = 0.obs;

  late final ClassRoom classRoom;
  late List<Module> modulos;
  @override
  void onInit() {
    classRoom = Get.arguments as ClassRoom;
    modulos = [
      Module(
          id: 1,
          modulo: "resume",
          icono: "resume",
          gestion: "gestion",
          url: "url",
          menu: true,
          descripcion: "descripcion",
          modulosDetalle: null),
      Module(
          id: 1,
          modulo: "task",
          icono: "task",
          gestion: "gestion",
          url: "url",
          menu: true,
          descripcion: "descripcion",
          modulosDetalle: null),
      Module(
          id: 1,
          modulo: "activity",
          icono: "activity",
          gestion: "gestion",
          url: "url",
          menu: true,
          descripcion: "descripcion",
          modulosDetalle: null),
      Module(
          id: 1,
          modulo: "resource",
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
