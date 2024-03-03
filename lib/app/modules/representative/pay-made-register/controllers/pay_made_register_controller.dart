import 'package:elize/app/data/models/representative/made_payments_response_model.dart';
import 'package:get/get.dart';

class PayMadeRegisterController extends GetxController {
  late MadePayment madePayment;
  double total=0;
  double disscount=0;
  double subTotal=0;

  @override
  void onInit() {
    madePayment = Get.arguments;
    for (var element in madePayment.movimientoDetalle) {
      total +=element.pagoReal??0;
      disscount +=   element.descuentoProductoMovimiento;
    }
    subTotal = total + disscount;
    super.onInit();
  }
}
