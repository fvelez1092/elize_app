import 'dart:io';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/helper.dart';
import 'package:elize/app/data/models/representative/class_schedule_response_model.dart';
import 'package:elize/app/data/providers/representative/class_schedule_provider.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:get/get.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class ClassScheduleController extends GetxController {
  ClassScheduleProvider csp;
  final isLoading = true.obs;

  final horarios = <List<Horario>>[].obs;
  final dias = <Dia>[].obs;
  final horas = <Hora>[].obs;

  ClassScheduleController({required this.csp});

  @override
  void onInit() async {
    await fetchData();
    super.onInit();
  }

  Future<void> fetchData() async {
    try {
      isLoading(true);

      var response = await csp.getData(
        idPediodo: dashboardController.representativeSelected!.idperiodo,
        // idPediodo: 101,
        idcursoParalelo:
            dashboardController.representativeSelected!.idcursoparalelo,
        // idcursoParalelo: 1441,
        idpersonEstudiante:
            dashboardController.representativeSelected!.idpersonaEstudiante,
        token: dashboardController.modules.token,
        // token:
        //     "eyJhbGciOiJIUzI1NiJ9.eyJpZGluc3RpdHVjaW9uIjozMywiaWRwZXJzb25hIjoyNDM4NSwiaWR1c3VhcmlvIjo5MzQwLCJpZHBlcmlvZG8iOjgwLCJpZHJvbCI6bnVsbCwiaWR0aXBvX2FjY2VzbyI6MywidGlwb19hY2Nlc28iOiJSRVBSRVNFTlRBTlRFIiwiY2VkdWxhIjoiMTU5OTk4ODg3NTU1Iiwibm9tYnJlc191c3VhcmlvIjoiQ0FTVFJPIE1VRU5URVMgTEFEWSJ9.7YAtiZsGeS835aJG-N8QEwdCvi1QYyLFUWo8YHAU6kg",
      );

      if (response.ok ?? false) {
        horarios.value = response.datos?.horario ?? [];
        dias.value = response.datos?.dias ?? [];
        horas.value = response.datos?.horas ?? [];
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion ?? "error al obtener información",
              type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      if (kDebugMode) {
        print(e);
      }
      showSnackBar(unexpectedError, type: TypeSnackBar.warning);
      saveError(
          action: "get",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "fetchData classShedule representative | student",
          token: dashboardController.modules.token);
    } finally {
      isLoading(false);
    }
  }

  void makePdf() async {
    final pdf = pw.Document();

    // Definir encabezados y datos
    // final headers = ['Nombre', 'Edad', 'País'];
    // final data = [
    //   ['Kevin', '25', 'Ecuador'],
    //   ['María', '30', 'México'],
    //   ['Juan', '28', 'Argentina'],
    // ];

    var headers = dias.map((e) => e.nombre).toList();
    headers.insert(0, 'Hora');
    var data = <List<String>>[];
    for (var hora in horas) {
      // var horaInicio = hora.horaInicio!.split(":");
      // var horaFin = hora.horaFin!.split(":");
      var row = <String>[hora.nombre!];
      // for (var horario in horarios) {
      //   var dia = horario.firstWhere((element) => element.dia == hora.dia);
      //   var clase = dia.clase?.nombre ?? 'desconocido';
      //   var docentes = dia.clase?.docentes?.map((e) => e.docente).join(', ') ?? 'desconocido';
      //   row.add('$clase - $docentes');
      // }
      data.add(row);
    }
    for (var col = 0; col < horarios.length; col++) {
      for (var fila = 0; fila < horarios[col].length; fila++) {
        var horario = horarios[col][fila];
        data[fila].add('${horario.alias}');
      }
    }

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        orientation: pw.PageOrientation.landscape,
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text('Horario de clases',
                  style: pw.TextStyle(
                      fontSize: 24, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 20),
              pw.TableHelper.fromTextArray(
                headers: headers,
                data: data,
                border: pw.TableBorder.all(),
                cellAlignment: pw.Alignment.centerLeft,
                headerStyle:
                    pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 14),
                cellStyle: const pw.TextStyle(fontSize: 12),
              ),
            ],
          );
        },
      ),
    );

    // Guardar el archivo en la carpeta temporal
    final output = await getTemporaryDirectory();
    final filePath = '${output.path}/Horario de clases.pdf';
    final file = File(filePath);
    await file.writeAsBytes(await pdf.save());

    // Abrir el archivo PDF
    OpenFilex.open(filePath);
  }
}
