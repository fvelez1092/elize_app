import 'dart:io';

import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/representative/bank_response_model.dart';
import 'package:elize/app/data/models/representative/payment_type_response_model.dart';
import 'package:elize/app/data/providers/representative/bank_provider.dart';
import 'package:elize/app/data/providers/representative/pay_register_provider.dart';
import 'package:elize/app/data/providers/representative/payment_type_provider.dart';
import 'package:elize/app/modules/representative/collecting/controllers/collecting_controller.dart';
import 'package:elize/app/modules/representative/pay-detail/controllers/pay_detail_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

class PayRegisterController extends GetxController {
  final valueTypePay = "0".obs;
  final typePay = <PaymentType>[].obs;

  final valueBanc = "0".obs;
  final banksEntity = <Bank>[].obs;

  TextEditingController codeComprobante = TextEditingController();
  DateTime? datePay;
  final dateText = "".obs;

  File? file;
  final nameFile = "".obs;

  final isLoading = false.obs;

  BankProvider bp;
  PaymentTypeProvider ptp;

  PayRegisterProvider prp;

  PayRegisterController(
      {required this.bp, required this.ptp, required this.prp});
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
    if (codeComprobante.text.isEmpty) {
      showSnackBar("Ingrese el código del comprobante",
          type: TypeSnackBar.error);
      return;
    }
    if (dateText.value.isEmpty || datePay == null) {
      showSnackBar("Ingrese la fecha del comprobante",
          type: TypeSnackBar.error);
      return;
    }
    if (file == null) {
      showSnackBar("Ingrese el comprobante", type: TypeSnackBar.error);
      return;
    }
    await EasyLoading.show(
      dismissOnTap: false,
      status: 'Cargando...',
      maskType: EasyLoadingMaskType.black,
    );
    if (isLoading.value) return;
    isLoading.value = true;
    DateTime now = DateTime.now();
    CollectingController cc = Get.find();
    PayDetailController pdc = Get.find();
    Map<String, dynamic> payType = {
      "id": DateFormat("yyyy-MM-dd HH:mm:ss").format(now),
      "tarjeta": "NINGUNA",
      "idtarjeta": "9",
      "idtipo": typePay[int.parse(valueTypePay.value)].id,
      "tipo": typePay[int.parse(valueTypePay.value)].tipo,
      "idbanco": banksEntity[int.parse(valueBanc.value)].id,
      "banco": banksEntity[int.parse(valueBanc.value)].nombre,
      "codigo": codeComprobante.text,
      "valor": pdc.total,
      "fecha": DateFormat("yyyy-MM-dd HH:mm:ss").format(datePay!),
      "name": nameFile.value,
    };
    // print(body);
    try {
      var response = await prp.registerPay(
        idCliente: cc.data!.id,
        tipoPago: payType,
        productos: pdc.mysProductsDetails,
        descuento: pdc.disscount,
        pago: pdc.total,
        fechaMovimiento: DateFormat("yyyy-MM-dd HH:mm:ss").format(datePay!),
        celularFactura: cc.data!.datosFacturacion?.celular,
        correoFactura: cc.data!.datosFacturacion?.correo,
        direccioFactura: cc.data!.datosFacturacion?.direccionVivienda,
        nombresFactura: cc.data!.datosFacturacion == null
            ? null
            : "${cc.data!.datosFacturacion!.apellidoPaterno} ${cc.data!.datosFacturacion!.apellidoMaterno} ${cc.data!.datosFacturacion!.nombres}",
        file: file!,
        token: dashboardController.modules.token,
        idPersonaEstudiante:
            dashboardController.representativeSelected!.idpersonaEstudiante,
      );
      if (response.ok) {
        await cc.refresPage();
        Get.back();
        Get.back();
        showSnackBar(response.observacion, type: TypeSnackBar.success);
      } else {
        showSnackBar(response.observacion, type: TypeSnackBar.error);
      }
    } catch (e, s) {
      showSnackBar("Error al registrar el pago", type: TypeSnackBar.error);
      saveError(
          action: "post",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "registerPay collecting repre",
          token: dashboardController.modules.token);
    } finally {
      EasyLoading.dismiss();
      isLoading.value = false;
    }
    // if(response["ok"]){
    //   showSnackBar("Pago registrado correctamente", type: TypeSnackBar.success);
    //   Get.back();
    // }else{
    //   showSnackBar("Error al registrar el pago", type: TypeSnackBar.error);
    // }
  }

  Future<void> fetchBanks() async {
    try {
      var result = await bp.getbanks(
        token: dashboardController.modules.token,
        idPersonaEstudiante:
            dashboardController.representativeSelected!.idpersonaEstudiante,
      );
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
    } catch (e, s) {
      // logger.e(e);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "fetchBanks pay_register_controller repre",
          token: dashboardController.modules.token);
    }
  }

  Future<void> fetchPaymentsType() async {
    try {
      var result = await ptp.getPaymentsType(
        token: dashboardController.modules.token,
        idPersonaEstudiante:
            dashboardController.representativeSelected!.idpersonaEstudiante,
      );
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
    } catch (e, s) {
      // logger.e(e);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "fetchPaymentsType pay_register_controller repre",
          token: dashboardController.modules.token);
    }
  }

  void pickFiles({FilePickerResult? result, XFile? imageCamera}) async {
    if (result != null) {
      file = File(result.files.single.path!);
      nameFile.value = result.files.single.name;
    }
    if (imageCamera != null) {
      file = File(imageCamera.path);
      nameFile.value = imageCamera.name;
      // totalWeight += File(imageCamera.path).lengthSync();
      // if ((totalWeight + totalWeight) > maxWeight) {
      //   showModal(
      //       "Error",
      //       "has superado el peso máximo permitido de ${maxWeight / 1024 / 1024} MB. "
      //           "Elimina algunos archivos por favor.");
      // }
    }
  }

  void deleteFile() {
    file = null;
    nameFile.value = "";
  }
}
