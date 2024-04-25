import 'package:elize/app/modules/representative/login/controllers/login_controller.dart';
import 'package:elize/app/modules/representative/login/widgets/card_form.dart';
import 'package:elize/app/modules/widgets/logo_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;
    return Scaffold(
      backgroundColor: Get.theme.colorScheme.surface,
      body: Container(
        height: double.infinity,
        width: width,
        // color: Colors.red,
        // margin: EdgeInsets.symmetric(horizontal: width * 0.08),
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: SingleChildScrollView(
          controller: controller.scrollController,
          physics: const BouncingScrollPhysics(),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height:
                    // pading de la barra de notificaciones
                    MediaQuery.of(context).padding.top,
              ),
              Container(
                // color: Colors.red.shade100,
                height: height * 0.08,
              ),
              LogoWidget(height: height * 0.11),
              SizedBox(
                // color:Colors.red,
                // height: size.height > 850 ? height * 0.05 : height * 0.04,
                height: height * 0.07,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Hola, ",
                    style: TextStyle(
                        fontSize: height < 700
                            ? 14
                            : height < 800
                                ? 17
                                : 20,
                        // height: 1.5,
                        fontWeight: FontWeight.w400,
                        color: Get.theme.colorScheme.primary),
                    textAlign: TextAlign.start,
                  ),
                  Text(
                    "¡Bienvenido(a)! 👋🏼",
                    style: TextStyle(
                        fontSize: height < 700
                            ? 14
                            : height < 800
                                ? 17
                                : 20,
                        // height: 1.5,
                        fontWeight: FontWeight.w900,
                        color: Get.theme.colorScheme.primary),
                    textAlign: TextAlign.start,
                  ),
                ],
              ),
              SizedBox(
                // color:Colors.red,
                height: height * 0.008,
              ),
              SizedBox(
                width: double.infinity,
                child: Text(
                  "Ingresa tus credenciales para iniciar sesión",
                  style: TextStyle(
                      fontSize: height < 700
                          ? 10
                          : height < 750
                              ? 12
                              : 14,
                      // height: 1.5,
                      fontWeight: FontWeight.w400,
                      color: Get.theme.colorScheme.onPrimary),
                  textAlign: TextAlign.start,
                ),
              ),
              SizedBox(
                // color:Colors.red,
                height: height * 0.05,
              ),
              // SizedBox(
              //   height: size.height > 850 ? height * 0.03 : height * 0.02,

              CardFormWidget(),

              SizedBox(
                height: height * 0.045,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Desarrollado por ",
                    style: TextStyle(
                        fontSize: height < 800 ? 12 : 14,
                        // height: 1.5,
                        fontWeight: FontWeight.w400,
                        color: Get.theme.colorScheme.onPrimary),
                  ),
                  Text(
                    "Elize C.L.",
                    style: TextStyle(
                        fontSize: height < 800 ? 12 : 14,
                        // height: 1.5,
                        fontWeight: FontWeight.w900,
                        color: Get.theme.colorScheme.primary),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
