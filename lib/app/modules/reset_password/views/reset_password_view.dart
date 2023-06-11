import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/widgets/logo_widget.dart';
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
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
         backgroundColor: Get.theme.colorScheme.surface,
        body: Container(
          width: double.infinity,
          // color: Get.theme.colorScheme.secondary,
          padding: EdgeInsets.symmetric(horizontal: width * 0.065),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height:
                      // pading de la barra de notificaciones
                      MediaQuery.of(context).padding.top,
                ),
                Container(
                  // color: Colors.red.shade100,
                  height: height * 0.02,
                ),
                InkWell(
                onTap: () => Get.back(),
                child: Container(
                  // padding: const EdgeInsets.all(7),
                  width: GlobalMemory.to.height < 750 ? 38 : 42,
                  height: GlobalMemory.to.height < 750 ? 38 : 42,
                  decoration: BoxDecoration(
                    color: Get.theme.colorScheme.background,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: const Icon(
                    Icons.arrow_back,
                    size: 22,
                  ),
                ),
              ),
                Center(child: LogoWidget(height: height * 0.12)),
                SizedBox(
                  height: height * 0.05,
                ),
                Text(
                  'Restablecer acceso',
                  style: TextStyle(
                    fontSize: height < 850 ? 18 : 20,
                    color: Get.theme.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.start,
                ),
                SizedBox(
                  height: height * 0.005,
                ),
                Text(
                  'Por favor, ingrese el número de cédula que utiliza para acceder a la plataforma. Le enviaremos una contraseña temporal al correo registrado.',
                  style: TextStyle(
                    fontSize: height < 850 ? 12 : 14,
                    color: Get.theme.colorScheme.onPrimary,
                  ),
                  textAlign: TextAlign.start,
                ),
                SizedBox(
                  height: height * 0.03,
                ),
                Text(
                  "Usuario",
                  style: TextStyle(
                      fontSize: height < 850 ? 12 : 14,
                      // height: 1.5,
                      fontWeight: FontWeight.w500,
                      color: Get.theme.colorScheme.onPrimary),
                  textAlign: TextAlign.start,
                ),
                SizedBox(
                  height: height * 0.02,
                ),
                InputWidget(
                  hintText: "Cédula / Pasaporte",
                  controller: cedulaController,
                  typeKeyboard: TextInputType.number,
                ),
                SizedBox(
                  height:height * 0.08,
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
