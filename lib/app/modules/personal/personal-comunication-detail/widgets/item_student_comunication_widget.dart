import 'package:cached_network_image/cached_network_image.dart';
import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class ItemStudentComunicationWidget extends StatelessWidget {
  const ItemStudentComunicationWidget({super.key, required this.student});

  final ComunicacionesDetalle student;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    var vistoPlataforma = '';
    var vp = student.vistoPlataforma;
    if (vp != null) {
      if (vp.toLowerCase() == "web") {
        vistoPlataforma = " desde la ${student.vistoPlataforma!.toLowerCase()}";
      } else {
        vistoPlataforma = " desde el ${student.vistoPlataforma!.toLowerCase()}";
      }
    }
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: Container(
                width: Get.height < 700
                    ? 40
                    : Get.height < 750
                        ? 44
                        : 48,
                height: Get.height < 700
                    ? 40
                    : Get.height < 750
                        ? 44
                        : 48,
                color: Get.theme.colorScheme.inverseSurface,
                child: Obx(
                  () => ConnectionSubscriptionController.to.status.value ==
                              ConnecctionStatus.online &&
                          student.fotoMatricula?.thumbnail != null
                      // ? Image.network(
                      //     "${ApiConfig.filesUrl}/${student.fotoMatricula!.thumbnail}",
                      //     fit: BoxFit.cover,
                      //     errorBuilder: (_, e, a) => const SizedBox.shrink(),
                      //   )
                      ? CachedNetworkImage(
                          imageUrl:
                              "${ApiConfig.filesUrl}/${student.fotoMatricula!.thumbnail}",
                          fit: BoxFit.cover,
                          errorWidget: (_, e, a) => const SizedBox.shrink(),
                        )

                      // FadeInImage.assetNetwork(
                      //     fadeInCurve: Curves.easeIn,
                      //     placeholder: "assets/images/app_logo2.png",
                      //     fit: BoxFit.cover,
                      //     image:
                      //         // Image.network(
                      //         "${ApiConfig.filesUrl}/${student.fotoMatricula!.thumbnail}",
                      //     // height: Get.height < 750 ? 50 : 54,
                      //     // width: Get.height < 750 ? 50 : 54,
                      //     imageErrorBuilder: (_, e, a) => Image.asset(
                      //       "assets/images/app_logo2.png",
                      //       // width: 80,
                      //       // height: 80,
                      //       fit: BoxFit.contain,
                      //       // color: Get.theme.colorScheme.onSurface,
                      //     ),
                      //     // placeholderErrorBuilder: (_, e, a) => const Icon(Icons.access_alarm),
                      //     // width: 40,
                      //     // height: 40,
                      //     //   fit: BoxFit.contain,
                      //     // ),
                      //   )
                      : Center(
                          child: Text(
                            student.receptor?[0] ?? "",
                            style: const TextStyle(fontSize: 22),
                          ),
                        ),
                )),
          ),
          const SizedBox(width: 7),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  student.receptor ?? "sin nombre",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Get.theme.colorScheme.onPrimary,
                      fontSize: Get.height < 700
                          ? 12
                          : Get.height < 750
                              ? 13
                              : 14,
                      height: 1.3),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                // SizedBox(height: 5),
                if (student.cursoParalelo != null)
                  Text(
                    student.cursoParalelo ?? "sin curso",
                    style: TextStyle(
                        color: Get.theme.colorScheme.onSecondary,
                        fontSize: Get.height < 700
                            ? 10
                            : Get.height < 750
                                ? 11
                                : 12,
                        height: 1.3),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                // represnetante
                if (student.receptor2 != null)
                  Text(
                    student.receptor2 ?? "Representante desconocido",
                    style: TextStyle(
                        color: Get.theme.colorScheme.onPrimary,
                        fontSize: Get.height < 700
                            ? 10
                            : Get.height < 750
                                ? 11
                                : 12,
                        height: 1.3),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                // fecha enq ue vio la com
                if (student.visto ?? false)
                  Text(
                    "Visto$vistoPlataforma el ${mapDays[student.fechaVisto!.weekday]!.toLowerCase()} ${student.fechaVisto!.day} de ${mapMonths[student.fechaVisto!.month]} del ${student.fechaVisto!.year}, ${DateFormat("HH:mm:ss ").format(student.fechaVisto!)}",
                    style: TextStyle(
                        color: Get.theme.colorScheme.onPrimaryContainer,
                        fontSize: Get.height < 700
                            ? 8
                            : Get.height < 750
                                ? 9
                                : 10,
                        height: 1.3),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
