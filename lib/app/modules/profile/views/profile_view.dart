import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/body_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/profile/widgets/form_profile_widget.dart';
import 'package:elize/app/modules/widgets/my_app_bar_widget.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          backgroundColor: Get.theme.colorScheme.background,
          body: Column(
            children: [
              MyAppBarWidget(
                text: "Perfil del representante",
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
                        child: CircleAvatar(
                            backgroundColor: Colors.transparent,
                            radius: 26,
                            child: Obx(
                              // ignore: unrelated_type_equality_checks
                              () => ConnectionSubscriptionController
                                              .to.status.value ==
                                          ConnecctionStatus.online &&
                                      (dashboardController.modules.fotoPerfil !=
                                              null ||
                                          GlobalMemory
                                                  .to.institution.ultimoLogo !=
                                              null)
                                  ? Image.network(
                                      "$filesUrl/${dashboardController.modules.fotoPerfil ?? GlobalMemory.to.institution.ultimoLogo!.path}",

                                      // width: 50,
                                      // height: 50,
                                      fit: BoxFit.contain,
                                      // color: Get.theme.colorScheme.onSurface,
                                    )
                                  : Image.asset(
                                      "assets/images/boy_1.png",
                                      width: 80,
                                      height: 80,
                                      fit: BoxFit.contain,
                                      // color: Get.theme.colorScheme.onSurface,
                                    ),
                            )),
                      ),
                      Obx(() => controller.isloading.value
                          ? const SizedBox.shrink()
                          : FormProfileWidget()),
                    ],
                  )
                ],
              ))
            ],
          )),
    );
  }
}
