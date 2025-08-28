import 'package:elize/app/data/models/global/enum_prioridad_comunicacion.dart';
import 'package:elize/app/data/models/student/comunications/student_comunications_response_model.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class StudentComunicationWidget extends StatelessWidget {
  const StudentComunicationWidget({super.key, required this.comunication});

  final StudentComunication comunication;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      // height: 100,
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Get.theme.colorScheme.surface,
        // color: Get.theme.colorScheme.onInverseSurface,
        // border onley left
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            comunication.tipoComunicacion!,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Get.theme.colorScheme.primaryContainer,
              fontSize: Get.height < 700
                  ? 11
                  : Get.height < 750
                      ? 12
                      : 14,
              fontWeight: FontWeight.w600,
            ),
            // textAlign: TextAlign.start,
          ),
          SizedBox(
            height: Get.height < 700
                ? 4
                : Get.height < 750
                    ? 5
                    : 7,
          ),
          Text(
            comunication.asunto!,
            style: TextStyle(
              color: Get.theme.colorScheme.onPrimary,
              fontSize: Get.height < 700
                  ? 9
                  : Get.height < 750
                      ? 10
                      : 12,
              fontWeight: FontWeight.w400,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(
            height: Get.height < 700
                ? 4
                : Get.height < 750
                    ? 5
                    : 7,
          ),
          Row(
            children: [
              Expanded(child: _buildDate()),
              Row(
                children: [
                  if (comunication.respuesta ?? false)
                    // const SizedBox(width: 5),
                    Icon(
                      Icons.chat_outlined,
                      // color: comunication.prioridadComunicacion ==
                      //         PrioridadComunicacion.urgente
                      //     ? Get.theme.colorScheme.onError
                      //     : ColorsApp.warning,
                      size: Get.height < 700
                          ? 13
                          : Get.height < 750
                              ? 15
                              : 18,
                    ),
                  if ((comunication.archivos is bool &&
                          comunication.archivos) ||
                      (comunication.archivos is List &&
                          comunication.archivos.isNotEmpty))
                    // rotate 90 degree
                    Transform.rotate(
                      angle: 215 * 3.14 / 180,
                      child: Icon(
                        Icons.attach_file,
                        color: ColorsApp.black,
                        size: Get.height < 700
                            ? 13
                            : Get.height < 750
                                ? 15
                                : 18,
                        // bold
                        // fontWeight: FontWeight.bold,
                      ),
                    ),
                  if (comunication.prioridadComunicacion !=
                      PrioridadComunicacion.normal)
                    // const SizedBox(width: 5),
                    Icon(
                      comunication.prioridadComunicacion ==
                              PrioridadComunicacion.urgente
                          ? Icons.error
                          : Icons.warning,
                      color: comunication.prioridadComunicacion ==
                              PrioridadComunicacion.urgente
                          ? Get.theme.colorScheme.onError
                          : ColorsApp.warning,
                      size: Get.height < 700
                          ? 13
                          : Get.height < 750
                              ? 15
                              : 18,
                    ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDate() {
    DateTime date = comunication.fechaComunicacion ?? DateTime.now();
    return Text(
      comunication.fechaComunicacion == null
          ? "Sin fecha"
          : "${mapDays[date.weekday]}, ${date.day} de ${mapMonths[date.month]} del ${date.year}, ${DateFormat('HH:mm').format(date)}",
      style: TextStyle(
        color: Get.theme.colorScheme.onSecondary,
        fontSize: Get.height < 700
            ? 9
            : Get.height < 750
                ? 10
                : 12,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}
