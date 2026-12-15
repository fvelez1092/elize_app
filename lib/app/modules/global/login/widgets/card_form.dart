import 'package:elize/app/modules/global/login/controllers/login_controller.dart';
import 'package:elize/app/modules/widgets/input_form_field_1.dart';
import 'package:elize/app/modules/widgets/label_form_widget.dart';
import 'package:elize/app/modules/widgets/my_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardFormWidget extends StatelessWidget {
  CardFormWidget({super.key});
  final controller = Get.find<LoginController>();
  @override
  Widget build(BuildContext context) => Form(
        key: controller.formKey,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const LabelFormWidget(labelText: 'Cédula o pasaporte'),
          const SizedBox(height: 8),
          InputWidget(
              hintText: 'Cédula / Pasaporte',
              prefixicon: const Icon(Icons.badge_outlined, size: 19),
              controller: controller.emailLController,
              typeKeyboard: TextInputType.number),
          const SizedBox(height: 18),
          const LabelFormWidget(labelText: 'Contraseña'),
          const SizedBox(height: 8),
          InputWidget(
              hintText: 'Contraseña',
              controller: controller.passwordLController,
              prefixicon: const Icon(Icons.lock_outline_rounded, size: 19),
              oscure: true,
              showVisibilityLabel: true,
              next: false,
              onSubmitted: () {
                if (!controller.isLoading.value) controller.login();
              }),
          const SizedBox(height: 10),
          Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                  onPressed: controller.gotoResetPassword,
                  child: const Text('¿Olvidó su contraseña?'))),
          const SizedBox(height: 18),
          MyButtonWidget(
              height: 54,
              text: 'Ingresar',
              isLoading: controller.isLoading,
              onPressed: () {
                if (!controller.isLoading.value &&
                    controller.formKey.currentState!.validate()) {
                  controller.login();
                }
              }),
        ]),
      );
}
