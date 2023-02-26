import 'package:elize_app/app/modules/login/controllers/login_controller.dart';
import 'package:elize_app/app/modules/widgets/input_form_field_1.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardFormWidget extends StatelessWidget {
  CardFormWidget({super.key});

  final controller = Get.find<LoginController>();
  final oscureText = true.obs;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.09,
        vertical: height * 0.045,
      ),
      margin: EdgeInsets.symmetric(horizontal: width * 0.08),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: Get.theme.colorScheme.surface,
        // boxShadow: [
        //   BoxShadow(
        //     color: Colors.black.withOpacity(0.1),
        //     spreadRadius: 5,
        //     blurRadius: 7,
        //     offset: const Offset(0, 3), // changes position of shadow
        //   ),
        // ],
      ),
      child: Form(
        key: controller.formKey,
        child: Column(
          children: [
            Text(
              "Iniciar sesión en Elize",
              style: TextStyle(
                  fontSize: height < 850 ? 20 : 22,
                  height: 1.5,
                  fontWeight: FontWeight.bold,
                  color: Get.theme.colorScheme.primary),
              textAlign: TextAlign.center,
            ),
            SizedBox(
              height: height * 0.03,
            ),
            InputWidget(
              onTap: () async => await controller.scroll(),
              border: true,
              
              hintText: "Cédula",
              prefixicon: Icon(
                Icons.person_4_rounded,
                color: Get.theme.colorScheme.onPrimary,
              ),
              valiator: (value) {
                //expression regular valiadate email
                if (!value!.isEmpty && (value.length == 10 || value.length  == 13)) {
                  return null;
                } else {
                  return "Ingrese una cedula";
                }
              },
              controller: controller.emailLController,
              typeKeyboard: TextInputType.number,
            ),
            
            Obx(
              () => TextFormField(
                onFieldSubmitted: (value) {
                  if (!controller.isLoading.value) {
                    if (controller.formKey.currentState!.validate()) {
                      controller.login();
                    }
                  }
                },
                onTap: () async => await controller.scroll(),
                validator: (value) =>
                    value!.isEmpty ? 'Ingresa tu contraseña' : null,
                obscureText: oscureText.value,
                controller: controller.passwordLController,
                decoration: InputDecoration(
                  // labelText: 'Contraseña',
                  hintText: "Contraseña",
                  prefixIcon: const Icon(
                    Icons.lock_sharp,
                    size: 20,
                  ),
                  suffixIcon: Obx(
                    () => IconButton(
                      onPressed: () => oscureText.value = !oscureText.value,
                      color: Colors.black45,
                      iconSize: 21,
                      icon: oscureText.value
                          ? const Icon(Icons.visibility_off)
                          : const Icon(Icons.visibility),
                    ),
                  ),
                  contentPadding: const EdgeInsets.all(18),
                ),
              ),
            ),
            SizedBox(
              height: height * 0.03,
            ),
            SizedBox(
              width: width,
              height: height * 0.06,
              child: ElevatedButton(
                // style: ElevatedButton.styleFrom(
                //   primary: Get.theme.colorScheme.primary,
                //   shape: RoundedRectangleBorder(
                //     borderRadius: BorderRadius.circular(10),
                //   ),
                // ),
                onPressed: () {
                  //validate form
                  if (!controller.isLoading.value) {
                    if (controller.formKey.currentState!.validate()) {
                      controller.login();
                    }
                  }
                },
                style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.all(
                    Get.theme.colorScheme.primary,
                  ),
                  shape: MaterialStateProperty.all(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                child: Obx(
                  () => controller.isLoading.value
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                        )
                      : Text(
                          'Iniciar sesión',
                          style: TextStyle(
                              color: Get.theme.colorScheme.surface,
                              fontSize: 16,
                              fontFamily:
                                  Get.theme.textTheme.bodyLarge!.fontFamily,
                              fontWeight: FontWeight.bold),
                        ),
                ),
              ),
            ),
            SizedBox(
              height: height * 0.02,
            ),
            Text(
              "¿Olvidaste tu contraseña?",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,

                color: Get.theme.colorScheme.primary,
                // letterSpacing: 1.8,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
