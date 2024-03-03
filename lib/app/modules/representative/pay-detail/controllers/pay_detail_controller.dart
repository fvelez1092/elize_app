import 'dart:convert';

import 'package:elize/app/data/models/representative/collecting_response_model.dart';
import 'package:elize/app/modules/representative/collecting/controllers/collecting_controller.dart';
import 'package:get/get.dart';

class PayDetailController extends GetxController {
  late CollectingController collectingController;
  double total = 0;
  double disscount = 0;
  double subTotal = 0;
  late List<Producto> mysProductsDetails;

  @override
  void onInit() {
    collectingController = Get.find<CollectingController>();
    total = collectingController.pays.values.map((e) => e).reduce((value, element) => value + element);
    // productos quie estan en pays y en productos
    // crear una lista totalmente nueva que no tenga nada que ver con la lista de productos
    // productos =
    var productos = List<Producto>.from(collectingController.data!.productos
        .where((element) => collectingController.pays.keys.contains(element.idproducto))
        .toList());
    mysProductsDetails = productosFromJson(jsonEncode(productos));
    // print(products);

    // for (var element in products) {
    //   element.deudaRestante =1000;
    // }
    for (var element in mysProductsDetails) {
      element.descuento = element.descuentoMostrarEtiqueta && element.estado == "PENDIENTE"
          ? element.descuento is String
              ? double.parse(element.descuento)
              : element.descuento
          : 0;
      element.pagoReal = collectingController.pays[element.idproducto]!;
      element.pagoReal2 = collectingController.pays[element.idproducto]!;
      element.deudaRestante2 = element.deuda - collectingController.pays[element.idproducto]!;
      element.deuda = element.estado == "PENDIENTE" ? (element.deudaReal ?? 0) : element.deudaRestante;
      element.deudaRestante = element.deuda - collectingController.pays[element.idproducto]!;
      element.pago.add({"valor": collectingController.pays[element.idproducto]!, "fecha": DateTime.now().microsecond});
      disscount += element.descuentoMostrarEtiqueta && element.estado == "PENDIENTE"
          ? element.descuento is String
              ? double.parse(element.descuento)
              : element.descuento
          : 0;
    }
    subTotal = total + disscount;
    super.onInit();
  }

  @override
  void onClose() {}
}
