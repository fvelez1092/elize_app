import 'package:elize/app/data/models/modules_response_model.dart';
import 'package:get/get.dart';

class DashboardRoomClassController extends GetxController {
  final selectedIndex = 0.obs;
  late List<Module> modulos;
  @override
  void onInit() {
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
