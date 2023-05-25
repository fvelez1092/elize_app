import 'package:elize/app/modules/collecting/controllers/collecting_controller.dart';
import 'package:get/get.dart';

class PayDetailController extends GetxController {
  late CollectingController collectingController;
  double total=0;
  double disscount=0;
  double subTotal=0;

  @override
  void onInit() {
    collectingController = Get.find<CollectingController>();
    total = collectingController.pays.values
        .map((e) => e)
        .reduce((value, element) => value + element);
    // productos quie estan en pays y en productos
    var products = collectingController.data!.productos.where((element) =>
        collectingController.pays.keys.contains(element.idproducto));
        print(products);
     products.forEach((element) {
      disscount +=element.descuentoMostrarEtiqueta? double.parse(element.descuento): 0;
     });
     subTotal = total + disscount;
    super.onInit();
  }

  @override
  void onClose() {}
}
