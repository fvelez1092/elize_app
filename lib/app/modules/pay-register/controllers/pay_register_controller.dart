import 'dart:io';

import 'package:elize/app/data/models/bank_response_model.dart';
import 'package:elize/app/data/models/payment_type_response_model.dart';
import 'package:elize/app/data/providers/bank_provider.dart';
import 'package:elize/app/data/providers/pay_register_provider.dart';
import 'package:elize/app/data/providers/payment_type_provider.dart';
import 'package:elize/app/modules/collecting/controllers/collecting_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PayRegisterController extends GetxController {
  final valueTypePay = "0".obs;
  final typePay = <PaymentType>[].obs;

  final valueBanc = "0".obs;
  final banksEntity = <Bank>[].obs;

  TextEditingController codeComprobante = TextEditingController();
  TextEditingController dateComprobante = TextEditingController();

  File? file;
  final nameFile = "".obs;

  BankProvider bp;
  PaymentTypeProvider ptp;

  PayRegisterProvider prp;

  PayRegisterController({required this.bp, required this.ptp, required this.prp});
  @override
  void onInit() {
    Future.wait([
      fetchBanks(),
      fetchPaymentsType(),
    ]);
    super.onInit();
  }

  @override
  void onClose() {}

  Future<void> registerPay() async {
     if(codeComprobante.text.isEmpty){
      showSnackBar("Ingrese el código del comprobante", type: TypeSnackBar.error);
      return;
    }
    if(dateComprobante.text.isEmpty){
      showSnackBar("Ingrese la fecha del comprobante", type: TypeSnackBar.error);
      return;
    }
    if(file == null){
      showSnackBar("Ingrese el comprobante", type: TypeSnackBar.error);
      return;
    }

    var body = {
      "idTipoPago": typePay[int.parse(valueTypePay.value)].id,
      "idEntidadBancaria": banksEntity[int.parse(valueBanc.value)].id,
      "codigoComprobante": codeComprobante.text,
      "fechaComprobante": dateComprobante.text,
      "archivoComprobante": file
    };
    CollectingController cc = Get.find();
    print(body);
    // var response =await prp.registerPay(
    //   cliente:cc.data!.cliente,
    //   productos: 
    // );
    // print(response);
    // if(response["ok"]){
    //   showSnackBar("Pago registrado correctamente", type: TypeSnackBar.success);
    //   Get.back();
    // }else{
    //   showSnackBar("Error al registrar el pago", type: TypeSnackBar.error);
    // }
  }

  Future<void> fetchBanks() async {
    try {
      var result = await bp.getbanks(token: dashboardController.modules.token);
      if (result.ok) {
        banksEntity.value = result.datos!;
        try {
          valueBanc.value =
              result.datos!.indexWhere((element) => element.id == 3).toString();
        } catch (e) {
          valueBanc.value = "0";
        }
      }
      // ignore: empty_catches
    } catch (e) {
      print(e);
    }
  }

  Future<void> fetchPaymentsType() async {
    try {
      var result =
          await ptp.getPaymentsType(token: dashboardController.modules.token);
      if (result.ok) {
        typePay.value = result.datos!;
        
        try {
          valueTypePay.value =
              result.datos!.indexWhere((element) => element.id == 3).toString();
        } catch (e) {
          valueBanc.value = "0";
        }
      }
      // ignore: empty_catches
    } catch (e) {
      print(e);
    }
  }

  void pickFiles() async {
    FilePickerResult? result;
    try {
      result = await FilePicker.platform.pickFiles(allowMultiple: false);
    } catch (e) {
      // if (kDebugMode) {
      //   print(e);
      // }
    }

    if (result != null) {
      file = File(result.files.single.path!);
      nameFile.value = result.files.single.name;
      // print(file!.path);
    } else {
      // User canceled the picker
    }
  }

  void deleteFile() {
    file = null;
    nameFile.value = "";
  }
}
