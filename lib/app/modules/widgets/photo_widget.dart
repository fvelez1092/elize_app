import 'package:elize/app/helpers/api_constants.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:elize/app/data/global_memory.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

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
    
    final fotoDefault = "assets/images/icon-elize-sinfondo.png";
    // Obtener la foto elegida
    final fotoElegida = (urlPhoto1 != null && urlPhoto1 != "")
    ? urlPhoto1
    : fotoDefault;

    final fotoUrl = "${ApiConfig.filesUrl}/$fotoElegida";
    
    return ClipRRect(
      borderRadius: BorderRadius.circular(100),
      child: Container(
          decoration: const BoxDecoration(),
          width: width ?? (Get.height < 750 ? 28 : 33),
          height: height ?? (Get.height < 750 ? 28 : 33),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: Obx(() => (ConnectionSubscriptionController.to.status.value == ConnecctionStatus.online)
                ? Image.network(
                    fotoUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      // Si falla al cargar la imagen, mostrar logo de Elize
                      return Image.asset(
                        fotoDefault,
                        fit: BoxFit.contain,
                      );
                    },
                  )
                : Image.asset(
                    fotoDefault,
                    fit: BoxFit.contain,
                  )),
          )
          // imagen from url

          // image from assets
          ),
    );
  }
}
