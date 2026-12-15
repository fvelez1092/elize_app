import 'dart:async';

import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/global/justifications_response_model.dart';
import 'package:elize/app/helper.dart';
import 'package:elize/app/data/providers/representative/justification_provider.dart';
import 'package:elize/app/helpers/api_constants.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/modules/widgets/file_html_widget.dart';
import 'package:elize/app/modules/widgets/modal_botton_personal.dart';
import 'package:elize/app/services/connecction_subscription_controller.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:elize/app/helpers/logger_profile.dart';
import 'package:intl/intl.dart';

final logger = getLogger('JustificationController');

class JustificationController extends GetxController {
  JustificationProvider jp;

  final justifications = [].obs;
  final searchController2 = TextEditingController();
  final isLoading = false.obs;
  final isLoadingPartials = false.obs;

  // Variables para manejar parciales
  final partials = <ParcialInfo>[].obs;
  final idPartialSelected = "-1".obs;
  final hasErrorPartials = false.obs;
  late ParcialInfo partialSelected;

  // Agregar variable para almacenar las clases disponibles
  final clasesInfo = <ClaseInfo>[].obs;

  // Variable para manejar expansiones de justificaciones
  final expandedJustifications = <int, bool>{}.obs;

  /// Conversores para compatibilidad con ParcialSelectorWidget
  ParcialInfo? get selectedPartialForWidget {
    if (partials.isEmpty || idPartialSelected.value == "-1") return null;
    try {
      return partials
          .firstWhere((p) => p.id.toString() == idPartialSelected.value);
    } catch (e) {
      return null;
    }
  }

  /// Maneja cambio de parcial desde el widget unificado
  Future<void> onPartialChangedFromWidget(ParcialInfo? parcial) async {
    if (parcial != null) {
      await onChangePartial(parcial.id.toString());
    }
  }

  JustificationController({required this.jp});

  @override
  void onInit() async {
    // Iniciar con loading activo para mostrar skeleton desde el inicio
    isLoading.value = true;
    isLoadingPartials.value = true;

    // Cargar parciales primero, luego justificaciones
    await fetchPartials();
    super.onInit();
  }

  final int idPersonaEstudiante =
      dashboardController.representativeSelected!.idpersonaEstudiante;
  final int idPeriodo = dashboardController.representativeSelected!.idperiodo;
  final int idCursoParalelo =
      dashboardController.representativeSelected!.idcursoparalelo;
  final int idMatricula =
      dashboardController.representativeSelected!.idmatricula;
  final String token = dashboardController.modules.token;

  Future<void> fetchJustifications({bool isFirst = false}) async {
    if (!isFirst) {
      final conecction = ConnectionSubscriptionController.to.status.value;
      if (conecction == ConnecctionStatus.offline) {
        showSnackBar('¡No tienes conexión a internet!',
            type: TypeSnackBar.warning);
        return;
      }
    }

    try {
      isLoading.value = true;

      var response = await jp.getJustifications(
        idPeriodo: idPeriodo,
        idCursoParalelo: idCursoParalelo,
        idParcial: idPartialSelected.value != "-1"
            ? int.parse(idPartialSelected.value)
            : 0,
        idMatricula: idMatricula,
        idPersonaEstudiante: idPersonaEstudiante,
        token: token,
      );

      if (response.ok) {
        justifications.value = response.datos ?? [];
        // Almacenar las clases disponibles para reutilizar en registro
        clasesInfo.value = response.clasesInfo ?? [];
      } else {
        if (response.exit == true && GlobalMemory.to.isLogout == false) {
          logout(text: response.observacion);
        } else {
          showSnackBar(response.observacion, type: TypeSnackBar.warning);
        }
      }
    } catch (e, s) {
      if (kDebugMode) {
        logger.e('''Error al cargar justificaciones: $e
        StackTrace: $s''');
      }

      showSnackBar(unexpectedError, type: TypeSnackBar.error);
      // saveError(
      // action: "get",
      // error: e.toString(),
      // stackTrace: s.toString(),
      // proceso: "fetchJustifications justification repre",
      // token: dashboardController.modules.token);
    }
    isLoading.value = false;
  }

  /// Obtiene los parciales disponibles y filtra los que no tienen idParametroCalificacion
  Future<void> fetchPartials() async {
    final conecction = ConnectionSubscriptionController.to.status.value;
    if (conecction == ConnecctionStatus.offline) {
      showSnackBar('¡No tienes conexión a internet!',
          type: TypeSnackBar.warning);
      return;
    }

    try {
      isLoadingPartials.value = true;
      hasErrorPartials.value = false;

      var parcialesResponse = await jp.getParciales(
          idCursoParalelo: idCursoParalelo,
          idMatricula: idMatricula,
          idPeriodo: idPeriodo,
          idPersonaEstudiante: idPersonaEstudiante,
          token: token);

      if (!parcialesResponse.ok) {
        if (parcialesResponse.exit == true &&
            GlobalMemory.to.isLogout == false) {
          logout(text: parcialesResponse.observacion);
        }
        showSnackBar(parcialesResponse.observacion, type: TypeSnackBar.warning);
        hasErrorPartials.value = true;
        return;
      }

      if (parcialesResponse.datos.isEmpty) {
        showSnackBar("No hay parciales disponibles",
            type: TypeSnackBar.warning);
        hasErrorPartials.value = true;
        return;
      }

      // Elimina los parciales de evaluación y supletorios
      partials.value = parcialesResponse.datos
          .where((parcial) => !parcial.evaluacion && !parcial.supletorio)
          .toList();

      final ParcialInfo? parcialEnCurso = partials.firstWhereOrNull(
          (element) => element.enCurso && element.estadoParcial == "ABIERTO");

      if (parcialEnCurso != null) {
        partialSelected = parcialEnCurso;
        idPartialSelected.value = partialSelected.id.toString();
      } else if (partials.isNotEmpty) {
        partialSelected = partials.first;
        idPartialSelected.value = partialSelected.id.toString();
      }

      if (idPartialSelected.value != "-1") {
        await fetchJustifications(isFirst: true);
      }
    } catch (e, s) {
      logger.e('''
      ERROR en fetchPartials:
      Mensaje: $e
      Stack: $s
      ''');

      hasErrorPartials.value = true;
      showSnackBar("Error al cargar parciales", type: TypeSnackBar.error);
      saveError(
        action: "get",
        error: e.toString(),
        stackTrace: s.toString(),
        proceso: "fetchPartials justification repre",
        token: dashboardController.modules.token,
      );
    }

    isLoadingPartials.value = false;
  }

  /// Cambia el parcial seleccionado y recarga las justificaciones
  ///
  /// [value] identificador del parcial a seleccionar
  /// Resultado: actualiza justificaciones según el parcial seleccionado
  Future<void> onChangePartial(String? value) async {
    try {
      if (value != null && value != idPartialSelected.value) {
        partialSelected =
            partials.firstWhere((element) => element.id == int.parse(value));
        idPartialSelected.value = value;
        await fetchJustifications();
      }
    } catch (e, st) {
      logger.e('''
      ERROR en onChangePartial:
      Mensaje: $e
      Stack: $st
      ''');
    }
  }

  /// Alterna la expansión de una justificación específica
  ///
  /// [justificationId] ID de la justificación a expandir/contraer
  /// Resultado: actualiza el estado de expansión en expandedJustifications
  void toggleJustificationExpansion(int justificationId) {
    try {
      final currentState = expandedJustifications[justificationId] ?? false;
      expandedJustifications[justificationId] = !currentState;
    } catch (e, st) {
      logger.e('''
ERROR en toggleJustificationExpansion:
Mensaje: $e
Stack: $st
      ''');
    }
  }

  /// Verifica si una justificación está expandida
  ///
  /// [justificationId] ID de la justificación
  /// Resultado: true si está expandida, false si no
  bool isJustificationExpanded(int justificationId) {
    return expandedJustifications[justificationId] ?? false;
  }

  /// Muestra el modal bottom sheet con los detalles de la justificación
  ///
  /// [justification] Justificación a mostrar en el modal
  /// Resultado: abre modal con detalles completos
  void showJustificationDetails(Justification justification) {
    try {
      Get.bottomSheet(
        _buildJustificationDetailsModal(justification),
        isScrollControlled: true,
        backgroundColor: Get.theme.colorScheme.surface,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
      );
    } catch (e, st) {
      logger.e('''
ERROR en showJustificationDetails:
Mensaje: $e
Stack: $st
      ''');
    }
  }

  /// Construye el widget del modal con los detalles de la justificación
  Widget _buildJustificationDetailsModal(Justification justification) {
    return SafeArea(
      child: Container(
        height: Get.height * 0.85,
        padding: const EdgeInsets.only(top: 10),
        decoration: BoxDecoration(
          color: Get.theme.colorScheme.surface,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          children: [
            // Header del modal (reutilizando topModal)
            ...topModal(
              title: "Detalles de Justificación",
              subtitle:
                  _formatearFechaCompleta(justification.fechaJustificacion),
              centerTitleHeight: true,
            ),

            const SizedBox(height: 15),

            // Contenido scrolleable
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Información general
                    _buildGeneralInfo(justification),

                    const SizedBox(height: 20),

                    // Título de clases justificadas
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 16),
                      decoration: BoxDecoration(
                        color: Get.theme.primaryColor. withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.school,
                            color: Get.theme.primaryColor,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "Clases Justificadas",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Get.theme.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Lista de materias justificadas
                    ...justification.clases
                        .map((clase) => _buildClaseCard(clase, justification.urlStorage)),

                    // Sección de archivos adjuntos
                    if (justification.urlStorage != null &&
                        justification.urlStorage!.isNotEmpty)
                      _buildAttachmentsSection(justification),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Formatea la fecha completa (ej: "Viernes, 5 de septiembre de 2025")
  String _formatearFechaCompleta(DateTime fecha) {
    try {
      final format = DateFormat('EEEE, d \'de\' MMMM \'de\' yyyy', 'es');
      final fechaFormateada = format.format(fecha);
      return fechaFormateada.isEmpty
          ? DateFormat('dd/MM/yyyy').format(fecha)
          : fechaFormateada[0].toUpperCase() + fechaFormateada.substring(1);
    } catch (e) {
      // Fallback si hay problemas con la localización
      return DateFormat('dd/MM/yyyy').format(fecha);
    }
  }

  /// Construye la información general de la justificación
  Widget _buildGeneralInfo(Justification justification) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey. withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Curso
          Row(
            children: [
              Icon(
                Icons.school,
                size: 18,
                color: Get.theme.primaryColor,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  "Curso: ${justification.estudiante.cursoParalelo}",
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Estudiante
          Row(
            children: [
              Icon(
                Icons.person,
                size: 18,
                color: Get.theme.primaryColor,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  "Estudiante: ${justification.estudiante.estudiante}",
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Parcial
          Row(
            children: [
              Icon(
                Icons.calendar_view_week,
                size: 18,
                color: Get.theme.primaryColor,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  "Parcial: ${justification.parcial}",
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          if (justification.urlStorage != null &&
              justification.urlStorage!.isNotEmpty) ...[
            const SizedBox(height: 12),
            // Archivos adjuntos
            Row(
              children: [
                Icon(
                  Icons.attach_file,
                  size: 18,
                  color: Get.theme.primaryColor,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "Archivos: Adjuntos disponibles",
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.blue[700]),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  /// Construye una card para cada clase justificada
  Widget _buildClaseCard(Clase clase, String? urlStorage) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey. withValues(alpha: 0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey. withValues(alpha: 0.1),
            spreadRadius: 1,
            blurRadius: 3,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Nombre de la materia
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              decoration: BoxDecoration(
                color: Get.theme.primaryColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                clase.nombreClase,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Descripción
            if (clase.descripcion.isNotEmpty) ...[
              Text(
                "Descripción:",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Get.theme.primaryColor,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                clase.descripcion,
                style: const TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 12),
            ],

            // Horarios
            Text(
              "Horarios:",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Get.theme.primaryColor,
              ),
            ),
            const SizedBox(height: 8),

            // Lista de horarios
            ...clase.horas.map((hora) => _buildHorarioRow(hora)),

            const SizedBox(height: 12),

            // Fecha de creación
            Row(
              children: [
                Icon(
                  Icons.access_time,
                  size: 16,
                  color: Colors.grey[600],
                ),
                const SizedBox(width: 4),
                Text(
                  "Creado: ${_formatearFechaCreacion(clase.creado)}",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),

            // Sección de archivos por clase
            if (clase.archivos!.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(
                "Archivos adjuntos:",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Get.theme.primaryColor,
                ),
              ),
              const SizedBox(height: 8),
              ...clase.archivos!.map((archivo) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: FileHtmlWidget(
                  name: archivo.nombre,
                  //urlFile: urlStorage != null ? "$urlStorage${archivo.path}" : archivo.path,
                  urlFile: archivo.path, // Solo usar path, FileHtmlWidget construye la URL completa
                  margin: const EdgeInsets.all(0),
                  isDark: Get.isDarkMode,
                ),
              )),
            ],
          ],
        ),
      ),
    );
  }

  /// Construye una fila para cada horario
  Widget _buildHorarioRow(Hora hora) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Colors.grey. withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // Número de hora
          Container(
            width: 70,
            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
            decoration: BoxDecoration(
              color: Get.theme.primaryColor. withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              "Hora ${hora.ordenHora}",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Get.theme.primaryColor,
              ),
              textAlign: TextAlign.center,
            ),
          ),

          const SizedBox(width: 12),

          // Rango horario
          Expanded(
            child: Text(
              "${hora.horaInicio} - ${hora.horaFin}",
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          const SizedBox(width: 8),

          // Estado
          Container(
            padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
            decoration: BoxDecoration(
              color: _getEstadoColor(hora.estadoJustificacionNombre),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              hora.estadoJustificacionNombre,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Obtiene el color según el estado de la justificación
  Color _getEstadoColor(String estado) {
    switch (estado.toLowerCase()) {
      case 'pendiente':
        return Colors.orange;
      case 'aprobado':
      case 'aprobada':
        return Colors.green;
      case 'rechazado':
      case 'rechazada':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  /// Formatea la fecha de creación
  String _formatearFechaCreacion(String fechaCreado) {
    try {
      // Intentar parsear la fecha del servidor
      final fecha = DateTime.parse(fechaCreado);
      return DateFormat('dd/MM/yyyy HH:mm').format(fecha);
    } catch (e) {
      // Si no se puede parsear, devolver tal como viene
      return fechaCreado;
    }
  }

  /// Construye la sección de archivos adjuntos
  ///
  /// [justification] Justificación con archivos adjuntos
  /// Resultado: Widget con lista de archivos para descargar/ver
  Widget _buildAttachmentsSection(Justification justification) {
    // Construir URL completa para el archivo adjunto
    String fileUrl = justification.urlStorage!;

    // Si no empieza con http, agregar la base URL
    if (!fileUrl.startsWith('http')) {
      fileUrl = '${ApiConfig.filesUrl}/$fileUrl';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),

        // Título de archivos adjuntos
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.blue. withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(
                Icons.attach_file,
                color: Colors.blue[700],
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                "Archivos Adjuntos",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[700],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // Archivo adjunto
        FileHtmlWidget(
          name: _getAttachmentName(justification.urlStorage!),
          urlFile: fileUrl, // Usar la URL completa construidaurlStorage != null ? "$urlStorage${archivo.path}" : archivo.path,
          
          margin: const EdgeInsets.only(bottom: 10),
          isDark: true,
        ),
      ],
    );
  }

  /// Extrae el nombre del archivo de la URL de storage
  ///
  /// [urlStorage] URL completa del archivo
  /// Resultado: nombre del archivo o texto genérico
  String _getAttachmentName(String urlStorage) {
    try {
      // Intentar extraer el nombre del archivo de la URL
      final uri = Uri.parse(urlStorage);
      final segments = uri.pathSegments;

      if (segments.isNotEmpty) {
        final fileName = segments.last;
        // Si tiene extensión, devolver el nombre completo
        if (fileName.contains('.')) {
          return fileName;
        }
      }

      // Fallback a nombre genérico
      return 'Archivo adjunto';
    } catch (e) {
      // Si hay error parseando la URL, usar nombre genérico
      return 'Archivo adjunto';
    }
  }
}
