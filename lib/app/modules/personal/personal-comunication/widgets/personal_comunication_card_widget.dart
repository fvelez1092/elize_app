import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/modules/personal/personal-comunication/widgets/tags_comunications_widget.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:elize/app/helpers/logger_profile.dart';

final logger = getLogger('ListComunicationPersonal');

class ComunicationCardWidget extends StatelessWidget {
  const ComunicationCardWidget({super.key, required this.com});
  // final Comunication comunication;
  final PersonalComunication? com;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    if (com != null) {
      logger.d('''
id: ${com?.idEncabezado}
Emisor: ${com?.emisor}
Receptor: ${com?.nombreReceptor}
Categoria: ${com?.categoria} id: ${com?.idcategoria}
Asunto: ${com?.asunto}
Visto: ${com?.visto}
''');
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          com?.tipoComunicacion ?? 'Tipo de comunicación',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
              fontSize: Get.height < 700
                  ? 12
                  : Get.height < 750
                      ? 13
                      : 14,
              fontWeight: FontWeight.w600,
              color: Get.theme.colorScheme.onPrimary),
        ),
        SizedBox(
            height: Get.height < 700
                ? 4
                : Get.height < 750
                    ? 5
                    : 7),
        Text(
            com?.asunto ??
                'nombre de la comunicacion texto largo para ver como se comporta el texto en la pantalla'
                    .capitalizeFirst!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            // softWrap: true,
            style: TextStyle(
                fontSize: Get.height < 700
                    ? 10
                    : Get.height < 750
                        ? 11
                        : 12,
                fontWeight: FontWeight.w400,
                color: Get.theme.colorScheme.onPrimary)),
        SizedBox(
            height: Get.height < 700
                ? 4
                : Get.height < 750
                    ? 5
                    : 7),
        Row(
          children: [
            Text(
                com == null
                    ? "Grupal (15)"
                    : (com?.categoria == 'Recibidos'
                        ? (com?.emisor ?? 'Emisor desconocido')
                        : (com?.nombreReceptor ?? 'Receptor desconocido')),
                style: TextStyle(
                    fontSize: Get.height < 700
                        ? 10
                        : Get.height < 750
                            ? 11
                            : 12,
                    fontWeight: FontWeight.w400,
                    color: Get.theme.colorScheme.onSecondary)),
            const SizedBox(width: 5),
            if (com?.totalVistos != null && com?.totalVistos != 0)
              Row(
                children: [
                  if (com!.totalReceptores != 1) ...[
                    Text(
                      com?.totalVistos?.toString() ?? "5",
                      style: TextStyle(
                        fontSize: Get.height < 700
                            ? 10
                            : Get.height < 750
                                ? 11
                                : 12,
                        fontWeight: FontWeight.w600,
                        color: Get.theme.colorScheme.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(width: 2),
                  ],
                  SvgPicture.asset(
                    "assets/svgs/icons/check.svg",
                    fit: BoxFit.contain,
                    height: 10,
                    width: 10,
                    // color: Get.theme.colorScheme.primary,
                    // color: ColorsApp.red,
                  ),
                ],
              ),
          ],
        ),
        SizedBox(
            height: Get.height < 700
                ? 4
                : Get.height < 750
                    ? 5
                    : 7),
        TagComunicationWidget(com: com),
        SizedBox(
            height: Get.height < 700
                ? 4
                : Get.height < 750
                    ? 5
                    : 7),
        Row(
          children: [
            Expanded(
              child: _buildDate(),
            ),
            Row(
              children: [
                if (com?.respuesta ?? false)
                  // const SizedBox(width: 5),
                  Icon(
                    Icons.chat_rounded,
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
                // if ((comunication.archivos is bool && comunication.archivos) ||
                //     (comunication.archivos is List && comunication.archivos.isNotEmpty))

                // rotate 90 degree
                if (com?.tieneArchivos ?? false)
                  Transform.rotate(
                    angle: 215 * 3.14 / 180,
                    child: Icon(
                      Icons.attach_file,
                      color: Get.theme.colorScheme.onSurface,
                      size: Get.height < 700
                          ? 14
                          : Get.height < 750
                              ? 15
                              : 18,
                      // bold
                      // fontWeight: FontWeight.bold,
                    ),
                  ),
                // if (comunication.prioridadComunicacion != PrioridadComunicacion.normal)
                // const SizedBox(width: 5),
                if (com?.idprioridad == 2 || com?.idprioridad == 3)
                  Icon(
                    // comunication.prioridadComunicacion == PrioridadComunicacion.urgente ? Icons.error :
                    com?.idprioridad == 2 ? Icons.warning : Icons.error,
                    color:
                        //  comunication.prioridadComunicacion == PrioridadComunicacion.urgente
                        //     ? Get.theme.colorScheme.onError
                        //     :
                        com?.idprioridad == 2
                            ? ColorsApp.warning
                            : ColorsApp.danger,
                    size: Get.height < 700
                        ? 14
                        : Get.height < 750
                            ? 15
                            : 17,
                  )
              ],
            )
          ],
        ),
      ],
    );
  }

  Widget _buildDate() {
    // DateTime date = comunication.fechaComunicacion ?? DateTime.now();
    DateTime date = com?.fechaCreacion ?? DateTime.now();
    return Text(
      // comunication.fechaComunicacion == null
      //     ? "Sin fecha"
      //     :
      "${mapDays[date.weekday]}, ${date.day} de ${mapMonths[date.month]} del ${date.year}, ${DateFormat('HH:mm').format(date)}",
      style: TextStyle(
        color: Get.theme.colorScheme.onSecondary,
        fontSize: Get.height < 700
            ? 10
            : Get.height < 750
                ? 11
                : 12,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}
