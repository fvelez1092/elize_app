import 'package:elize/app/data/helper.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PhotoWidget extends StatelessWidget {
  PhotoWidget({super.key, this.urlPhoto1, this.height, this.width});
  final String? urlPhoto1;
  final String? urlPhoto2 = dashboardController.modules.fotoPerfil?.path;
  final double? height;
  final double? width;

  @override
  Widget build(BuildContext context) {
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
            child: Obx(() => ConnectionSubscriptionController.to.status.value ==
                        ConnecctionStatus.online &&
                    ((urlPhoto1 != null || urlPhoto2 != null))
                ? Image.network(
                    "$filesUrl/${urlPhoto1 ?? urlPhoto2}",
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
