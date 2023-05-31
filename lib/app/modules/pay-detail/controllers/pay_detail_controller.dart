import 'package:elize/app/data/models/collecting_response_model.dart';
import 'package:elize/app/modules/collecting/controllers/collecting_controller.dart';
import 'package:get/get.dart';

class PayDetailController extends GetxController {
  late CollectingController collectingController;
  double total = 0;
  double disscount = 0;
  double subTotal = 0;
  late List<Producto> products;

  @override
  void onInit() {
    collectingController = Get.find<CollectingController>();
    total = collectingController.pays.values
        .map((e) => e)
        .reduce((value, element) => value + element);
    // productos quie estan en pays y en productos
    products = List.from(collectingController.data!.productos.where((element) =>
        collectingController.pays.keys.contains(element.idproducto)));
    print(products);
    for (var element in products) {
      element.pagoReal= collectingController.pays[element.idproducto]!;
      element.pagoReal2 = collectingController.pays[element.idproducto]!;
      element.deudaRestante2 = element.deuda - collectingController.pays[element.idproducto]!;
      element.pago.add({"valor": collectingController.pays[element.idproducto]!, "fecha": DateTime.now().microsecond})  ;
      disscount += element.descuentoMostrarEtiqueta && element.estado =="PENDIENTE"
          ? double.parse(element.descuento)
          : 0;
    }
    subTotal = total + disscount;
    super.onInit();
  }

  @override
  void onClose() {}
}
