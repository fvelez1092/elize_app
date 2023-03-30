import 'package:flutter/material.dart';
import 'package:table_sticky_headers/table_sticky_headers.dart';
class TableStikyWidget extends StatelessWidget {
  const TableStikyWidget({super.key, required this.data});
  final List<List<String>> data;

  @override
  Widget build(BuildContext context) {
    return StickyHeadersTable(
      columnsLength: data[0].length,
      rowsLength: data.length,
      columnsTitleBuilder: (i) => Text(
        data[0][i],
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      rowsTitleBuilder: (i) => Text(
        data[i][0],
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      contentCellBuilder: (i, j) => Text(data[i][j]),
      legendCell: const Text(''),
    );
      
  }
}