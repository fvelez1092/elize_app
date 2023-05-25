import 'package:elize/app/data/models/made_payments_response_model.dart';
import 'package:elize/app/modules/collecting/controllers/collecting_controller.dart';
import 'package:get/get.dart';

class PayMadeRegisterController extends GetxController {
  late MadePayment madePayment;
  double total=0;
  double disscount=0;
  double subTotal=0;

  @override
  void onInit() {
    madePayment = Get.arguments;
    madePayment.movimientoDetalle.forEach((element) {
      total +=element.pagoReal;
      disscount += double.parse(element.descuento??"0");
    });
    subTotal = total + disscount;
    super.onInit();
  }
}
