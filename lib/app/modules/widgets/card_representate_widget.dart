import 'package:elize/app/data/helper.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardRepresentateWidget extends StatelessWidget {
  const CardRepresentateWidget({
    super.key,
    required this.names,
    this.course,
    this.paralelo,
    this.modality,
    this.urlImage,
    this.isSelected,
    this.isPartials = false,
    // required this.onTap,
  });
  final String names;
  final String? course;
  final String? paralelo;
  final String? modality;
  final String? urlImage;
  final bool? isSelected;
  final bool isPartials;
  // final Function onTap ;

  @override
  Widget build(BuildContext context) {
    return Container(
        // width: 100,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
        // height: 100,
        margin: const EdgeInsets.only(bottom: 15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: isSelected != null && isSelected!
              ? Get.theme.colorScheme.primary
              : Get.theme.colorScheme.onBackground,
          // color: Colors.red,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(50),
              child: CircleAvatar(
                  backgroundColor: isPartials
                      ? isSelected != null && !isSelected!
                          ? Get.theme.colorScheme.surface
                          : Get.theme.colorScheme.secondary
                      : Colors.transparent,
                  radius: 22,
                  child: urlImage != null
                      ? Obx(
                          () => ConnectionSubscriptionController
                                      .to.status.value ==
                                  ConnecctionStatus.online
                              ? Image.network(
                                  "$filesUrl/$urlImage",
                                  fit: BoxFit.cover,
                                  height: 44,
                                  width: 44,
                                )
                              : Image.asset(
                                  "assets/images/app_logo2.png",
                                  width: 44,
                                  height: 44,
                                  fit: BoxFit.cover,
                                  // color: Get.theme.colorScheme.onSurface,
                                ),
                        )
                      : isPartials
                          ? Text(
                              names
                                      .split("-")[0]
                                      .trim()
                                      .substring(0, 1)
                                      .toUpperCase() +
                                  names
                                      .split("-")[1]
                                      .trim()
                                      .substring(0, 1)
                                      .toUpperCase(),
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: 20,
                                  color: isSelected != null && isSelected!
                                      ? Get.theme.colorScheme.surface
                                      : Get
                                          .theme.colorScheme.secondaryContainer,
                                  fontWeight: FontWeight.w900))
                          : Image.asset(
                              'assets/images/icon-elize-sinfondo.png',
                            )),
            ),
            const SizedBox(
              width: 10,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    names,
                    style: TextStyle(
                        fontSize: Get.height < 700
                            ? 10
                            : Get.height < 750
                                ? 12
                                : 14,
                        color: isSelected != null && isSelected!
                            ? Get.theme.colorScheme.surface
                            : Get.theme.colorScheme.secondaryContainer,
                        fontWeight: FontWeight.w900),
                    textAlign: TextAlign.start,
                  ),
                  if (course != null)
                    const SizedBox(
                      height: 5,
                    ),
                  // const Text(
                  //   'Curso:',
                  //   style: TextStyle(
                  //       color: Colors.black,
                  //       fontWeight: FontWeight.bold,
                  //       fontSize: 13),
                  // ),
                  // const SizedBox(
                  //   height: 4,
                  // ),
                  if (course != null)
                    Wrap(
                      children: [
                        Text(
                          course!,
                          textAlign: TextAlign.start,
                          style: TextStyle(
                              fontSize: Get.height < 700
                                  ? 10
                                  : Get.height < 750
                                      ? 12
                                      : 14,
                              color: isSelected != null && isSelected!
                                  ? Get.theme.colorScheme.surface
                                  : ColorsApp.titleDrawer,
                              fontWeight: isSelected != null && isSelected!
                                  ? FontWeight.w400
                                  : FontWeight.normal),
                        ),
                        if (paralelo != null)
                          Text(
                            " - ",
                            style: TextStyle(
                                fontSize: Get.height < 700
                                    ? 10
                                    : Get.height < 750
                                        ? 12
                                        : 14,
                                color: isSelected != null && isSelected!
                                    ? Get.theme.colorScheme.surface
                                    : ColorsApp.titleDrawer,
                                fontWeight: isSelected != null && isSelected!
                                    ? FontWeight.w400
                                    : FontWeight.normal),
                          ),
                        if (paralelo != null || modality != null)
                          Text(
                            "${paralelo ?? ""} ${modality ?? ""}",
                            style: TextStyle(
                                fontSize: Get.height < 700
                                    ? 10
                                    : Get.height < 750
                                        ? 12
                                        : 14,
                                color: isSelected != null && isSelected!
                                    ? Get.theme.colorScheme.surface
                                    : ColorsApp.titleDrawer,
                                fontWeight: isSelected != null && isSelected!
                                    ? FontWeight.w400
                                    : FontWeight.normal),
                          ),
                      ],
                    ),
                ],
              ),
            )
          ],
        ));
  }
}
