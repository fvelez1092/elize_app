import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/comunication_response_model.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class ComunicationWidget extends StatelessWidget {
  const ComunicationWidget({
    super.key,
    required this.comunication,
  });

  final Comunication comunication;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      // height: 100,
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Get.theme.colorScheme.surface,
        // color: Get.theme.colorScheme.onBackground,
        // border onley left
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            comunication.tipoComunicacion,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Get.theme.colorScheme.primaryContainer,
              fontSize: GlobalMemory.to.height < 750 ? 12 : 14,
              fontWeight: FontWeight.w600,
            ),
            // textAlign: TextAlign.start,
          ),
          SizedBox(height: GlobalMemory.to.height < 750 ? 5 : 7),
          Text(
            comunication.asunto,
            style: TextStyle(
                color: Get.theme.colorScheme.onSecondary,
                fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
                fontWeight: FontWeight.w400),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: GlobalMemory.to.height < 750 ? 5 : 7),
          Row(
            children: [
              Expanded(
                child: _buildDate(),
              ),
              Row(
                children: [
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
                        size: GlobalMemory.to.height < 750 ? 15 : 18,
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
                      size: GlobalMemory.to.height < 750 ? 15 : 18,
                    )
                ],
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDate() {
    DateTime date = comunication.fechaComunicacion!;
    // ??
    // comunication.comunicado2!;
    return Text(
      // month to string
      // "${mapMonths[date.month]!.toUpperCase()} ${date.year}",
      "${mapDays[date.weekday]}, ${date.day} de ${mapMonths[date.month]} del ${date.year}, ${DateFormat('hh:mm a').format(date)}",
      style: TextStyle(
        color: Get.theme.colorScheme.onPrimary,
        fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}
