import 'package:elize_app/app/data/models/note_response_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:table_sticky_headers/table_sticky_headers.dart';

class TableStikyWidget extends StatelessWidget {
  TableStikyWidget({
    super.key,
    required this.mydata,
  });
  final ClasesDetallado mydata;
  List<String> titleColumn = [
    'Código',
    'Nombre',
    'Nota',
    'Faltas',
    'Asistencia',
    'Promedio',
  ];

  List<List<String>> data = [
    ['1', 'Juan', '10', '0', '100%', '10'],
    ['2', 'Juan', '10', '0', '100%', '10'],
    ['3', 'Juan', '10', '0', '100%', '10'],
    ['3', 'Juan', '10', '0', '100%', '10'],
    ['3', 'Juan', '10', '0', '100%', '10'],
    ['3', 'Juan', '10', '0', '100%', '10'],
    ['3', 'Juan', '10', '0', '100%', '10'],
    ['3', 'Juan', '10', '0', '100%', '10'],
  ];

  @override
  // Widget build(BuildContext context) {
  //   return SingleChildScrollView(
  //     scrollDirection: Axis.horizontal,
  //     child: Table(
  //       columnWidths: const {
  //         0: IntrinsicColumnWidth(), // Ancho de la primera columna
  //         1: IntrinsicColumnWidth(), // Ancho de la segunda columna
  //         2: IntrinsicColumnWidth(), // Ancho de la tercera columna
  //         3: IntrinsicColumnWidth(), // Ancho de la cuarta columna
  //         4: IntrinsicColumnWidth(), // Ancho de la cuarta columna
  //         5: IntrinsicColumnWidth(), // Ancho de la cuarta columna
  //       },
  //       border: TableBorder.all(),
  //       children: [
  //         // Fila de encabezado con elementos estáticos
  //         TableRow(
  //           children: [
  //             for (String item in cabecera)
  //               Container(
  //                 padding: const EdgeInsets.all(8.0),
  //                 child: Text(item),
  //               ),
  //           ],
  //         ),
  //         // Cuerpo de la tabla con primera columna estática
  //         ...tablaFilas(),
  //       ],
  //     ),
  //   );
  // }

  // List<TableRow> tablaFilas() => List.generate(filas.length, (index) {
  //       return TableRow(
  //         children: List.generate(cabecera.length, (subIndex) {
  //           // Celda de la primera columna
  //           if (subIndex == 0) {
  //             return Container(
  //               padding: const EdgeInsets.all(8.0),
  //               child: Text(filas[index][subIndex]),
  //             );
  //           } else {
  //             // Celda de la columna de datos
  //             return Container(
  //               padding: const EdgeInsets.all(8.0),
  //               child: Text(filas[index][subIndex]),
  //             );
  //           }
  //         }),
  //       );
  //     });
  build(BuildContext context) {
    List<String> titlesFilas = [];
    for (var nota in mydata.notas) {
      titlesFilas.add(nota["Asignatura"].toString());
    }
    List<List<String>> dataReady = [];
    for (var nota in mydata.notas) {
      List<String> rowData = [];
      // put values nota
      nota.forEach((key, value) {
        if (key != "Asignatura") {
          rowData.add(value.toString());
        }
      });
      dataReady.add(rowData);
    }

    return StickyHeadersTable(
      columnsLength: mydata.cabecera.length - 1,
      rowsLength: titlesFilas.length,
      columnsTitleBuilder: (i) => Text(mydata.cabecera[i + 1]),
      rowsTitleBuilder: (i) => HtmlWidget(titlesFilas[i]),
      contentCellBuilder: (i, j) => 
      HtmlWidget(dataReady[j][i]),
      legendCell: Text(mydata.cabecera[0]),
    );
  }
}
