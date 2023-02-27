import 'package:elize_app/app/modules/widgets/alerts.dart';
import 'package:get/get.dart';

class ResetPasswordController extends GetxController {
  final isLoading = false.obs;

  Future<void> resetPassword(String cedula) async {
    isLoading.value = true;
    await 1.delay();
    isLoading.value = false;
    showModal("Recuperar contraseña",
        "Se ha enviado una contraseña temporal al correo registrado. Si no recibió algún mensaje por favor revise su carpeta de spam, o contáctese con su institución para actualizar sus datos.");
  }
}
