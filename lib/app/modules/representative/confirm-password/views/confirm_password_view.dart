import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/widgets/input_form_field_1.dart';
import 'package:elize/app/modules/widgets/logo_widget.dart';
import 'package:elize/app/modules/widgets/my_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/confirm_password_controller.dart';

class ConfirmPasswordView extends GetView<ConfirmPasswordController> {
  ConfirmPasswordView({super.key});

  final passwordController = TextEditingController();
  final passwordConfirmController = TextEditingController();

  final currentPasswordController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          // color: ColorsApp.blue,
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                      // color: ColorsApp.blue,
                      height: 30,
                      alignment: Alignment.centerLeft,
                      child: IconButton(
                          onPressed: () async {
                            await GlobalMemory.to.logout();
                          },
                          icon: Icon(
                            Icons.arrow_back_ios,
                            size: 20,
                            color: Get.theme.colorScheme.onSurface,
                          ))),
                  SizedBox(
                    // color: Colors.red.shade100,
                    height: height * 0.02,
                  ),
                  const LogoWidget(),
                  const SizedBox(
                    height: 20,
                  ),
                  Text(
                    "Recuperar contraseña",
                    style: TextStyle(
                        color: Get.theme.colorScheme.primary,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  InputWidget(
                    hintText: "Contrasena actual",
                    controller: currentPasswordController,
                    prefixicon: Icon(
                      // person in circle,
                      Icons.person,
                      color: Get.theme.colorScheme.primary,
                    ),
                    typeKeyboard: TextInputType.visiblePassword,
                    oscure: true,
                    suffixicon: Icon(
                      // person in circle,
                      Icons.visibility,
                      color: Get.theme.colorScheme.primary,
                    ),
                    suffixiconalter: Icon(
                      // person in circle,
                      Icons.visibility_off,
                      color: Get.theme.colorScheme.primary,
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Campo requerido";
                      }
                      // if (value.length < 3) {
                      //   return "La contraseña debe tener al menos 3 caracteres";
                      // }
                      return null;
                    },
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  InputWidget(
                    hintText: "Contraseña nueva",
                    controller: passwordController,
                    prefixicon: Icon(
                      // person in circle,
                      Icons.lock,
                      color: Get.theme.colorScheme.primary,
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Campo requerido";
                      }
                      if (value.length < 6) {
                        return "La contraseña debe tener al menos 6 caracteres";
                      }
                      if (value != passwordConfirmController.text) {
                        return "Las contraseñas no coinciden";
                      }
                      return null;
                    },
                    typeKeyboard: TextInputType.visiblePassword,
                    oscure: true,
                    suffixicon: Icon(
                      // person in circle,
                      Icons.visibility,
                      color: Get.theme.colorScheme.primary,
                    ),
                    suffixiconalter: Icon(
                      // person in circle,
                      Icons.visibility_off,
                      color: Get.theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  InputWidget(
                    hintText: "Repita contraseña",
                    controller: passwordConfirmController,
                    prefixicon: Icon(
                      // person in circle,
                      Icons.lock,
                      color: Get.theme.colorScheme.primary,
                    ),
                    typeKeyboard: TextInputType.visiblePassword,
                    oscure: true,
                    suffixicon: Icon(
                      // person in circle,
                      Icons.visibility,
                      color: Get.theme.colorScheme.primary,
                    ),
                    suffixiconalter: Icon(
                      // person in circle,
                      Icons.visibility_off,
                      color: Get.theme.colorScheme.primary,
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Campo requerido";
                      }
                      if (value.length < 3) {
                        return "La contraseña debe tener al menos 6 caracteres";
                      }
                      if (value != passwordController.text) {
                        return "Las contraseñas no coinciden";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  MyButtonWidget(
                      onPressed: () {
                        if (!formKey.currentState!.validate()) {
                          return;
                        }
                        controller.changePasswodr(
                            currentPasswordController.text,
                            passwordController.text,
                            passwordConfirmController.text);
                      },
                      text: "Recuperar contraseña",
                      isLoading: controller.isLoading)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
