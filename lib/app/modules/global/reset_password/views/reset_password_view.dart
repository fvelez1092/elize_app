import 'package:elize/app/modules/widgets/input_form_field_1.dart';
import 'package:elize/app/modules/widgets/label_form_widget.dart';
import 'package:elize/app/modules/widgets/logo_widget.dart';
import 'package:elize/app/modules/widgets/my_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/reset_password_controller.dart';

class ResetPasswordView extends GetView<ResetPasswordController> {
  final cedulaController = TextEditingController();

  ResetPasswordView({super.key});
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    // var width = MediaQuery.of(context).size.width;
    return Scaffold(
        backgroundColor: Get.theme.colorScheme.surface,
        body: Container(
          width: double.infinity,
          // color: ColorsApp.blue,
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height:
                      // pading de la barra de notificaciones
                      MediaQuery.of(context).padding.top,
                ),
                SizedBox(
                  // color: Colors.red.shade100,
                  height: height * 0.02,
                ),
                GestureDetector(
                  onTap: () => Get.back(),
                  child: Container(
                    // padding: const EdgeInsets.all(7),
                    width: Get.height < 750 ? 38 : 42,
                    height: Get.height < 750 ? 38 : 42,
                    decoration: BoxDecoration(
                      color: Get.theme.colorScheme.inverseSurface,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: const Icon(
                      Icons.arrow_back,
                      size: 22,
                    ),
                  ),
                ),
                SizedBox(
                  height: height * 0.04,
                ),
                Center(child: LogoWidget(height: height * 0.12)),
                SizedBox(
                  height: height * 0.05,
                ),
                Text(
                  'Restablecer acceso',
                  style: TextStyle(
                    fontSize: height < 800 ? 18 : 20,
                    color: Get.theme.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.start,
                ),
                SizedBox(
                  height: height * 0.005,
                ),
                Text(
                  'Por favor ingresa el número de cédula que utilizas para acceder a la plataforma. Te enviaremos una contraseña temporal al correo registrado.',
                  style: TextStyle(
                    fontSize: height < 800 ? 12 : 14,
                    color: Get.theme.colorScheme.onPrimary,
                  ),
                  textAlign: TextAlign.start,
                ),
                SizedBox(
                  height: height * 0.05,
                ),
                const LabelFormWidget(
                  labelText: "Usuario",
                  isRequired: true,
                ),
                SizedBox(
                  height: height * 0.015,
                ),
                InputWidget(
                  hintText: "Cédula / Pasaporte",
                  controller: cedulaController,
                  typeKeyboard: TextInputType.number,
                ),
                SizedBox(
                  height: height * 0.08,
                ),
                MyButtonWidget(
                  onPressed: () {
                    controller.resetPassword(cedulaController.text);
                  },
                  text: "Restablecer",
                  isLoading: controller.isLoading,
                  height: height * 0.07,
                )
              ],
            ),
          ),
        ));
  }
}
