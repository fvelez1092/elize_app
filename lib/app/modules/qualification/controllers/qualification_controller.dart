import 'package:elize_app/app/data/models/partial_response_model.dart';
import 'package:elize_app/app/data/providers/partial_provider.dart';
import 'package:elize_app/app/modules/utils/my_const.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class QualificationController extends GetxController {
  final isLoading = false.obs;
  final refreshController = RefreshController(initialRefresh: false);

  List<List<String>> tableData = [
    ["", "Lunes", "Martes", "Miércoles", "Jueves", "Viernes"],
    [
      "Juan",
      "8:00-10:00",
      "9:00-11:00",
      "10:00-12:00",
      "11:00-13:00",
      "12:00-14:00"
    ],
    [
      "María",
      "9:00-11:00",
      "10:00-12:00",
      "11:00-13:00",
      "12:00-14:00",
      "13:00-15:00"
    ],
    [
      "Pedro",
      "10:00-12:00",
      "11:00-13:00",
      "12:00-14:00",
      "13:00-15:00",
      "14:00-16:00"
    ],
    [
      "Laura",
      "11:00-13:00",
      "12:00-14:00",
      "13:00-15:00",
      "14:00-16:00",
      "15:00-17:00"
    ],
    [
      "Luis",
      "12:00-14:00",
      "13:00-15:00",
      "14:00-16:00",
      "15:00-17:00",
      "16:00-18:00"
    ],
  ];

  late List<Partial> partials;
  late List<Map<String, String>> modes;
  final modeSelected = "1".obs;
  final parcialeSelected = "14".obs;

  PartialProvider pp;

  QualificationController({required this.pp});

  @override
  void onInit() {
    super.onInit();
    modes = [
      {"id": "1", "name": "Detallado"},
      {"id": "2", "name": "Grafico"},
    ];
    fetchQualities(isFirst: true);
  }

  Future<void> fetchQualities({bool isFirst = false}) async {
    try {
      if (refreshController.isRefresh || isFirst) {
        isLoading.value = true;
        partials = [];
      }
      var response = await pp.getPartials(
        idPediodo: dashboardController.representativeSelected.idperiodo,
        idPersonaEstudiante:
            dashboardController.representativeSelected.idpersonaEstudiante,
        token: dashboardController.modules.token,
      );
      // sort by date desc
      if (response.ok) {
        // partials = [
        //   ...response.datos.sectiones.values
        //       .expand((element) => element)
        //       .toList()
        // ];
        // partials = response.datos.sectiones
        //     .map(
        //       (key, value) {
        //         return MapEntry(
        //           key,
        //           value.map((e) {
        //             e.modalidadDetalle = key;
        //             return e;
        //           }).toList(),
        //         );
        //       },
        //     )
        //     .values
        //     .expand((element) => element)
        //     .toList();
        int i = -1;
        response.datos.sectiones.forEach((key, value) {
          // print(key);
          // print(value);
          partials.add(Partial(
              id: i,
              periodo: 5,
              nombre: "nombre",
              alias: key,
              idmodalidadDetalle: 5,
              modalidadDetalle: "modalidadDetalle",
              aliasModalidad: "aliasModalidad",
              idestadoParcial: 11,
              estadoParcial: "estadoParcial",
              porcentaje: "60",
              evaluacion: true,
              supletorio: true,
              fechaInicio: DateTime.now(),
              fechaFin: DateTime.now(),
              orden: 5,
              enCurso: false,
              estado: false,
              creado: "creado",
              modificado: "modificado"));
          partials.addAll(value);
          i--;
        });

        if (partials.isNotEmpty) {
          parcialeSelected.value = 
          // last variable "estado parcial" == "ABIERTO"
          partials.lastWhere((element) => element.estadoParcial == "ABIERTO").id.toString();
        }
      } else {
        isLoading.value = false;
        return refreshController.loadNoData();
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
    isLoading.value = false;
    refreshController.refreshCompleted();
  }
}
