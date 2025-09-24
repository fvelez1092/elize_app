import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:elize/app/modules/representative/profile/widgets/form_profile_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    

    return Scaffold(
        backgroundColor: Get.theme.colorScheme.inverseSurface,
        body: SafeArea(
          child: Column(
            children: [
              MyAppBarWidget(
                text:
                    "Perfil del ${GlobalMemory.to.isStudent ? "estudiante" : GlobalMemory.to.isPersonal ? "personal" : "representante"}",
                onPressedBack: () => Get.back(),
                showChangeRepresentative: false,
              ),
              // const SizedBox(height: 15),
              Expanded(
                  child: BodyWidget(
                children: [
                  ContainerSectionWidget(
                    children: [
                      Center(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(100),
                          child: Obx(
                            () {
                              // Verificar si hay foto de perfil válida
                              final fotoPerfil = dashboardController.modules.fotoPerfil;
                              final bool hasFoto = fotoPerfil?.path != null && fotoPerfil!.path.isNotEmpty;
                              
                              return ConnectionSubscriptionController.to.status.value ==
                                          ConnecctionStatus.online && hasFoto
                                  ? Image.network(
                                      "${ApiConfig.filesUrl}/${fotoPerfil.path}",
                                      width: Get.height < 750 ? 70 : 75,
                                      height: Get.height < 750 ? 70 : 75,
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) {
                                        // Si falla al cargar la imagen, mostrar logo de Elize
                                        return Image.asset(
                                          "assets/images/icon-elize-sinfondo.png",
                                          width: Get.height < 750 ? 70 : 75,
                                          height: Get.height < 750 ? 70 : 75,
                                          fit: BoxFit.contain,
                                        );
                                      },
                                    )
                                  : Image.asset(
                                      "assets/images/icon-elize-sinfondo.png",
                                      width: Get.height < 750 ? 70 : 75,
                                      height: Get.height < 750 ? 70 : 75,
                                      fit: BoxFit.contain,
                                    );
                            }
                          ),
                        ),
                      ),
                      Obx(() => controller.isloading.value
                          ? const SizedBox.shrink()
                          : FormProfileWidget()),
                    ],
                  )
                ],
              ))
            ],
          ),
        ));
  }
}
