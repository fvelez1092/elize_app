import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/note_response_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:table_sticky_headers/table_sticky_headers.dart';

class TableStikyWidget extends StatelessWidget {
  const TableStikyWidget({
    super.key,
    required this.mydata,
  });
  final ClasesDetallado mydata;
  @override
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
      columnsTitleBuilder: (i) => Text(
        mydata.cabecera[i + 1],
        style: TextStyle(
          fontSize: GlobalMemory.to.height < 750 ? 10 : 12,
          fontWeight: FontWeight.w600,
        ),
      ),
      rowsTitleBuilder: (i) => HtmlWidget(
        titlesFilas[i],
        textStyle: TextStyle(
          fontSize: GlobalMemory.to.height < 750 ? 11 : 13,
          fontWeight: FontWeight.w600,

        ),
        
      ),
      contentCellBuilder: (i, j) => HtmlWidget(
        dataReady[j][i],
        textStyle: TextStyle(
          fontSize: GlobalMemory.to.height < 750 ? 11 : 13,
          // fontWeight: FontWeight.w600,
        ),
      ),
      legendCell: Text(
        mydata.cabecera[0],
        style: TextStyle(
          fontSize: GlobalMemory.to.height < 750 ? 12 : 14,
          fontWeight: FontWeight.w800,
        ),
      ),
      cellAlignments: const CellAlignments.fixed(
        contentCellAlignment: Alignment.center,
        stickyColumnAlignment: Alignment.centerLeft,
        stickyRowAlignment: Alignment.center,
        stickyLegendAlignment: Alignment.centerLeft,
      ),
      cellDimensions: const CellDimensions.fixed(
        contentCellWidth: 75,
        contentCellHeight: 40.0,
        stickyLegendWidth: 100.0,
        stickyLegendHeight: 40.0,
      ),
    );
  }
}
