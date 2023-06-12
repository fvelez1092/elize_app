import 'package:elize/app/modules/login/controllers/login_controller.dart';
import 'package:elize/app/modules/widgets/input_form_field_1.dart';
import 'package:elize/app/modules/widgets/my_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardFormWidget extends StatelessWidget {
  CardFormWidget({super.key});

  final controller = Get.find<LoginController>();
  final oscureText = true.obs;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Container(
      // padding: const EdgeInsets.symmetric(
      //   horizontal: 30,
      //   vertical: 20,
      // ),
      // margin: EdgeInsets.symmetric(horizontal: width * 0.08),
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
          // mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // SizedBox(
            //   height: height * 0.03,
            // ),
            Text(
              "Usuario",
              style: TextStyle(
                  fontSize: height < 850 ? 12 : 14,
                  // height: 1.5,
                  fontWeight: FontWeight.w700,
                  color: Get.theme.colorScheme.onPrimary),
              textAlign: TextAlign.start,
            ),
            SizedBox(
              height: height * 0.012,
            ),
            InputWidget(
              onTap: () async => await controller.scroll(),
              border: true,
              hintText: "Cédula / Pasaporte",
              // prefixicon: Icon(
              //   Icons.person,
              //   color: Get.theme.colorScheme.onPrimary,
              // ),
              valiator: (value) {
                //expression regular valiadate email
                // if (!value!.isEmpty &&
                //     (value.length >= 10 && value.length <= 13)) {
                //   return null;
                // } else {
                //   return "Ingrese una cedula";
                // }
                // if (value.isEmpty) {
                //   return "Ingrese una cedula";
                // }
              },
              controller: controller.emailLController,
              typeKeyboard: TextInputType.number,
            ),

            SizedBox(
              height: height * 0.024,
            ),

            Text(
              "Contraseña",
              style: TextStyle(
                  fontSize: height < 850 ? 12 : 14,
                  // height: 1.5,
                  fontWeight: FontWeight.w700,
                  color: Get.theme.colorScheme.onPrimary),
              textAlign: TextAlign.start,
            ),
            SizedBox(
              height: height * 0.012,
            ),
            InputWidget(
              hintText: "Contraseña",
              controller: controller.passwordLController,
              oscure: true,
              suffixicon: const Icon(Icons.visibility_off),
              suffixiconalter: const Icon(Icons.visibility),
              onTapIcon: () => oscureText.value = !oscureText.value,
            ),
            SizedBox(
              height: height * 0.02,
            ),
            Container(
              alignment: Alignment.centerRight,
              child: TextButton(
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  alignment: Alignment.centerRight,
                ),
                onPressed: () {
                  controller.gotoResetPassword();
                },
                child: Text(
                  "¿Olvidaste tu contraseña?",
                  style: TextStyle(
                    fontSize: height < 850 ? 12 : 14,
                    fontWeight: FontWeight.w800,
              
                    color: Get.theme.colorScheme.onPrimary,
                    // letterSpacing: 1.8,
                    
                  ),
                  // textAlign: TextAlign.end,
                ),
              ),
            ),
              SizedBox(
              height: height * 0.02,
            ),
            MyButtonWidget(
                height: height * 0.07,
                onPressed: () {
                  //validate form
                  if (!controller.isLoading.value) {
                    if (controller.formKey.currentState!.validate()) {
                      controller.login();
                    }
                  }
                },
                text: "Iniciar sesión",
                isLoading: controller.isLoading),
            // SizedBox(
            //   height: height * 0.03,
            // ),
            
          ],
        ),
      ),
    );
  }
}
