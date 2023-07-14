// import 'package:elize/app/data/models/note_response_model.dart';
// import 'package:flutter/material.dart';
// import 'package:fl_chart/fl_chart.dart';

// class GraphicWidget extends StatelessWidget {
//   const GraphicWidget({super.key, required this.data});

//   final ClasesGrafico data;

//   @override
//   Widget build(BuildContext context) {
//     // graphic bar
//     return
//         // Text("graphic bar");
//         BarChart(
//       BarChartData(
//         maxY: 10,
//         barGroups: myBars(),
//         alignment: BarChartAlignment.spaceAround,
//         // backgroundColor: Colors.red,
//         borderData: FlBorderData(
//           show: false,
//         ),
//         gridData: FlGridData(
//           show: true,
//           horizontalInterval: 2,
//         ),
//         titlesData: FlTitlesData(
//           // rightTitles: SideTitles(showTitles: true, rotateAngle: -90),
//           bottomTitles: SideTitles(
//             showTitles: true,
//             // textStyle: TextStyle(color: Colors.black),
//             margin: 10,
//             getTitles: (double value) {
//               //   // return data.alias[value.toInt()] but length is > 4 then return data.alias[value.toInt()].substring(0, 4);
//               return data.alias[value.toInt()].length > 4
//                   ? ".${data.alias[value.toInt()].substring(0, 4)}"
//                   : data.alias[value.toInt()];
//             },
//             // rotateAngle: -90,
//             textDirection: TextDirection.rtl,
//           ),
//           leftTitles: SideTitles(
//             showTitles: false,
//             // textStyle: TextStyle(color: Colors.black),
//             // margin: 10,
//           ),
//         ),
//       ),
//     );
//   }

//   List<BarChartGroupData> myBars() {
//     List<BarChartGroupData> bars = [];
//     for (var i = 0; i < data.promedio.length; i++) {
//       bars.add(
//         BarChartGroupData(
//           // showingTooltipIndicators: [0],

//           barsSpace: 10,
//           x: i,
//           barRods: [
//             BarChartRodData(
//               y: data.promedio[i] == "-" ? 0 : double.parse(data.promedio[i]),
//               colors: [Colors.blue],
//               width: 30,
//               // borderSide: const BorderSide(color: Colors.black, width: 1),
//               borderRadius: const BorderRadius.only(
//                 topLeft: Radius.circular(5),
//                 topRight: Radius.circular(5),
//               ),
//             ),
//           ],
//         ),
//       );
//     }
//     return bars;
//   }
// }
