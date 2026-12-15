import 'package:d_chart/d_chart.dart';
import 'package:elize/app/data/models/representative/note_response_model.dart';
import 'package:elize/app/themes/elize_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GraphicWidget2 extends StatelessWidget {
  const GraphicWidget2({super.key, required this.data});
  final ClasesGrafico data;

  @override
  Widget build(BuildContext context) {
    return DChartBar(
      data: [
        {
          'id': 'Bar',
          'data': data.alias
              .map((e) => {
                    // "domain": e.substring(0, e.length > 4 ? 4 : e.length),
                    "domain": e,
                    "measure": data.promedio[data.alias.indexOf(e)] != "-"
                        ? double.parse(data.promedio[data.alias.indexOf(e)])
                        // ? 1.9
                        : 0.0,
                    //  double.parse(e != "-" ? e : "0")
                  })
              .toList(),
        },
      ],
      verticalDirection: false,
      // domainAxisTitleColor: Colors.red,
      // measureAxisTitleColor: Colors.red,
      // borderColor: Colors.black,
      domainLabelPaddingToAxisLine: 0,
      measureLabelPaddingToTick: 0,
      domainAxisTitleInPadding: 0,
      measureAxisTitleInPadding: 0,
      measureAxisTitleOutPadding: 0,
      domainLabelPaddingToTick: 0,
      domainAxisTitleOutPadding: 0,
      barValueAnchor: BarValueAnchor.start,
      barValuePosition: BarValuePosition.inside,

      // barValueColor: Colors.red,
      measureLabelFontSize: 10,
      domainLabelFontSize: 0,
      // borderColor: Colors.red,
      minimumPaddingBetweenLabel: 30,
      // measureAxisTitlePosition: TitlePositionY.left,
      // domainAxisTitlePosition: TitlePositionX.top,
      // xAxisTitle: "asd",
      // yAxisTitle: "asd",
      // domainLabelRotation: 90,
      // measureLabelRotation: 0,

      barValue: (data, index) =>
          data['domain'] + " ( " + data['measure'].toString() + " )",
      borderWidth: 2,

      barValueFontSize: Get.height < 700
          ? 6
          : Get.height < 750
              ? 9
              : 12,
      axisLineTick: 2,
      axisLinePointTick: 0,
      axisLinePointWidth: 0,
      axisLineColor: Theme.of(context).colorScheme.outlineVariant,
      animate: true,
      measureLabelPaddingToAxisLine: 0,
      barColor: (barData, index, id) =>
          Theme.of(context).brightness == Brightness.dark
              ? const Color(0xFFFFB56F)
              : ElizePalette.orange,
      showBarValue: true,
      showDomainLine: false,
      showMeasureLine: false,
      // measureMax: int.parse(data.notaMaxima[0]),
      // tranform 10.00 to 10

      measureMax: int.parse(data.notaMaxima[0] is int
          ? data.notaMaxima[0].toString()
          : data.notaMaxima[0].toString().split(".")[0]),
      measureMin: 0,
    );
  }
}
