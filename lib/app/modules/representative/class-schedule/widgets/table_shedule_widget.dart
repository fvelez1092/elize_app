import 'package:elize/app/data/models/representative/class_schedule_response_model.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/modules/widgets/item_splash_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:table_sticky_headers/table_sticky_headers.dart';

class TableSheduleWidget extends StatelessWidget {
  const TableSheduleWidget({super.key, required this.horarios, required this.dias, required this.horas});
  final List<List<Horario>> horarios;
  final List<Dia> dias;
  final List<Hora> horas;
  // final dias = [
  //   'Lunes',
  //   'Martes',
  //   'Miércoles',
  //   'Jueves',
  //   'Viernes',
  // ];
  // final horas = ['7:00 a 7:40', '7:4 a 8:20', '8:20 a 9:00', '9:00 a 9:40', '9:40 a 10:20'];
  // final horarios = [
  //   [
  //     "matematicas",
  //     "quimica",
  //   ],
  //   [
  //     "fisica",
  //     "biologia",
  //   ],
  //   [
  //     "historia",
  //     "geografia",
  //   ],
  //   [
  //     "lenguaje",
  //     "religion",
  //   ],
  //   [
  //     "educacion fisica",
  //     "arte",
  //   ],
  // ];
  // final horarios = [
  //   [
  //     "matematicas",
  //     "quimica",
  //     "fisica",
  //     "biologia",
  //     "historia",
  //   ],
  //   [
  //     "fisica",
  //     "biologia",
  //     "historia",
  //     "geografia",
  //     "lenguaje",
  //   ],
  //   [
  //     "historia",
  //     "geografia",
  //     "lenguaje",
  //     "religion",
  //     "educacion fisica",
  //   ],
  //   [
  //     "lenguaje",
  //     "religion",
  //     "educacion fisica",
  //     "arte",
  //     "matematicas",
  //   ],
  //   [
  //     "educacion fisica",
  //     "arte",
  //     "matematicas",
  //     "quimica",
  //     "fisica",
  //   ],
  // ];
  @override
  Widget build(BuildContext context) {
    ScrollController horizontalBodyController = ScrollController();
    // obtener el dia de la semana
    var dayOfWeek = DateTime.now().weekday;
    // poner el scroll en el dia de la semana
    // esperar a que se renderize el widget
    // dia miercoles
    // dayOfWeek = DateTime.wednesday;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (dayOfWeek == DateTime.saturday || dayOfWeek == DateTime.sunday) {
        dayOfWeek = DateTime.monday;
      }
      dayOfWeek -= 1;
      horizontalBodyController.animateTo(
        duration: const Duration(milliseconds: 500),
        dayOfWeek * 150.0,
        curve: Curves.easeIn,
      );
    });
    return StickyHeadersTable(
        scrollControllers: ScrollControllers(
          horizontalBodyController: horizontalBodyController,
        ),
        columnsLength: dias.length,
        rowsLength: horas.length,
        columnsTitleBuilder: (i) => Container(
              decoration: BoxDecoration(
                color: Get.theme.colorScheme.primary,
                // border: Border.all(color: Get.theme.colorScheme.secondary, width: 1.0),
                border: Border(
                  bottom: BorderSide(
                    color: Get.theme.colorScheme.secondary,
                    width: 1.0,
                  ),
                  right: BorderSide(
                    color: Get.theme.colorScheme.secondary,
                    width: 1.0,
                  ),
                  top: BorderSide(
                    color: Get.theme.colorScheme.secondary,
                    width: 1.0,
                  ),
                ),
              ),
              width: double.infinity,
              height: double.infinity,
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.all(3),
              child: Text(
                dias[i].nombre?.capitalizeFirst ?? "sin nombre",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: Get.height < 700
                      ? 9
                      : Get.height < 750
                          ? 11
                          : 13,
                  fontWeight: FontWeight.w600,
                ),
                // textAlign: TextAlign.left,
              ),
            ),
        rowsTitleBuilder: (i) => Container(
              decoration: BoxDecoration(
                // color: Get.theme.colorScheme.primary,
                //   border: Border.all(color: Get.theme.colorScheme.secondary, width: 1.0),
                border: Border(
                  bottom: BorderSide(
                    color: Get.theme.colorScheme.secondary,
                    width: 1.0,
                  ),
                  right: BorderSide(
                    color: Get.theme.colorScheme.secondary,
                    width: 1.0,
                  ),
                  left: BorderSide(
                    color: Get.theme.colorScheme.secondary,
                    width: 1.0,
                  ),
                ),
              ),
              padding: const EdgeInsets.all(3),
              alignment: Alignment.centerLeft,
              child: Text(
                horas[i].nombre?.capitalize ?? "sin nombre",
                style: TextStyle(
                  fontSize: Get.height < 700
                      ? 9
                      : Get.height < 750
                          ? 11
                          : 13,
                  fontWeight: FontWeight.bold,
                ),
                // textAlign: TextAlign.left,
                overflow: TextOverflow.fade,
              ),
            ),
        contentCellBuilder: (i, j) {
          // Ejemplo de código hexadecimal recibido como String
          // String hexColor = "#FF5733"; // Puedes recibir esto de una API, BD, etc.

          // Convertir el color hexadecimal a un objeto Color
          // Color dynamicColor = _hexToColor(hexColor);
          return ItemSplashWidget(
            onTap: () {
              showModalHorario(h: horarios[i][j], hora: horas[j]);
            },
            decoration: BoxDecoration(
              // color: Get.theme.colorScheme.primary,
              // border: Border.all(color: Get.theme.colorScheme.secondary, width: 1.0),
              // border solo para abajo y a la derecha
              border: Border(
                bottom: BorderSide(
                  color: Get.theme.colorScheme.secondary,
                  width: 1.0,
                ),
                right: BorderSide(
                  color: Get.theme.colorScheme.secondary,
                  width: 1.0,
                ),
              ),
            ),
            child: Container(
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.all(3),
              child: Text(
                (horarios[i][j].alias ?? 'sin nombre').capitalizeFirst ?? 'sin nombre',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: Get.height < 700
                      ? 9
                      : Get.height < 750
                          ? 11
                          : 13,
                  // fontWeight: FontWeight.w600,
                ),
                // textAlign: TextAlign.right,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          );
        },
        legendCell: Container(
          // width: double.infinity,
          // height: double.infinity,
          // color: Get.theme.colorScheme.primary,
          decoration: BoxDecoration(
            color: Get.theme.colorScheme.primary,
            border: Border.all(color: Get.theme.colorScheme.secondary, width: 1.0),
          ),
          padding: const EdgeInsets.all(3),
          alignment: Alignment.centerLeft,
          child: Text(
            'Horarios',
            style: TextStyle(
              color: Get.theme.colorScheme.surface,
              fontSize: Get.height < 700
                  ? 9
                  : Get.height < 750
                      ? 11
                      : 13,
              fontWeight: FontWeight.bold,
            ),
            // textAlign: TextAlign.left,
          ),
        ),
        cellAlignments: const CellAlignments.fixed(
          contentCellAlignment: Alignment.centerLeft,
          stickyColumnAlignment: Alignment.centerLeft,
          stickyRowAlignment: Alignment.centerLeft,
          stickyLegendAlignment: Alignment.centerLeft,
        ),
        cellDimensions: const CellDimensions.uniform(width: 150, height: 50)
        // bordes a la tabla

        // cellDimensions: const CellDimensions.fixed(
        //   contentCellWidth: 110,
        //   contentCellHeight: 35.0,
        //   stickyLegendWidth: 75.0,
        //   stickyLegendHeight: 40.0,
        // ),
        );
  }

  // Color _hexToColor(String hexColor) {
  //   hexColor = hexColor.toUpperCase().replaceAll("#", "");
  //   if (hexColor.length == 6) {
  //     hexColor = "FF$hexColor"; // Agregamos la opacidad (FF = 100%)
  //   }
  //   return Color(int.parse(hexColor, radix: 16));
  // }
}
