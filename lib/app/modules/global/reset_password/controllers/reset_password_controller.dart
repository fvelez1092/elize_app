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
    if (cedula.isEmpty || cedula.length < 6 || cedula.length > 13) {
      showSnackBar('Ingresa el número de identificación correctamente', type: TypeSnackBar.warning);
      return;
    }
    try {
      // si estoy cargando
      if (isLoading.value) return;
      isLoading.value = true;
      FocusManager.instance.primaryFocus?.unfocus();
      var loginResponse = await Get.find<UserProvider>().resetPassword(email: cedula);
      if (loginResponse.ok) {
        Get.back();
        showModal("Recuperar contraseña",
            "Se ha enviado una contraseña temporal al correo registrado. Si no recibió algún mensaje por favor revise su carpeta de spam, o contáctese con su institución para actualizar sus datos.");
      } else {
        showModal("Recuperar contraseña", loginResponse.observacion ?? 'Error al recuperar contraseña');
      }
    } catch (e) {
      showSnackBar('Error al recuperar contraseña', type: TypeSnackBar.error);
    } finally {
      isLoading.value = false;
    }
  }
}
