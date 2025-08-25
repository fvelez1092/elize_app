import 'dart:io';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/global/justifications_response_model.dart';
import 'package:elize/app/data/models/global/justification_lista_models.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/providers/representative/justification_provider.dart';
import 'package:elize/app/modules/global/dashboard/controllers/dashboard_controller.dart';
import 'package:elize/app/modules/representative/justification/controllers/justification_controller.dart';
import 'package:elize/app/modules/representative/room-class/controllers/room_class_controller.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:logger/logger.dart';

Logger _logger = Logger();

class JustificationRegisterController extends GetxController {
  JustificationProvider jp;

  JustificationRegisterController({required this.jp});

  late final TextEditingController descriptionController;

  final isLoading = false.obs;

  final listTipoJustificativa = [
    {"name": "Justificación por día", "id": "1"},
    {"name": "Justificación por clase", "id": "2"},
  ];

  late List<Map> listRoomclass;

  // array obx para guardar las clases seleccionadas
  final classSelected = <Map>[].obs;

  final tipoJustificacionSelected = "0".obs;

  final files = <File>[].obs;

  /// Convierte el índice del dropdown al ID real de justificación
  /// [index] Índice del dropdown ("0", "1", etc.)
  /// Resultado: ID de justificación (1, 2) o 0 si inválido
  int getTipoJustificacionId(String indexString) {
    final index = int.tryParse(indexString) ?? -1;
    if (index >= 0 && index < listTipoJustificativa.length) {
      final idString = listTipoJustificativa[index]["id"];
      return int.tryParse(idString ?? "") ?? 0;
    }
    return 0; // Valor por defecto cuando no hay selección válida
  }

  final moreDyas = false.obs;

  final dateTextInitial = "".obs;
  final dateTextfinal = "".obs;

  DateTime? dateInitial;
  DateTime? dateEnd;

  final dateInitialIsSelected = false.obs;

  // Nuevas propiedades para manejo de parciales y clases
  final partials = <ParcialInfo>[].obs;
  final selectedPartial = Rxn<ParcialInfo>();
  final clasesInfo = <ClaseInfo>[].obs;
  final selectedClase = Rxn<ClaseInfo>();
  final isLoadingPartials = false.obs;
  final isLoadingClases = false.obs;

  // Variable para rastrear si el parcial viene pre-seleccionado (no editable)
  final isParcialPreselected = false.obs;

  // Fechas límite del parcial seleccionado
  DateTime? minDate;
  DateTime? maxDate;

  @override
  void onInit() {
    descriptionController = TextEditingController();

    // Verificar si se pasaron argumentos con clases y parciales
    final arguments = Get.arguments as Map<String, dynamic>?;

    if (arguments != null && arguments['clasesInfo'] != null) {
      // Usar clases pasadas como argumentos
      clasesInfo.value = List<ClaseInfo>.from(arguments['clasesInfo']);
    }

    if (arguments != null && arguments['parciales'] != null) {
      // Usar parciales pasados como argumentos
      partials.value = List<ParcialInfo>.from(arguments['parciales']);

      // Establecer parcial seleccionado desde la vista anterior (no se puede cambiar)
      if (arguments['selectedPartial'] != null) {
        selectedPartial.value = arguments['selectedPartial'] as ParcialInfo;
        isParcialPreselected.value = true; //  Marcar como pre-seleccionado
        updateDateLimits(); // Actualizar fechas límite
      }
    }

    //  Solo usar RoomClassController si no se pasaron argumentos (fallback)
    if (arguments == null || arguments['clasesInfo'] == null) {
      listRoomclass = Get.find<RoomClassController>()
          .list
          .map((element) => {
                "asignatura": element.asignatura,
                "id": element.idClase.toString()
              })
          .toList();
    }

    // Listener para detectar cambios en el tipo de justificación
    ever(tipoJustificacionSelected, (_) => onTipoJustificacionChanged());

    //  Solo cargar datos si no se pasaron como argumentos
    if (arguments == null) {
      loadInitialData();
    }

    super.onInit();
  }

  /// Carga los datos iniciales (parciales y clases)
  Future<void> loadInitialData() async {
    await loadPartials();
    await loadClases();
  }

  /// Carga los parciales disponibles desde JustificationController
  ///
  /// Reutiliza los datos ya cargados para evitar duplicación
  /// Resultado: datos consistentes entre vistas de justificación
  Future<void> loadPartials() async {
    try {
      isLoadingPartials.value = true;

      //  Reutilizar datos del JustificationController si está disponible
      if (Get.isRegistered<JustificationController>()) {
        final justificationController = Get.find<JustificationController>();

        // Asegurar que los parciales estén cargados
        if (justificationController.partials.isEmpty) {
          await justificationController.fetchPartials();
        }

        // Elimina los parciales de evaluación y supletorios
        partials.value = justificationController.partials.where(
          (parcial) => !parcial.evaluacion && !parcial.supletorio).toList();

        // Auto-seleccionar parcial según validaciones
        ParcialInfo? parcialAutoSeleccionado;
        
        // Buscar parcial con enCurso = true (debe ser auto-seleccionado)
        try {
          parcialAutoSeleccionado = partials.firstWhere((parcial) => parcial.enCurso);
          _logger.i('Parcial auto-seleccionado por enCurso: ${parcialAutoSeleccionado.modalidadDetalle} - ${parcialAutoSeleccionado.nombre}');
        } catch (e) {
          // Si no hay parcial en curso, seleccionar el primero habilitado
          try {
            parcialAutoSeleccionado = partials.firstWhere((parcial) => 
              parcial.estadoParcial != "PENDIENTE" && 
              parcial.estadoParcial != "FINALIZADO"
            );
            _logger.i('Parcial seleccionado (primero habilitado): ${parcialAutoSeleccionado.modalidadDetalle} - ${parcialAutoSeleccionado.nombre}');
          } catch (e2) {
            // Si no hay parciales habilitados, seleccionar el primero de la lista
            parcialAutoSeleccionado = partials.isNotEmpty ? partials.first : null;
            if (parcialAutoSeleccionado != null) {
              _logger.w('Parcial seleccionado (primero disponible): ${parcialAutoSeleccionado.modalidadDetalle} - ${parcialAutoSeleccionado.nombre}');
            }
          }
        }

        if (parcialAutoSeleccionado != null) {
          selectedPartial.value = parcialAutoSeleccionado;
          updateDateLimits();
        }
      } else {
        _logger.w(
            'JustificationController no registrado, cargando parciales independientemente');
        // Fallback: cargar parciales independientemente si es necesario
      }
    } catch (e, st) {
      _logger.e('''
      ERROR en loadPartials:
      Mensaje: $e
      Stack: $st
      ''');
    } finally {
      isLoadingPartials.value = false;
    }
  }

  /// Carga las clases disponibles desde datos compartidos
  ///
  /// Reutiliza clasesInfo del JustificationController para evitar duplicación
  /// Resultado: datos consistentes entre vistas de justificación
  Future<void> loadClases() async {
    try {
      isLoadingClases.value = true;

      //  Si ya tenemos clases cargadas desde argumentos, no hacer nada
      if (clasesInfo.isNotEmpty) {
        return;
      }

      //  Verificar si hay parcial seleccionado
      if (selectedPartial.value == null) {
        clasesInfo.clear();
        return;
      }

      //  Reutilizar datos del JustificationController si está disponible
      if (Get.isRegistered<JustificationController>()) {
        final justificationController = Get.find<JustificationController>();

        // Usar clases ya cargadas si están disponibles
        if (justificationController.clasesInfo.isNotEmpty) {
          clasesInfo.value = justificationController.clasesInfo.toList();
          _logger.i('''
CLASES REUTILIZADAS DEL CONTROLLER:
 • Total clases: ${clasesInfo.length}
 • Parcial: ${selectedPartial.value!.nombre}
          ''');
          return;
        }
      }

      //  Como último recurso, hacer llamada al servidor (solo si es necesario)
      _logger.w('Cargando clases desde servidor como último recurso...');
      await _loadClasesFromServer();
    } catch (e, st) {
      _logger.e('''
ERROR en loadClases:
Mensaje: $e
Stack: $st
      ''');
    } finally {
      isLoadingClases.value = false;
    }
  }

  /// Carga clases desde el servidor como último recurso
  Future<void> _loadClasesFromServer() async {
    final dashboardController = Get.find<DashboardController>();
    final idPersonaEstudiante =
        dashboardController.representativeSelected!.idpersonaEstudiante;
    final idPeriodo = dashboardController.representativeSelected!.idperiodo;
    final idCursoParalelo =
        dashboardController.representativeSelected!.idcursoparalelo;
    final idMatricula = dashboardController.representativeSelected!.idmatricula;
    final token = dashboardController.modules.token;

    final response = await jp.getJustifications(
      idPeriodo: idPeriodo,
      idCursoParalelo: idCursoParalelo,
      idParcial: selectedPartial.value!.id,
      idMatricula: idMatricula,
      idPersonaEstudiante: idPersonaEstudiante,
      token: token,
    );

    if (response.ok && response.clasesInfo != null) {
      clasesInfo.value = response.clasesInfo!;
      _logger.i('''
CLASES CARGADAS DESDE SERVIDOR:
 • Parcial: ${selectedPartial.value!.nombre}
 • Total clases: ${clasesInfo.length}
      ''');
    }
  }

  /// Actualiza las fechas límite según el parcial seleccionado
  void updateDateLimits() {
    if (selectedPartial.value != null) {
      //  Normalizar fechas a medianoche para evitar problemas de horas
      final fechaInicio = selectedPartial.value!.fechaInicio;
      final fechaFin = selectedPartial.value!.fechaFin;

      minDate = DateTime(fechaInicio.year, fechaInicio.month, fechaInicio.day);
      maxDate = DateTime(fechaFin.year, fechaFin.month, fechaFin.day, 23, 59,
          59); // Final del día
    }
  }

  /// Encuentra la primera fecha válida en el rango que cumple con el predicado
  ///
  /// [startDate] Fecha desde la cual comenzar a buscar
  /// Resultado: Primera fecha válida encontrada
  DateTime? findFirstValidDate(DateTime startDate) {

    // Convertir índice a ID real
    final tipoJustificacion = getTipoJustificacionId(tipoJustificacionSelected.value);

    if (tipoJustificacion == 0) {
      return null;
    }

    DateTime current = startDate;
    final searchLimit = maxDate ?? DateTime.now().add(Duration(days: 365));

    _logger.i('''
BUSCANDO FECHA VÁLIDA:
 • Fecha inicio búsqueda: ${DateFormat('yyyy-MM-dd EEEE').format(current)}
 • Límite búsqueda: ${DateFormat('yyyy-MM-dd').format(searchLimit)}
 • Min date: ${minDate != null ? DateFormat('yyyy-MM-dd').format(minDate!) : 'null'}
 • Max date: ${maxDate != null ? DateFormat('yyyy-MM-dd').format(maxDate!) : 'null'}
 • Tipo justificación: $tipoJustificacion
    ''');
    
    // Buscar hasta 100 días hacia adelante para evitar loops infinitos
    for (int i = 0; i < 100; i++) {
      if (current.isAfter(searchLimit)) break;

      if (!isInvalidDate(current)) {
        return current;
      }
      current = current.add(Duration(days: 1));
    }

    _logger.e(" ❌ findFirstValidDate: No se encontró fecha válida en 100 días");

    return null; // No se encontró fecha válida
  }

  /// Valida si una fecha es inválida para el calendario
  bool isInvalidDate(DateTime date) {
    //  Normalizar fechas a medianoche para comparación solo de fechas
    final dateOnly = DateTime(date.year, date.month, date.day);
    final minDateOnly = minDate != null
        ? DateTime(minDate!.year, minDate!.month, minDate!.day)
        : null;
    final maxDateOnly = maxDate != null
        ? DateTime(maxDate!.year, maxDate!.month, maxDate!.day)
        : null;

    // Verificar si está fuera del rango del parcial (solo fechas, sin horas)
    if (minDateOnly != null && dateOnly.isBefore(minDateOnly)) {
      if (kDebugMode) {
        print('''
❌ FECHA ANTES DE MINDATE:
 • Fecha validada: ${DateFormat('yyyy-MM-dd HH:mm:ss').format(date)}
 • Fecha normalizada: ${DateFormat('yyyy-MM-dd').format(dateOnly)}
 • minDate original: ${DateFormat('yyyy-MM-dd HH:mm:ss').format(minDate!)}
 • minDate normalizada: ${DateFormat('yyyy-MM-dd').format(minDateOnly)}
 • Diferencia en días: ${minDateOnly.difference(dateOnly).inDays}
        ''');
      }
      return true;
    }
    if (maxDateOnly != null && dateOnly.isAfter(maxDateOnly)) {
      _logger.e('''
❌ FECHA DESPUÉS DE MAXDATE:
 • Fecha validada: ${DateFormat('yyyy-MM-dd HH:mm:ss').format(date)}
 • Fecha normalizada: ${DateFormat('yyyy-MM-dd').format(dateOnly)}
 • maxDate original: ${DateFormat('yyyy-MM-dd HH:mm:ss').format(maxDate!)}
 • maxDate normalizada: ${DateFormat('yyyy-MM-dd').format(maxDateOnly)}
 • Diferencia en días: ${dateOnly.difference(maxDateOnly).inDays}
        ''');

      return true;
    }

    //  Convertir índice a ID real
    final tipoJustificacion =
        getTipoJustificacionId(tipoJustificacionSelected.value);

    // Si no se ha seleccionado tipo válido, bloquear todas las fechas
    if (tipoJustificacion == 0) {
      _logger.i('  Tipo 0 - Sin tipo seleccionado, bloqueando fecha');
      return true;
    }

    if (tipoJustificacion == 1) {
      // Tipo 1: "Por día" - bloquear fines de semana
      bool isBlocked = isWeekendBlocked(date);
      _logger.i('  Tipo 1 - Weekend blocked: $isBlocked');
      return isBlocked;
    } else if (tipoJustificacion == 2) {
      // Tipo 2: "Por materia" - solo días con horario de clase
      bool isNotClassDay = !isClassDay(date);
      if (kDebugMode) print('  Tipo 2 - Not class day: $isNotClassDay');
      return isNotClassDay;
    }

    _logger.e(
        '  Tipo desconocido ($tipoJustificacion) - Bloqueando por seguridad');
    return true; // Bloquear tipos desconocidos por seguridad
  }

  /// Verifica si la fecha está bloqueada (misma lógica que isInvalidDate)
  bool isDateBlocked(DateTime date) {
    return isInvalidDate(date);
  }

  /// Verifica si los fines de semana están bloqueados
  /// 
  /// [date] fecha a verificar
  /// Resultado: true si debe bloquearse (fin de semana no permitido)
  bool isWeekendBlocked(DateTime date) {
    // Obtener día de semana (1=Lun, 7=Dom)
    final weekday = date.weekday;

    // Verificar si es institución especial que permite sábados
    final idInstitucion = GlobalMemory.to.institution.idinstitucion;

    // REGLA: Si la institución es ID 40, permitir fines de semana
    if (idInstitucion == 40) {
      _logger.i('✅ Institución 40: Fines de semana HABILITADOS');
      return false; // No bloquear fines de semana para institución 40
    }

    // Para todas las demás instituciones, bloquear fines de semana
    final isWeekend = weekday == 6 || weekday == 7;
    
    return isWeekend;
  }

  /// Verifica si un día tiene clases para la materia seleccionada
  bool isClassDay(DateTime date) {
    if (selectedClase.value == null) {
      _logger.e('❌ isClassDay: No hay clase seleccionada');
      return false;
    }

    final clase = selectedClase.value!;
    final weekday = date.weekday; // 1=Lun, 7=Dom
    // Convertir a formato del backend: 0=Dom, 1=Lun, 2=Mar, etc.
    final numeroDiaBackend = weekday == 7 ? 0 : weekday;

    // Buscar si hay horarios para este día de la semana
    for (final horario in clase.horarios) {
      if (kDebugMode) {
        print(
            '      📝 Horario: ${horario.dia} (numeroDia: ${horario.numeroDia}) ${horario.horaInicio}-${horario.horaFin}');
      }

      if (horario.numeroDia == numeroDiaBackend) {
        if (kDebugMode) print('    ✅ isClassDay: SÍ hay clase este día');
        return true;
      }
    }
    return false;
  }

  /// Obtiene los días de horario de una clase específica
  List<int> getDiasHorario(int? idClase, int tipoJustificacion) {
    if (tipoJustificacion != 2 && tipoJustificacion != 3) return [];
    if (idClase == null) return [];

    final clase = clasesInfo.firstWhereOrNull((c) => c.id == idClase);
    if (clase == null) return [];

    return clase.horarios.map((h) => h.numeroDia).toSet().toList();
  }

  /// Maneja el cambio de tipo de justificación
  void onTipoJustificacionChanged() {
    // Limpiar fechas seleccionadas cuando cambia el tipo
    dateTextInitial.value = "";
    dateTextfinal.value = "";
    dateInitial = null;
    dateEnd = null;
    dateInitialIsSelected.value = false; //  Resetear estado reactivo

    // Si es tipo 2 (por materia), limpiar clase seleccionada
    if (getTipoJustificacionId(tipoJustificacionSelected.value) == 2) {
      selectedClase.value = null;
    }
  }

  /// Maneja el cambio de clase seleccionada
  void onClaseChanged(ClaseInfo? clase) {
    selectedClase.value = clase;

    // Limpiar fechas cuando cambia la clase
    dateTextInitial.value = "";
    dateTextfinal.value = "";
    dateInitial = null;
    dateEnd = null;
    dateInitialIsSelected.value = false; //  Resetear estado reactivo
  }

  /// Maneja el cambio de parcial seleccionado
  void onParcialChanged(ParcialInfo? parcial) {
    selectedPartial.value = parcial;
    updateDateLimits();

    // Recargar clases para el nuevo parcial
    if (parcial != null) {
      loadClases();
    }

    // Limpiar fechas y clase cuando cambia el parcial
    dateTextInitial.value = "";
    dateTextfinal.value = "";
    dateInitial = null;
    dateEnd = null;
    dateInitialIsSelected.value = false; //  Resetear estado reactivo
    selectedClase.value = null;
  }

  /// Muestra el selector de fecha inicial
  Future<void> selectInitialDate(BuildContext context) async {
    if (minDate == null || maxDate == null) {
      showSnackBar("Primero selecciona un parcial", type: TypeSnackBar.warning);
      return;
    }

    // Convertir índice a ID real y verificar validez
    final tipoJustificacion =
        getTipoJustificacionId(tipoJustificacionSelected.value);
    if (tipoJustificacion == 0) {
      showSnackBar("Primero selecciona el tipo de justificación",
          type: TypeSnackBar.warning);
      return;
    }

    if (tipoJustificacion == 2 && selectedClase.value == null) {
      showSnackBar("Primero selecciona una materia",
          type: TypeSnackBar.warning);
      return;
    }

    // Encontrar fecha inicial válida
    DateTime? validInitialDate;
    if (dateInitial != null && !isInvalidDate(dateInitial!)) {
      validInitialDate = dateInitial;
    } else {
      validInitialDate = findFirstValidDate(minDate ?? DateTime.now());
    }

    if (validInitialDate == null) {
      showSnackBar("No hay fechas válidas disponibles para justificar",
          type: TypeSnackBar.error);
      return;
    }

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: validInitialDate,
      firstDate: minDate!,
      lastDate: maxDate!,
      selectableDayPredicate: (DateTime date) {
        bool isValid = !isInvalidDate(date);
        if (kDebugMode &&
            validInitialDate != null &&
            date.year == validInitialDate.year &&
            date.month == validInitialDate.month &&
            date.day == validInitialDate.day) {}
        return isValid;
      },
      builder: (context, child) {
        return Theme(
          data: Get.theme.copyWith(
            colorScheme: Get.theme.colorScheme.copyWith(
              primary: Get.theme.colorScheme.primary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      dateInitial = picked;
      dateTextInitial.value = _formatDateDisplay(picked);

      // Si hay fecha final y es anterior a la nueva inicial, limpiarla
      if (dateEnd != null && dateEnd!.isBefore(picked)) {
        dateEnd = null;
        dateTextfinal.value = "";
      }
    }
    dateInitialIsSelected.value =
        dateInitial != null; //  Marcar como seleccionada
  }

  /// Muestra el selector de fecha final
  Future<void> selectFinalDate(BuildContext context) async {
    if (dateInitial == null) {
      showSnackBar("Primero selecciona la fecha inicial",
          type: TypeSnackBar.warning);
      return;
    }

    // La fecha final debe empezar desde el día siguiente a la inicial
    final dayAfterInitial = dateInitial!.add(Duration(days: 1));

    // Encontrar fecha inicial válida para el rango final (desde día siguiente)
    DateTime? validInitialDate;
    if (dateEnd != null &&
        !isInvalidDate(dateEnd!) &&
        !dateEnd!.isBefore(dayAfterInitial)) {
      validInitialDate = dateEnd;
    } else {
      validInitialDate = findFirstValidDate(dayAfterInitial);
    }

    if (validInitialDate == null) {
      showSnackBar(
          "No hay fechas válidas disponibles después de la fecha inicial",
          type: TypeSnackBar.error);
      return;
    }

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: validInitialDate,
      firstDate: dayAfterInitial, //  Empezar desde el día siguiente
      lastDate: maxDate!,
      selectableDayPredicate: (DateTime date) {
        return !isInvalidDate(date) &&
            !date.isBefore(
                dayAfterInitial); //  No permitir fechas anteriores al día siguiente
      },
      builder: (context, child) {
        return Theme(
          data: Get.theme.copyWith(
            colorScheme: Get.theme.colorScheme.copyWith(
              primary: Get.theme.colorScheme.primary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      dateEnd = picked;
      dateTextfinal.value = _formatDateDisplay(picked);
    }
  }

  /// Formatea la fecha para mostrar
  String _formatDateDisplay(DateTime date) {
    const months = [
      'Ene',
      'Feb',
      'Mar',
      'Abr',
      'May',
      'Jun',
      'Jul',
      'Ago',
      'Sep',
      'Oct',
      'Nov',
      'Dic'
    ];

    return "${date.day.toString().padLeft(2, '0')} ${months[date.month - 1]} ${date.year}";
  }

  /// Genera la lista de fechas seleccionadas validadas
  List<DateTime> generateSelectedDates() {
    final List<DateTime> selectedDates = [];

    if (dateInitial == null) return selectedDates;

    DateTime current = dateInitial!;
    final DateTime end = dateEnd ?? dateInitial!;

    while (!current.isAfter(end)) {
      if (!isDateBlocked(current)) {
        selectedDates.add(current);
      }
      current = current.add(const Duration(days: 1));
    }

    return selectedDates;
  }

  void pickFilesAction({FilePickerResult? result, XFile? imageCamera}) async {
    if (result != null) {
      files.addAll(result.paths.map((path) => File(path!)));
    }
    if (imageCamera != null) {
      files.add(File(imageCamera.path));
    }
  }

  void removeFile(File file) {
    files.remove(file);
  }

  /// Genera la lista de fechas seleccionadas en formato YYYY-MM-DD
  List<String> _generateSelectedDates() {
    List<String> fechasSeleccionadas = [];

    if (dateInitial != null) {
      if (moreDyas.value && dateEnd != null) {
        // Rango de fechas
        DateTime current = dateInitial!;
        while (
            current.isBefore(dateEnd!) || current.isAtSameMomentAs(dateEnd!)) {
          fechasSeleccionadas.add(DateFormat('yyyy-MM-dd').format(current));
          current = current.add(Duration(days: 1));
        }
      } else {
        // Fecha única
        fechasSeleccionadas.add(DateFormat('yyyy-MM-dd').format(dateInitial!));
      }
    }

    return fechasSeleccionadas;
  }

  Future<void> registerJustification() async {
    if (descriptionController.text.isEmpty) {
      showSnackBar("Ingrese una descripción", type: TypeSnackBar.error);
      return;
    }
    if (dateTextInitial.value.isEmpty || dateInitial == null) {
      showSnackBar("Ingrese una fecha", type: TypeSnackBar.error);
      return;
    }
    if (moreDyas.value && (dateTextfinal.value.isEmpty || dateEnd == null)) {
      showSnackBar("Ingrese la fecha final", type: TypeSnackBar.error);
      return;
    }

    await EasyLoading.show(
      dismissOnTap: false,
      status: 'Cargando...',
      maskType: EasyLoadingMaskType.black,
    );

    if (isLoading.value) return;
    isLoading.value = true;

    try {
      // Generar fechas seleccionadas
      List<String> fechasSeleccionadas = _generateSelectedDates();

      if (fechasSeleccionadas.isEmpty) {
        showSnackBar("No se pudieron generar las fechas seleccionadas",
            type: TypeSnackBar.error);
        return;
      }

      //  Generar campo "lista" usando JustificationListaBuilder
      List<JustificationListaItem> lista = JustificationListaBuilder.buildLista(
        fechasSeleccionadas: fechasSeleccionadas,
        tipoJustificacion:
            getTipoJustificacionId(tipoJustificacionSelected.value),
        clasesInfo: clasesInfo,
        //  Convertir solo cuando sea necesario para el modelo
        claseSeleccionada: selectedClase.value?.id.toString(),
      );

      if (lista.isEmpty) {
        showSnackBar(
            "No se encontraron clases válidas para las fechas seleccionadas",
            type: TypeSnackBar.error);
        return;
      }

      final idcursoparalelo =
          dashboardController.representativeSelected!.idcursoparalelo;
      final idparcial = selectedPartial.value?.id ?? 0;
      final idperiodo = dashboardController.representativeSelected!.idperiodo;
      final idmatricula =
          dashboardController.representativeSelected!.idmatricula;
      final idtipojustificacion =
          getTipoJustificacionId(tipoJustificacionSelected.value);
      final idinstitucion = GlobalMemory.to.institution.idinstitucion;
      final idPersonaEstudiante =
          dashboardController.representativeSelected!.idpersonaEstudiante;

      var response = await jp.registerJustification(
        idcursoparalelo: idcursoparalelo,
        idparcial: idparcial,
        idperiodo: idperiodo,
        idmatricula: idmatricula,
        idtipojustificacion: idtipojustificacion,
        descripcion: descriptionController.text,
        idinstitucion: idinstitucion,
        idPersonaEstudiante: idPersonaEstudiante,
        token: dashboardController.modules.token,
        lista: lista, //  Campo lista añadido con estructura compleja
        files: files.isNotEmpty ? files.toList() : null, // Enviar archivos adjuntos
      );

      if (response.ok) {
        var jController = Get.find<JustificationController>();
        await jController.fetchJustifications();
        Get.back();
        showSnackBar(response.observacion, type: TypeSnackBar.success);
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      if (kDebugMode) {
        print(e);
      }
      showSnackBar("Error al registrar la justificación",
          type: TypeSnackBar.error);
      saveError(
          action: "post",
          error: e.toString(),
          stackTrace: s.toString(),
          proceso: "registerJustification justificationRegister repre",
          token: dashboardController.modules.token);
    } finally {
      isLoading.value = false;
      await EasyLoading.dismiss();
    }
  }
}

