import 'package:elize_app/app/modules/login/widgets/card_form.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:elize_app/app/modules/utils/my_const.dart';

import 'package:elize_app/app/modules/login/controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height - heightAppBar - 28;
    final width = size.width;
    return SafeArea(
      child: Scaffold(
        backgroundColor: Get.theme.colorScheme.background,
        // backgroundColor: Color(0xfff5f5f5),
        // backgroundColor: Color(0xfffff0f0),
        body: SizedBox(
          height: double.infinity,
          width: width,
          // color: Colors.red,
          // margin: EdgeInsets.symmetric(horizontal: width * 0.08),
          child: SingleChildScrollView(
            controller: controller.scrollController,
            physics: const BouncingScrollPhysics(),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // SizedBox(
                //   height: height * 0.03,
                // ),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                        height: size.height > 850
                            ? height * 0.30
                            : size.height < 650
                                ? height * 0.27
                                : height * 0.28,
                        // height: 600,
                        width: width * 2,

                        // color: Get.theme.colorScheme.surface,
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(50),
                              bottomRight: Radius.circular(50)),
                          color: Get.theme.colorScheme.surface,
                          // boxShadow: [
                          //   BoxShadow(
                          //     color: Colors.black.withOpacity(0.1),
                          //     spreadRadius: 5,
                          //     blurRadius: 7,
                          //     offset: const Offset(
                          //         0, 3), // changes position of shadow
                          //   ),
                          // ],
                        ),
                        padding: EdgeInsets.symmetric(
                            horizontal: width * 0.08, vertical: height * 0.03),
                        child: Image.asset(
                          'assets/images/elizelogo.png',
                          // fit: BoxFit.contain,
                          width: 100,
                          // height: 100,
                          // color: Colors.red,
                        )
                        // SvgPicture.asset(
                        //   'assets/svg/elizelogo.svg',
                        //   fit: BoxFit.contain,
                        // ),

                        ),
                  ],
                ),
                Container(
                  // color:Colors.red,
                  height: size.height > 850 ? height * 0.05 : height * 0.04,
                ),
                SizedBox(
                  width: width,
                  // color: Get.theme.colorScheme.primaryContainer,
                  child: Text(
                    "Bienvenidos",
                    style: TextStyle(
                        fontSize: height < 850 ? 28 : 35,
                        // height: 1.5,
                        fontWeight: FontWeight.w900,
                        color: Get.theme.colorScheme.primary),
                    textAlign: TextAlign.center,
                  ),
                ),
                Container(
                  // color:Colors.red,
                  height: size.height > 850 ? height * 0.015 : height * 0.01,
                ),
                Text(
                  "Por favor ingresa sus credenciales para iniciar sesión",
                  style: TextStyle(
                      fontSize: height < 850 ? 14 : 16,
                      // height: 1.5,
                      fontWeight: FontWeight.bold,
                      color: Get.theme.colorScheme.onPrimary),
                  textAlign: TextAlign.center,
                ),
                Container(
                  // color:Colors.red,
                  height: size.height > 850 ? height * 0.05 : height * 0.04,
                ),
                // SizedBox(
                //   height: size.height > 850 ? height * 0.03 : height * 0.02,

                CardFormWidget(),

                // SizedBox(
                //   height: height * 0.02,
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
