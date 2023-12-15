import 'package:elize/app/data/providers/representative/user_provider.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ResetPasswordController extends GetxController {
  final isLoading = false.obs;

  Future<void> resetPassword(String cedula) async {
    // quitar teclado
    // FocusScope.of(Get.context!).unfocus();
    // qutar foco
    if(cedula.isEmpty){
      showSnackBar('Ingrese su número de identificación', type: TypeSnackBar.warning);
      return;
    }
    isLoading.value = true;
    FocusManager.instance.primaryFocus?.unfocus();
    var loginResponse =
        await Get.find<UserProvider>().resetPassword(email: cedula);
    if (loginResponse.ok) {
      Get.back();
      showModal("Recuperar contraseña",
          "Se ha enviado una contraseña temporal al correo registrado. Si no recibió algún mensaje por favor revise su carpeta de spam, o contáctese con su institución para actualizar sus datos.");
    } else {
      showModal("Recuperar contraseña", loginResponse.observacion);
    }

    isLoading.value = false;
  }
}
