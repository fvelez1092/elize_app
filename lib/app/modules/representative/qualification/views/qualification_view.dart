// import 'package:elize/app/data/global_memory.dart';
// import 'package:elize/app/modules/representative/collecting/widgets/select_tab_widget.dart';
// import 'package:elize/app/modules/representative/qualification/widgets/dont_cant_see_notes_widget.dart';
// import 'package:elize/app/modules/representative/qualification/widgets/drop_down_button_widget.dart';
// import 'package:elize/app/modules/representative/qualification/widgets/graphic_widget2.dart';
// import 'package:elize/app/modules/representative/qualification/widgets/table_stiky_widget.dart';
// import 'package:elize/app/modules/representative/qualification/widgets/total_widget.dart';
// import 'package:elize/app/modules/widgets/container_section_widget.dart';
// import 'package:elize/app/modules/widgets/dont_data_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:skeletonizer/skeletonizer.dart';
// // import 'package:skeletons/skeletons.dart';

// import '../controllers/qualification_controller.dart';

// class QualificationView extends GetView<QualificationController> {
//   const QualificationView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Padding(
//           padding: GlobalMemory.to.padding,
//           child: SelectTabWidget(
//             isFirstActivate: controller.isDetail,
//             items: const [
//               "Detallado",
//               "Gráfico",
//             ],
//             icons: const [
//               Icons.list_alt_outlined,
//               Icons.bar_chart,
//             ],
//           ),
//         ),
//         SizedBox(
//           height: Get.height < 750 ? 7 : 10,
//         ),

//         // Obx(
//         //   () =>
//         Expanded(
//           child: RefreshIndicator(
//             onRefresh: controller.fetchPartials,
//             child: SizedBox(
//               height: double.infinity,
//               child: SingleChildScrollView(
//                   physics: const AlwaysScrollableScrollPhysics(),
//                   child: Obx(
//                     () => !controller.verNotas.value
//                         ? const DontCantSeeNotesWidget()
//                         : ContainerSectionWidget(
//                             margin: GlobalMemory.to.padding,
//                             padding: EdgeInsets.zero,
//                             children: widgets(),
//                           ),
//                   )),
//             ),
//           ),
//         ),
//         // ),
//         Obx(
//           () => !controller.verNotas.value
//               ? const SizedBox.shrink()
//               : DropDownButtonWidget(
//                   list: controller.partials,
//                   itemSelected: controller.idPartialSelected.value,
//                   onChanged: (value) => controller.onchangePartial(value)),
//         )
//       ],
//     );
//   }

//   List<Widget> widgets() => [
//         Padding(
//           padding: EdgeInsets.only(
//               right: 20, left: 20, top: Get.height < 750 ? 17 : 20),
//           child: Column(
//             children: [
//               Obx(
//                 () => TotalWidget(
//                   textMessage1: "Promedio general",
//                   textTotal: controller.notes?.promedioGeneral.description,
//                   total: controller.notes?.promedioGeneral.promedio,
//                   isLoading:
//                       controller.isLoading.value || controller.isLoadingN.value,
//                 ),
//               ),
//               SizedBox(
//                 height: Get.height < 750 ? 7 : 10,
//               ),
//               if (controller.notes?.comportamiento.promedio != null) ...[
//                 Obx(
//                   () => TotalWidget(
//                     textMessage1: "Comportamiento",
//                     textTotal: controller.notes?.comportamiento.description,
//                     // total: controller.comportamiento.value,
//                     total: controller.notes?.comportamiento.promedio,
//                     isLoading: controller.isLoading.value ||
//                         controller.isLoadingN.value,
//                   ),
//                 ),
//               ],

//               SizedBox(
//                 // color: Colors.red,
//                 height: Get.height < 750 ? 17 : 20,
//               ),

//               // Container(
//               //   color: Colors.red,
//               //   height: 10,
//               // ),
//             ],
//           ),
//         ),
//         Divider(
//           height: 2,
//           thickness: 2,
//           color: Get.theme.colorScheme.inverseSurface,
//         ),
//         SizedBox(
//           // color: Colors.red,
//           height: Get.height < 750 ? 7 : 10,
//         ),
//         Obx(
//           () => controller.isLoading.value ||
//                   controller.isLoadingN.value &&
//                       controller.idPartialSelected.value != "-1"
//               ?
//               // SkeletonParagraph(
//               //     style: const SkeletonParagraphStyle(lines: 4),
//               //   )
//               Column(
//                   children: List.generate(
//                       4,
//                       (index) => Skeletonizer(
//                             enabled: true,
//                             child: Container(
//                               width: double.infinity,
//                               height: 16, // Ajusta según el tamaño del texto
//                               margin: const EdgeInsets.symmetric(vertical: 4),
//                               decoration: BoxDecoration(
//                                 color: Colors
//                                     .grey[300], // Simula el efecto de carga
//                                 borderRadius: BorderRadius.circular(4),
//                               ),
//                             ),
//                           )),
//                 )
//               : controller.notes == null ||
//                       controller.notes!.clases.detallado.notas.isEmpty ||
//                       controller.notes!.clases.grafico.alias.isEmpty
//                   ? const Center(
//                       child: DontDataWidget(
//                       svgDir: 'assets/svgs/check 1.svg',
//                       textTitle: "Sin Calificaciones",
//                       textSubtitle: "¡Aún no hay calificaciones asentadas!",
//                       // height: Get.height < 750 ? 70 : 80,
//                       // width: Get.height < 750 ? 70 : 80,
//                     ))
//                   : Obx(
//                       () => controller.isDetail.value != 1
//                           ? Container(
//                               padding:
//                                   const EdgeInsets.symmetric(horizontal: 20),
//                               // color: Colors.red,
//                               height: controller.notes!.clases.detallado.notas
//                                           .length ==
//                                       1
//                                   ? 75
//                                   : (controller.notes!.clases.detallado.notas
//                                               .length *
//                                           40.toDouble()) +
//                                       40,
//                               child: TableStikyWidget(
//                                 mydata: controller.notes!.clases.detallado,
//                                 // filas: const [],
//                               ),
//                             )
//                           : graphic(),
//                     ),
//         ),
//         const SizedBox(
//           height: 20,
//         ),
//       ];

//   SizedBox graphic() {
//     return SizedBox(
//       // width: double.infinity,
//       height: controller.notes!.clases.grafico.alias.length * 75.toDouble(),
//       // color: Colors.red.shade100,
//       // child: GraphicWidget(
//       //     data: controller.notes!.clases.grafico),
//       child: Stack(
//         children: [
//           Padding(
//             padding: const EdgeInsets.only(left: 18.5, right: 18.5),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [0, 2, 4, 6, 8, 10]
//                   .map((e) => VerticalDivider(
//                         width: 0.2,
//                         thickness: 0.2,
//                         endIndent: 25,
//                         indent: 5,
//                         color: Get.theme.colorScheme.primaryContainer,
//                       ))
//                   .toList(),
//             ),
//           ),
//           GraphicWidget2(data: controller.notes!.clases.grafico)
//         ],
//       ),
//     );
//   }
// }
import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/representative/collecting/widgets/select_tab_widget.dart';
import 'package:elize/app/modules/representative/qualification/widgets/dont_cant_see_notes_widget.dart';
import 'package:elize/app/modules/representative/qualification/widgets/double_selector_widget.dart';
import 'package:elize/app/modules/representative/qualification/widgets/graphic_widget2.dart';
import 'package:elize/app/modules/representative/qualification/widgets/table_stiky_widget.dart';
import 'package:elize/app/modules/representative/qualification/widgets/total_widget.dart';
import 'package:elize/app/modules/widgets/container_section_widget.dart';
import 'package:elize/app/modules/widgets/dont_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../controllers/qualification_controller.dart';

class QualificationView extends GetView<QualificationController> {
  const QualificationView({super.key});

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Column(
      children: [
        // Selector de parcial
        Obx(
          () => !controller.verNotas.value || controller.partials.isEmpty
              ? const SizedBox.shrink()
              : Padding(
                  padding: const EdgeInsets.only(
                    left: 20,
                    right: 20,
                    top: 10,
                    bottom: 10,
                  ),
                  child: DoubleSelectorWidget(
                    controller: controller,
                  ),
                ),
        ),

        // Selector Detallado / Gráfico
        Padding(
          padding: GlobalMemory.to.padding,
          child: SelectTabWidget(
            isFirstActivate: controller.isDetail,
            glassStyle: true,
            items: const [
              'Detallado',
              'Gráfico',
            ],
            icons: const [
              Icons.list_alt_outlined,
              Icons.bar_chart,
            ],
          ),
        ),

        SizedBox(
          height: Get.height < 750 ? 7 : 10,
        ),

        Expanded(
          child: RefreshIndicator(
            onRefresh: () async {
              await controller.fetchPartials();
            },
            child: SizedBox(
              height: double.infinity,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Obx(
                  () {
                    if (!controller.verNotas.value) {
                      return const DontCantSeeNotesWidget();
                    }

                    return ContainerSectionWidget(
                      margin: GlobalMemory.to.padding,
                      padding: EdgeInsets.zero,
                      children: _widgets(),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> _widgets() {
    return [
      Obx(() {
        final notes = controller.notes;
        final bool loading =
            controller.isLoading.value || controller.isLoadingN.value;
        final bool hasDetailedGrades =
            notes?.clases.detallado.notas.isNotEmpty ?? false;
        final bool hasGraphGrades =
            notes?.clases.grafico.alias.isNotEmpty ?? false;

        return Column(
          children: [
            Padding(
              padding: EdgeInsets.only(
                right: 20,
                left: 20,
                top: Get.height < 750 ? 17 : 20,
              ),
              child: Column(
                children: [
                  TotalWidget(
                    textMessage1: 'Promedio general',
                    textTotal: notes?.promedioGeneral.description,
                    total: notes?.promedioGeneral.promedio,
                    isLoading: loading,
                  ),
                  SizedBox(height: Get.height < 750 ? 7 : 10),
                  TotalWidget(
                    textMessage1: 'Comportamiento',
                    textTotal: notes?.comportamiento.description,
                    total: notes?.comportamiento.promedio,
                    isLoading: loading,
                  ),
                  SizedBox(height: Get.height < 750 ? 17 : 20),
                ],
              ),
            ),
            Divider(
              height: 2,
              thickness: 2,
              color: Get.theme.colorScheme.inverseSurface,
            ),
            SizedBox(height: Get.height < 750 ? 7 : 10),
            if (loading)
              _loadingWidget()
            else if (notes == null ||
                (controller.isDetail.value == 1
                    ? !hasGraphGrades
                    : !hasDetailedGrades))
              const Center(
                child: DontDataWidget(
                  svgDir: 'assets/svgs/check 1.svg',
                  textTitle: 'Sin calificaciones',
                  textSubtitle: '¡Aún no hay calificaciones asentadas!',
                ),
              )
            else if (controller.isDetail.value != 1)
              _detailedView(notes)
            else
              _graphicView(notes),
            const SizedBox(height: 20),
          ],
        );
      }),
    ];
  }

  Widget _loadingWidget() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
      ),
      child: Column(
        children: List.generate(
          4,
          (index) => Skeletonizer(
            enabled: true,
            child: Container(
              width: double.infinity,
              height: 70,
              margin: const EdgeInsets.symmetric(
                vertical: 5,
              ),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // VISTA DETALLADA
  // ─────────────────────────────────────────────────────────────

  Widget _detailedView(dynamic notes) {
    final data = notes.clases.detallado;
    final rowCount = data.notas.length;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      height: rowCount == 1 ? 75 : rowCount * 40.0 + 40,
      child: TableStikyWidget(mydata: data),
    );
  }

  Widget _subjectCard(dynamic clase) {
    final List<dynamic> parametros = _getParametros(clase);

    final List<dynamic> estudiantes = _getEstudiantes(clase);

    final dynamic estudiante =
        estudiantes.isNotEmpty ? estudiantes.first : null;

    final double promedio = _toDouble(_readProperty(clase, 'promedio'));

    final int totalActividades =
        _toInt(_readProperty(clase, 'totalActividades'));

    final int totalCalificadas =
        _toInt(_readProperty(clase, 'totalCalificadas'));

    final int totalPendientes = _toInt(_readProperty(clase, 'totalPendientes'));

    return Card(
      margin: const EdgeInsets.only(
        bottom: 12,
      ),
      elevation: 0,
      color: Get.theme.colorScheme.surfaceContainer,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
          color: Get.theme.colorScheme.outlineVariant,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    _readProperty(
                          clase,
                          'asignatura',
                        )?.toString() ??
                        'Asignatura',
                    style: Get.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                _averageBadge(promedio),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _informationChip(
                  icon: Icons.assignment_outlined,
                  label: '$totalActividades actividades',
                ),
                _informationChip(
                  icon: Icons.check_circle_outline,
                  label: '$totalCalificadas calificadas',
                ),
                _informationChip(
                  icon: Icons.pending_actions_outlined,
                  label: '$totalPendientes pendientes',
                ),
              ],
            ),
            if (estudiante != null) ...[
              const SizedBox(height: 12),
              Text(
                _readProperty(
                      estudiante,
                      'estudiante',
                    )?.toString() ??
                    '',
                style: Get.textTheme.bodySmall?.copyWith(
                  color: Get.theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
            if (parametros.isNotEmpty) ...[
              const SizedBox(height: 15),
              Divider(
                height: 1,
                color: Get.theme.colorScheme.outlineVariant,
              ),
              const SizedBox(height: 10),
              ...parametros.map(
                (parametro) => _parameterItem(
                  parametro,
                  estudiante,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _parameterItem(
    dynamic parametro,
    dynamic estudiante,
  ) {
    final String key = _readProperty(parametro, 'key')?.toString() ?? '';

    final dynamic estadistica = _getParameterStatistics(
      estudiante,
      key,
    );

    final double promedio = _toDouble(
      _readProperty(
        estadistica,
        'promedio',
      ),
    );

    final int pendientes = _toInt(
      _readProperty(
        estadistica,
        'totalPendientes',
      ),
    );

    final String nombre =
        _readProperty(parametro, 'nombre')?.toString() ?? 'Parámetro';

    final String alias = _readProperty(parametro, 'alias')?.toString() ?? '';

    final int porcentaje = _toInt(
      _readProperty(
        parametro,
        'porcentaje',
      ),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 7,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  alias.isEmpty ? nombre : '$alias · $nombre',
                  style: Get.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '$porcentaje% · '
                  '$pendientes pendiente${pendientes == 1 ? '' : 's'}',
                  style: Get.textTheme.bodySmall?.copyWith(
                    color: Get.theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Text(
            _formatNumber(promedio),
            style: Get.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _averageBadge(double promedio) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        _formatNumber(promedio),
        style: Get.textTheme.titleSmall?.copyWith(
          color: Get.theme.colorScheme.onPrimaryContainer,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _informationChip({
    required IconData icon,
    required String label,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 15,
            color: Get.theme.colorScheme.primary,
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: Get.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // VISTA GRÁFICA
  // ─────────────────────────────────────────────────────────────

  Widget _graphicView(dynamic notes) {
    final data = notes.clases.grafico;
    return SizedBox(
      height: data.alias.length * 75.0,
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [0, 2, 4, 6, 8, 10]
                  .map(
                    (_) => VerticalDivider(
                      width: 0.2,
                      thickness: 0.2,
                      endIndent: 25,
                      indent: 5,
                      color: Get.theme.colorScheme.outlineVariant,
                    ),
                  )
                  .toList(),
            ),
          ),
          GraphicWidget2(data: data),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // LECTURA SEGURA DE LOS DATOS DEL PREVIEW
  // ─────────────────────────────────────────────────────────────

  List<dynamic> _getClases(dynamic preview) {
    if (preview == null) {
      return [];
    }

    try {
      final dynamic clases = _readProperty(preview, 'clases');

      if (clases is List) {
        return clases;
      }
    } catch (_) {
      return [];
    }

    return [];
  }

  List<dynamic> _getParametros(dynamic clase) {
    try {
      final dynamic parametros = _readProperty(clase, 'parametros');

      if (parametros is List) {
        return parametros;
      }
    } catch (_) {
      return [];
    }

    return [];
  }

  List<dynamic> _getEstudiantes(dynamic clase) {
    try {
      final dynamic estudiantes = _readProperty(clase, 'estudiantes');

      if (estudiantes is List) {
        return estudiantes;
      }
    } catch (_) {
      return [];
    }

    return [];
  }

  dynamic _getParameterStatistics(
    dynamic estudiante,
    String key,
  ) {
    if (estudiante == null || key.isEmpty) {
      return null;
    }

    try {
      final dynamic parametros = _readProperty(estudiante, 'parametros');

      if (parametros is Map) {
        return parametros[key];
      }
    } catch (_) {
      return null;
    }

    return null;
  }

  dynamic _getResumen(dynamic preview) {
    return _readProperty(preview, 'resumen');
  }

  dynamic _getPromedioGeneral(dynamic preview) {
    final dynamic resumen = _getResumen(preview);

    return _readProperty(
      resumen,
      'promedioGeneral',
    );
  }

  dynamic _getMaterias(dynamic preview) {
    final dynamic resumen = _getResumen(preview);

    return _readProperty(
          resumen,
          'materias',
        ) ??
        0;
  }

  dynamic _getBaseAprobacion(dynamic preview) {
    return _readProperty(
          preview,
          'baseAprobacion',
        ) ??
        0;
  }

  dynamic _readProperty(
    dynamic object,
    String property,
  ) {
    if (object == null) {
      return null;
    }

    if (object is Map) {
      const aliases = {
        'baseAprobacion': 'base_aprobacion',
        'promedioGeneral': 'promedio_general',
        'totalActividades': 'total_actividades',
        'totalCalificadas': 'total_calificadas',
        'totalPendientes': 'total_pendientes',
        'idClase': 'id_clase',
      };
      return object[property] ?? object[aliases[property]];
    }

    /*
     * Para objetos creados mediante modelos Dart.
     * Estos casos deben coincidir con los atributos del modelo.
     */
    switch (property) {
      case 'baseAprobacion':
        return object.baseAprobacion;

      case 'resumen':
        return object.resumen;

      case 'materias':
        return object.materias;

      case 'promedioGeneral':
        return object.promedioGeneral;

      case 'clases':
        return object.clases;

      case 'idClase':
        return object.idClase;

      case 'asignatura':
        return object.asignatura;

      case 'parametros':
        return object.parametros;

      case 'estudiantes':
        return object.estudiantes;

      case 'promedio':
        return object.promedio;

      case 'totalActividades':
        return object.totalActividades;

      case 'totalCalificadas':
        return object.totalCalificadas;

      case 'totalPendientes':
        return object.totalPendientes;

      case 'estudiante':
        return object.estudiante;

      case 'key':
        return object.key;

      case 'nombre':
        return object.nombre;

      case 'alias':
        return object.alias;

      case 'porcentaje':
        return object.porcentaje;

      default:
        return null;
    }
  }

  double _toDouble(dynamic value) {
    if (value is num) {
      return value.toDouble();
    }

    return double.tryParse(
          value?.toString() ?? '',
        ) ??
        0;
  }

  int _toInt(dynamic value) {
    if (value is num) {
      return value.toInt();
    }

    return int.tryParse(
          value?.toString() ?? '',
        ) ??
        0;
  }

  String _formatNumber(dynamic value) {
    final double number = _toDouble(value);

    if (number == number.roundToDouble()) {
      return number.toStringAsFixed(0);
    }

    return number.toStringAsFixed(2);
  }
}
