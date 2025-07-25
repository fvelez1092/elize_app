import 'package:elize/app/helper.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:elize/app/data/global_memory.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

Logger _logger = Logger();

class PhotoWidget extends StatelessWidget {
  PhotoWidget({super.key, this.urlPhoto1, this.height, this.width});
  final String? urlPhoto1;
  final String? fotoDePerfil = dashboardController.modules.fotoPerfil?.path ?? "";
  final bool isPersonal = GlobalMemory.to.isPersonal;
  final String? fotoDeEstudiante = dashboardController.representativeSelected?.rutaFoto ?? "";
  final double? height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    
    // bool online = ;
    final fotoElegida = (urlPhoto1 != null && urlPhoto1 != "")
    ? urlPhoto1
    : isPersonal ? fotoDePerfil : fotoDeEstudiante;

    final fotoUrl = "$filesUrl/$fotoElegida";
    
    return ClipRRect(
      borderRadius: BorderRadius.circular(100),
      child: Container(
          decoration: const BoxDecoration(
              // borderRadius: BorderRadius.circular(10),
              // color: Get.theme.colorScheme.onSurface,
              ),
          width: width ?? (Get.height < 750 ? 28 : 33),
          height: height ?? (Get.height < 750 ? 28 : 33),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: Obx(() => (ConnectionSubscriptionController.to.status.value == ConnecctionStatus.online)
                ? Image.network(
                    fotoUrl,
                    fit: BoxFit.cover,
                  )
                : Image.asset(
                    "assets/images/app_logo2.png",
                    // width: 30,
                    // height: 30,
                    fit: BoxFit.contain,
                    // color: Get.theme.colorScheme.onSurface,
                  )),
          )
          // imagen from url

          // image from assets
          ),
    );
  }
}
