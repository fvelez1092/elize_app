import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helpers/api_constants.dart';
//import 'package:elize/app/helper.dart';
import 'package:elize/app/data/models/representative/login_response_model.dart';
import 'package:elize/app/data/providers/global/user_provider.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  //get memory global
  var isLogin = true.obs;

  TextEditingController emailLController = TextEditingController();
  TextEditingController passwordLController = TextEditingController();

  final formKey = GlobalKey<FormState>();
  final isLoading = false.obs;
  UserProvider userProvider;

  final scrollController = ScrollController();
  LoginController({required this.userProvider});

  @override
  void dispose() {
    super.dispose();
    scrollController.dispose();
  }

  Future<void> scroll() async {
    await 0.6.delay();
    scrollController.animateTo(scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 200), curve: Curves.ease);
  }

  void login() async {
    Get.focusScope!.unfocus();
    try {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        return;
      }
      if (emailLController.text.isEmpty || passwordLController.text.isEmpty) {
        showSnackBar('Ingrese las credenciales de acceso',
            type: TypeSnackBar.warning);
        return;
      }
      isLoading.value = true;

      var getConnection = GetConnect();
      getConnection.baseUrl = UrlBuilder.buildTestUrl(RepresentativeEndpoints.user);
      getConnection.timeout = const Duration(seconds: ApiConfig.timeout);
      // Se consultan los usuarios test
      var usuariosTest = await getConnection.get('/usuarios-test/');
      if (usuariosTest.isOk && usuariosTest.body != null) {
        List users = usuariosTest.body;
        // Se busca el usuario en la lista de usuarios test
        var user = users.firstWhere(
            (element) => element['usuario'] == emailLController.text,
            orElse: () => null);

        // Se verifica si se encontró el usuario en la lista
        var seEncontroUsuario = user != null;
        GlobalMemory.to.box.write("isTest", seEncontroUsuario);

        if (seEncontroUsuario) {
          GlobalMemory.to.apiUrl = ApiConfig.testUrl;
        } else {
          GlobalMemory.to.apiUrl = ApiConfig.productionUrl;
        }
      }

      LoginResponse loginresponse = await userProvider.login(
        email: emailLController.text,
        password: passwordLController.text,
      );
      // await 2.delay();
      if (loginresponse.ok &&
          loginresponse.instituciones != null &&
          loginresponse.instituciones!.isNotEmpty) {
        // Get.offAllNamed(Routes.HOME);
        formKey.currentState!.reset();
        GlobalMemory.to.saveInstitutions(loginresponse.instituciones!);
        // while (GlobalMemory.to.userIdDevice == null) {
        //   await setDeviceId();
        // }
        // if (GlobalMemory.to.userIdDevice== null){
        //   await setDeviceId();
        // }
        // var resetresponse = await Get.find<ModulesProvider>().getModules(
        //   idinstitucion: loginresponse.instituciones![0].idinstitucion,
        //   idtipoAcceso: loginresponse.instituciones![0].tiposAccesos[0].idtipoAcceso,
        //   tipoAcceso: loginresponse.instituciones![0].tiposAccesos[0].tipoAcceso,
        //   idpersona: loginresponse.instituciones![0].idpersona,
        //   idperiodo: loginresponse.instituciones![0].tiposAccesos[0].representatives?[0].idperiodo ??
        //       loginresponse.instituciones![0].tiposAccesos[0].datosPersonal?[0].idperiodo ??
        //       loginresponse.instituciones![0].tiposAccesos[0].periodosEstudiante![0].idperiodo,
        //   idpersonaEstudiante: loginresponse.instituciones![0].tiposAccesos[0].representatives?[0].idpersonaEstudiante,
        //   idRol: loginresponse.instituciones![0].tiposAccesos[0].datosPersonal?[0].roles[0].idrol,
        //   // plataforma: "MOVIL",
        //   // serie: GlobalMemory.to.userIdDevice!,
        // );
        // isLoading.value = false;
        // if (resetresponse.recuperacion) {
        //   return Get.toNamed(Routes.confirmPassword);
        // }
        // if (GlobalMemory.to.institutions!.length == 1 &&
        //     GlobalMemory.to.institutions![0].tiposAccesos.length == 1 &&
        //     GlobalMemory.to.institutions![0].tiposAccesos[0].idtipoAcceso != 3) {
        //   // si el unico tipo de acceso que tiene es diferente de representative

        //   GlobalMemory.to.box.erase();
        //   return showSnackBar("Tipo de acceso temporalmente deshabilitado", type: TypeSnackBar.warning);
        // }
        Get.offAllNamed(Routes.splash);
        // showSnackBar("Acceso correcto", "Bienvenido ${user}",
        //     type: "success");
      } else {
        isLoading.value = false;
        showSnackBar(loginresponse.observacion ?? "Error al iniciar",
            type: TypeSnackBar.error);
      }
    } catch (e) {
      isLoading.value = false;
      showSnackBar("Error al iniciar sesión", type: TypeSnackBar.warning);
    }
  }

  void gotoResetPassword() {
    // quitar todos los focos y teclados
    Get.focusScope!.unfocus();

    Get.toNamed(Routes.resetPassword);
  }

  // Future<bool> register() async {
  //   Get.focusScope!.unfocus();
  //   isLoading.value = true;
  //   User user = await userProvider.register(
  //     name: nameController.text,
  //     email: emailController.text,
  //     password: passwordController.text,
  //     ruc: rucController.text,
  //     phone: phoneController.text,
  //   );
  //   return user.sId != null;
  // }
}
