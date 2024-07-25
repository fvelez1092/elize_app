import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/providers/representative/user_provider.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:get/get.dart';

class ConfirmPasswordController extends GetxController {
  final isLoading = false.obs;
  Future<void> changePasswodr(String oldPassword, String newPassword, String repitPassword) async {
    isLoading(true);
    final response = await Get.find<UserProvider>().changePassword(
      idpersona: GlobalMemory.to.institutions![0].idpersona,
      oldPassword: oldPassword,
      newPassword: newPassword,
      repitaContrasena: repitPassword,
      idinstitucion: GlobalMemory.to.institutions![0].idinstitucion,
    );
    if (response.ok) {
      // GlobalMemory.to.institutionSelected = 0;
      // GlobalMemory.to.updateRestablecer();
      Get.offAllNamed(Routes.splash);
      showSnackBar(response.observacion ?? " Contraseña cambiada correctamente", type: TypeSnackBar.success);
    } else {
      showSnackBar(response.observacion ?? "Error al cambiar la contraseña", type: TypeSnackBar.error);
    }
    isLoading(false);
  }
}
