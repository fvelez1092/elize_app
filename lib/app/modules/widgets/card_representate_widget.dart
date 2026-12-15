import 'dart:ui' as ui;

import 'package:elize/app/helpers/api_constants.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:elize/app/themes/elize_theme.dart';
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
    this.isInitial = false,
    this.alias,
    this.profileSelection = false,
    // required this.onTap,
  });
  final String names;
  final String? course;
  final String? paralelo;
  final String? modality;
  final String? urlImage;
  final bool? isSelected;
  final bool isPartials;
  final String? alias;
  final bool isInitial;
  final bool profileSelection;
  // final Function onTap ;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    final surfaces = context.elize;
    final selected = isSelected == true;
    final radius = BorderRadius.circular(15);
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      child: ClipRRect(
        borderRadius: radius,
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 22, sigmaY: 22),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
            decoration: BoxDecoration(
              borderRadius: radius,
              gradient: profileSelection
                  ? null
                  : selected
                      ? LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Get.theme.colorScheme.primary
                                .withValues(alpha: .48),
                            Get.theme.colorScheme.primary
                                .withValues(alpha: .30),
                          ],
                        )
                      : surfaces
                          .decoration(radius: 15, highContrast: true)
                          .gradient,
              color: profileSelection ? const Color(0xFFFCFBF4) : null,
              border: profileSelection
                  ? Border.all(
                      color: selected
                          ? const Color(0xFFEB7100)
                          : const Color(0xFFE4DDC7),
                      width: selected ? 1.6 : 1,
                    )
                  : Border.all(
                      color: selected
                          ? Get.theme.colorScheme.primary.withValues(alpha: .72)
                          : surfaces.edge.withValues(alpha: .72),
                      width: selected ? 1.4 : 1,
                    ),
              boxShadow: profileSelection
                  ? null
                  : surfaces.decoration(radius: 15).boxShadow,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                urlImage != null || isPartials || isInitial
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(50),
                        child: CircleAvatar(
                            backgroundColor: profileSelection
                                ? isSelected == true
                                    ? const Color(0xFFEB7100)
                                    : const Color(0xFFF0EDD9)
                                : isPartials
                                    ? isSelected != null && !isSelected!
                                        ? Get.theme.colorScheme.onSurface
                                        : Get.theme.colorScheme.secondary
                                    : isInitial
                                        ? Get.theme.colorScheme.surface
                                        : Colors.transparent,
                            radius: 22,
                            child: urlImage != null
                                ? Obx(
                                    () => ConnectionSubscriptionController
                                                .to.status.value ==
                                            ConnecctionStatus.online
                                        ? Image.network(
                                            "${ApiConfig.filesUrl}/$urlImage",
                                            fit: BoxFit.cover,
                                            height: 44,
                                            width: 44,
                                            errorBuilder:
                                                (context, error, stackTrace) {
                                              // Si falla al cargar la imagen, mostrar logo de Elize
                                              return Image.asset(
                                                "assets/images/icon-elize-sinfondo.png",
                                                width: 44,
                                                height: 44,
                                                fit: BoxFit.contain,
                                              );
                                            },
                                          )
                                        : Image.asset(
                                            "assets/images/icon-elize-sinfondo.png",
                                            width: 44,
                                            height: 44,
                                            fit: BoxFit.contain,
                                          ),
                                  )
                                : Text(alias!,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontSize: 20,
                                        color: profileSelection
                                            ? Colors.white
                                            : isSelected != null && isSelected!
                                                ? Get.theme.colorScheme.surface
                                                : Get.theme.colorScheme
                                                    .onSurface,
                                        fontWeight: FontWeight.w900))),
                      )
                    : const SizedBox.shrink(),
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
                        maxLines: profileSelection ? 1 : null,
                        overflow:
                            profileSelection ? TextOverflow.ellipsis : null,
                        style: TextStyle(
                            fontSize: Get.height < 700
                                ? 10
                                : Get.height < 750
                                    ? 12
                                    : 14,
                            color: profileSelection
                                ? const Color(0xFF24231F)
                                : isSelected != null && isSelected!
                                    ? Get.theme.colorScheme.onSurface
                                    : Get.theme.colorScheme.onSurface,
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
                        profileSelection
                            ? Text(
                                course!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.start,
                                style: const TextStyle(
                                  fontSize: 10,
                                  color: Color(0xFF655F50),
                                ),
                              )
                            : Wrap(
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
                                            ? Get.theme.colorScheme.onSurface
                                            : Get.theme.colorScheme.onSurface,
                                        fontWeight:
                                            isSelected != null && isSelected!
                                                ? FontWeight.w400
                                                : FontWeight.normal),
                                  ),
                                  // if (paralelo != null)
                                  //   Text(
                                  //     " - ",
                                  //     style: TextStyle(
                                  //         fontSize: Get.height < 700
                                  //             ? 10
                                  //             : Get.height < 750
                                  //                 ? 12
                                  //                 : 14,
                                  //         color: isSelected != null && isSelected!
                                  //             ? Get.theme.colorScheme.surface
                                  //             : Get.theme.colorScheme.onSurface,
                                  //         fontWeight: isSelected != null && isSelected!
                                  //             ? FontWeight.w400
                                  //             : FontWeight.normal),
                                  //   ),
                                  // if (paralelo != null || modality != null)
                                  //   Text(
                                  //     "${paralelo ?? ""} ${modality ?? ""}",
                                  //     style: TextStyle(
                                  //         fontSize: Get.height < 700
                                  //             ? 10
                                  //             : Get.height < 750
                                  //                 ? 12
                                  //                 : 14,
                                  //         color: isSelected != null && isSelected!
                                  //             ? Get.theme.colorScheme.surface
                                  //             : Get.theme.colorScheme.onSurface,
                                  //         fontWeight: isSelected != null && isSelected!
                                  //             ? FontWeight.w400
                                  //             : FontWeight.normal),
                                  //   ),
                                ],
                              ),
                    ],
                  ),
                ),
                if (profileSelection)
                  const Padding(
                    padding: EdgeInsets.only(left: 6),
                    child: Icon(Icons.chevron_right,
                        size: 20, color: Color(0xFF655F50)),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
