
import 'package:elize_app/app/data/providers/user_provider.dart';
import 'package:elize_app/app/routes/app_pages.dart';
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
    isLoading.value = true;
    // User user = await userProvider.login(
    //   email: emailLController.text,
    //   password: passwordLController.text,
    // );
    await 2.delay();
    // if (user.token != null) {
      // Get.offAllNamed(Routes.HOME);
      // formKey.currentState!.reset();
      isLoading.value = false;
      // GlobalMemory.to.saveUser(user);
      Get.offAllNamed(Routes.SPLASH);
      // Get.snackbar("ehnoraBuena", "Bienvenido ${user.name}",
      Get.snackbar("ehnoraBuena", "Bienvenido kevito",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.white,
          borderRadius: 10,
          margin: const EdgeInsets.all(10),
          borderColor: Colors.greenAccent,
          borderWidth: 2,
          // textStyle: TextStyle(color: Colors.white),
          icon: const Icon(
            Icons.error,
            color: Colors.white,
          ));
    // } else {
    //   isLoading.value = false;
    //   Get.snackbar("Error", user.observation!,
    //       snackPosition: SnackPosition.BOTTOM,
    //       backgroundColor: Colors.red,
    //       borderRadius: 10,
    //       margin: const EdgeInsets.all(10),
    //       borderColor: Colors.red,
    //       borderWidth: 1,
    //       // textStyle: TextStyle(color: Colors.white),
    //       icon: const Icon(
    //         Icons.error,
    //         color: Colors.white,
    //       ));
    // }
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
