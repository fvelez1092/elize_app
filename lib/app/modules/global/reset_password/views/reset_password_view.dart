import 'package:elize/app/modules/widgets/elize_access_pattern.dart';
import 'package:elize/app/modules/widgets/input_form_field_1.dart';
import 'package:elize/app/modules/widgets/label_form_widget.dart';
import 'package:elize/app/modules/widgets/my_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/reset_password_controller.dart';

class ResetPasswordView extends GetView<ResetPasswordController> {
  final cedulaController = TextEditingController();
  ResetPasswordView({super.key});
  @override
  Widget build(BuildContext context) => ElizeAccessSheet(
        title: 'Restablecer acceso',
        description:
            'Ingrese la cédula o pasaporte de su cuenta. Le enviaremos una contraseña temporal al correo registrado.',
        onBack: () => Get.back(),
        footer: const ElizeAccessNote(
            text:
                'Si no tiene acceso al correo registrado, comuníquese con su institución.'),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const LabelFormWidget(labelText: 'Cédula o pasaporte'),
          const SizedBox(height: 8),
          InputWidget(
              hintText: 'Cédula / Pasaporte',
              controller: cedulaController,
              prefixicon: const Icon(Icons.badge_outlined, size: 19),
              typeKeyboard: TextInputType.number,
              next: false),
          const SizedBox(height: 28),
          MyButtonWidget(
              height: 54,
              text: 'Restablecer',
              isLoading: controller.isLoading,
              onPressed: () {
                if (!controller.isLoading.value)
                  controller.resetPassword(cedulaController.text);
              }),
        ]),
      );
}
