import 'package:elize_app/app/data/global_memory.dart';
import 'package:elize_app/app/data/providers/user_provider.dart';
import 'package:elize_app/app/modules/widgets/alerts.dart';
import 'package:elize_app/app/routes/app_pages.dart';
import 'package:get/get.dart';

class ConfirmPasswordController extends GetxController {
  final isLoading = false.obs;
  Future<void> changePasswodr(
      String oldPassword, String newPassword, String repitPassword) async {
    isLoading(true);
    final response = await Get.find<UserProvider>().changePassword(
      idpersona: GlobalMemory.to.instituciones![0].idpersona,
      oldPassword: oldPassword,
      newPassword: newPassword,
      repitaContrasena: repitPassword,
      idinstitucion: GlobalMemory.to.instituciones![0].idinstitucion,
    );
    if (response.ok) {
      Get.offAllNamed(Routes.splash);
      showModal("Bien", "Contraseña cambiada con exito");
    }
    isLoading(false);
  }
}
