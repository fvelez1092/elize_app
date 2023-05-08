import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:elize/app/modules/widgets/input_form_field_1.dart';
import 'package:elize/app/modules/widgets/my_button_widget.dart';

import '../controllers/reset_password_controller.dart';

class ResetPasswordView extends GetView<ResetPasswordController> {
  final cedulaController = TextEditingController();

  ResetPasswordView({super.key});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          backgroundColor: Get.theme.colorScheme.background,
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(60),
            child: Container(
              decoration: BoxDecoration(
                color: Get.theme.colorScheme.surface,
                border: const Border(
                  bottom: BorderSide(
                    color: Colors.black12,
                    width: 1,
                  ),
                ),
              ),
              child: Stack(
                children: [
                  SizedBox(
                    height: double.infinity,
                    child: IconButton(
                      icon: Icon(
                        Icons.arrow_back_ios,
                        size: 25,
                        color: Get.theme.colorScheme.primary,
                      ),
                      onPressed: () {
                        Get.back();
                      },
                    ),
                  ),
                  const Center(
                    child: Text(
                      'Restablecer Contraseña',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ),
          body: Container(
            width: double.infinity,
            // color: Get.theme.colorScheme.secondary,
            padding: const EdgeInsets.all(20),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/elize_logo.png',
                    // height: 250,
                    width: 250,
                    // color: Colors.red,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      'Por favor, ingrese el número de cédula que utiliza para acceder a la plataforma. Le enviaremos una contraseña temporal al correo registrado.',
                      style: TextStyle(
                        fontSize: 14,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  InputWidget(
                    hintText: "Cédula",
                    controller: cedulaController,
                    prefixicon: Icon(
                      // person in circle,
                      Icons.person,
                      color: Get.theme.colorScheme.primary,
                    ),
                    typeKeyboard: TextInputType.number,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  MyButtonWidget(
                      onPressed: () {
                        controller.resetPassword(cedulaController.text);
                      },
                      text: "Recuperar contraseña",
                      isLoading: controller.isLoading)
                ],
              ),
            ),
          )),
    );
  }
}
