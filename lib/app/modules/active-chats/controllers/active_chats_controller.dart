import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/modules/representative/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/personal/personal-comunication/controllers/personal_comunication_controller.dart';
import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:elize/app/helpers/logger_profile.dart';

final logger = getLogger('ActiveChatsController');

class ActiveChatsController extends GetxController {
  // Logger para debugging

  /// Lista reactiva de comunicaciones que califican como chats activos
  /// Funciona tanto para representantes/estudiantes como para docentes
  final RxList<dynamic> activeChats = <dynamic>[].obs;

  /// Lista independiente de comunicaciones para chats activos (sin filtros)
  /// Esta lista no se ve afectada por los filtros de las vistas principales
  final RxList<dynamic> allComunicationsForChats = <dynamic>[].obs;

  // Estados de carga
  final RxBool isLoading = false.obs;
  final RxBool isRefreshing = false.obs;

  // Controllers de comunicaciones - usar getters dinámicos para evitar referencias obsoletas
  // Eliminar campos de referencia directa para prevenir punteros a controladores eliminados
  
  // Getter dinámico que siempre obtiene la instancia actual del PersonalComunicationController
  // Esto previene el problema de referenciar controladores obsoletos después de cambios de contexto
  PersonalComunicationController? get personalComunicationController {	
    if (Get.isRegistered<PersonalComunicationController>()) {
      return Get.find<PersonalComunicationController>();
    }
    return null;
  }
  
  // Getter dinámico que siempre obtiene la instancia actual del ComunicationsController
  // Esto previene el problema de referenciar controladores obsoletos después de cambios de estudiante
  ComunicationsController? get comunicationsController {
    if (Get.isRegistered<ComunicationsController>()) {
      return Get.find<ComunicationsController>();
    }
    return null;
  }

  /// Determina si el usuario actual es personal docente
  bool get isPersonalUser => GlobalMemory.to.isPersonal;
  // bool get isStudent => GlobalMemory.to.isStudent;

  @override
  void onInit() {
    super.onInit();

    // Configurar según el tipo de usuario
    if (isPersonalUser) {
      _setupPersonalUser();
    } else {
      _setupRepresentativeUser();
    }

    // Cargar chats activos al inicializar
    loadActiveChats();
  }

  /// Configura el controller para usuarios representantes/estudiantes
  /// Modificado para evitar referencias obsoletas a controladores eliminados
  void _setupRepresentativeUser() {
    // No asignar referencia directa para prevenir punteros a controladores obsoletos
    // El getter dinámico comunicationsController siempre devolverá la instancia actual
    
    // Ejecutar actualización inicial
    _updateActiveChats();
    
    // Nota: Se eliminó el listener automático para evitar referencias obsoletas
    // Las actualizaciones ahora se manejan explícitamente cuando sea necesario
    // mediante llamadas a refreshActiveChats() desde otros controladores
  }

  /// Configura el controller para usuarios docentes
  /// Modificado para evitar referencias obsoletas a controladores eliminados
  void _setupPersonalUser() {
    // No asignar referencia directa para prevenir punteros a controladores obsoletos
    // El getter dinámico personalComunicationController siempre devolverá la instancia actual
    
    if (Get.isRegistered<PersonalComunicationController>()) {

      // Ejecutar actualización inicial
      _updateActiveChats();

      // Nota: Las listas en PersonalComunicationController no son RxList
      // Las actualizaciones se manejan explícitamente mediante llamadas a refreshActiveChats()
      // cuando sea necesario desde otros controladores
    } else {
      logger.w('PersonalComunicationController no está registrado');
    }
  }

  /// Carga todos los chats activos usando endpoint independiente de filtros
  /// Funciona tanto para representantes/estudiantes como para docentes
  Future<void> loadActiveChats() async {
    try {
      isLoading.value = true;

      if (isPersonalUser) {
        // Para usuarios docentes - usar método independiente de filtros
        if (personalComunicationController != null) {
          final comunications = await personalComunicationController!
              .fetchAllComunicationsForActiveChats(isPersonal: false);
          allComunicationsForChats.value = comunications;
        }
      } else {
        // Para representantes/estudiantes - usar método independiente de filtros
        // Usar getter dinámico para obtener siempre la instancia actual del controlador
        final currentController = comunicationsController;
        if (currentController != null) {
          final comunications = await currentController
              .fetchAllComunicationsForActiveChats();
          allComunicationsForChats.value = comunications;
        }
      }

      _updateActiveChats();
    } finally {
      isLoading.value = false;
    }
  }

  /// Refresca la lista de chats activos sin aplicar filtros
  /// Funciona tanto para representantes/estudiantes como para docentes
  Future<void> refreshActiveChats() async {
    try {
      isRefreshing.value = true;

      if (isPersonalUser) {
        // Para usuarios docentes - usar método independiente de filtros
        if (personalComunicationController != null) {
          final comunications = await personalComunicationController!
              .fetchAllComunicationsForActiveChats(isPersonal: false);
          allComunicationsForChats.value = comunications;
        }
      } else {
        // Para representantes/estudiantes - usar método independiente de filtros
        // Usar getter dinámico para obtener siempre la instancia actual del controlador
        final currentController = comunicationsController;
        if (currentController != null) {
          final comunications = await currentController
              .fetchAllComunicationsForActiveChats();
          allComunicationsForChats.value = comunications;
        }
      }

      _updateActiveChats();
    } finally {
      isRefreshing.value = false;
    }
  }

  /// Actualiza la lista de chats activos basándose en las comunicaciones independientes
  /// Funciona tanto para representantes/estudiantes como para docentes
  void _updateActiveChats() {
    List<dynamic> comunicaciones = allComunicationsForChats.toList();

    if (comunicaciones.isNotEmpty) {
      Map<String, int> estadisticasFiltro = {
        'puedeResponder': 0,
        'noPuedeResponder': 0,
        'tieneVencimiento': 0,
        'sinVencimiento': 0,
        'noVencida': 0,
        'vencida': 0,
        'cumpleCondiciones': 0,
      };

      for (int i = 0; i < comunicaciones.length; i++) {
        var comm = comunicaciones[i];

        bool puedeResponder, tieneVencimiento, noVencida;
        // Extraer campos según el tipo de comunicación
        DateTime? fechaCaducidad;

        if (comm is Comunication) {
          // Para representantes/estudiantes
          puedeResponder = comm.puedeResponder;
          tieneVencimiento = comm.fechaCaducidad != null;
          fechaCaducidad = comm.fechaCaducidad;
          noVencida = !comm.estaVencida;
        } else if (comm is PersonalComunication) {
          // Para docentes
          puedeResponder = comm.enviarRespuesta ?? false;
          tieneVencimiento = comm.fechaCaducidad != null;
          // Calcular si está vencida
          fechaCaducidad = comm.fechaCaducidad;
          noVencida = fechaCaducidad?.isAfter(DateTime.now()) ?? false;
        } else {
          continue; // Tipo desconocido, saltar
        }

        bool cumpleCondiciones =
            puedeResponder && tieneVencimiento && noVencida;

        // Estadísticas
        estadisticasFiltro[puedeResponder
            ? 'puedeResponder'
            : 'noPuedeResponder'] = (estadisticasFiltro[
                puedeResponder ? 'puedeResponder' : 'noPuedeResponder']! +
            1);
        estadisticasFiltro[tieneVencimiento
            ? 'tieneVencimiento'
            : 'sinVencimiento'] = (estadisticasFiltro[
                tieneVencimiento ? 'tieneVencimiento' : 'sinVencimiento']! +
            1);
        estadisticasFiltro[noVencida ? 'noVencida' : 'vencida'] =
            (estadisticasFiltro[noVencida ? 'noVencida' : 'vencida']! + 1);
        if (cumpleCondiciones) {
          estadisticasFiltro['cumpleCondiciones'] =
              estadisticasFiltro['cumpleCondiciones']! + 1;
        }
      }
    }

    // Filtrar comunicaciones que califican como chats activos
    final chatsValidos = comunicaciones
        .where((comunicacion) => _esActiveChat(comunicacion))
        .toList();

    // Ordenar por fecha de comunicación (más recientes primero)
    chatsValidos.sort((a, b) {
      DateTime fechaA, fechaB;

      if (a is Comunication && b is Comunication) {
        fechaA = a.fechaComunicacion ?? DateTime(1970);
        fechaB = b.fechaComunicacion ?? DateTime(1970);
      } else if (a is PersonalComunication && b is PersonalComunication) {
        fechaA = a.fechaCreacion ?? DateTime(1970);
        fechaB = b.fechaCreacion ?? DateTime(1970);
      } else {
        // Tipos mixtos, ordenar por tipo primero
        if (a is Comunication) return -1;
        if (b is Comunication) return 1;
        return 0;
      }

      return fechaB.compareTo(fechaA);
    });

    activeChats.assignAll(chatsValidos);
  }

  /// Determina si una comunicación califica como chat activo
  /// Funciona tanto para Comunication (representantes) como PersonalComunication (docentes)
  bool _esActiveChat(dynamic comunicacion) {
    if (comunicacion is Comunication) {
      // Para representantes/estudiantes
      // 1. Debe poder responder
      if (!comunicacion.puedeResponder) return false;
      // 2. No debe estar vencida (si tiene fecha de caducidad)
      if (comunicacion.estaVencida) return false;
      // ✅ FIX: Permitir chats sin fecha de caducidad si pueden responder
      // Una comunicación con respuesta habilitada puede ser chat activo sin vencimiento

      return true;
    } else if (comunicacion is PersonalComunication) {
      // Para docentes
      // 1. Debe poder enviar respuesta
      if (!(comunicacion.enviarRespuesta ?? false)) return false;
      // 2. No debe estar vencida (si tiene fecha de caducidad)
      if (comunicacion.fechaCaducidad != null &&
          comunicacion.fechaCaducidad!.isBefore(DateTime.now())) {
        return false;
      }
      // ✅ FIX: Permitir chats sin fecha de caducidad si pueden responder
      // Una comunicación con respuesta habilitada puede ser chat activo sin vencimiento

      return true;
    }

    return false; // Tipo desconocido
  }

  /// Abre un chat específico usando la navegación existente
  /// Funciona tanto para Comunication como PersonalComunication
  ///
  /// LÓGICA CONDICIONAL PARA COMUNICACIONES ACTIVAS:
  /// - Si la comunicación es para un solo estudiante: abre directamente su chat
  /// - Si hay múltiples receptores: va a la vista con instancias individuales de cada estudiante
  void openChat(dynamic comunicacion) {
    try {
      if (comunicacion is Comunication) {
        // Para representantes/estudiantes - navegar al chat de comunicaciones
        Get.toNamed(Routes.comunicationChat, arguments: comunicacion);
      } else if (comunicacion is PersonalComunication) {
        Get.toNamed(Routes.personalIndividualChats, arguments: {
          'source': 'active-chats',
          'comunicacion': comunicacion,
        });
      } else {
        logger.e(
            '''❌ Tipo de comunicación no reconocido para openChat: ${comunicacion.runtimeType}''');
      }
    } catch (e, stackTrace) {
      logger.e('''❌ Error al abrir chat: $e
      Stack trace: $stackTrace''');
    }
  }

  /// Obtiene estadísticas de los chats usando datos existentes
  /// Funciona tanto para Comunication como PersonalComunication
  Map<String, int> get estadisticas {
    int total = activeChats.length;
    int conMensajes = 0;
    int sinLeer = 0;
    int enviados = 0;
    int recibidos = 0;

    for (var chat in activeChats) {
      if (chat is Comunication) {
        // Para representantes/estudiantes
        if (chat.tieneRespuestas) conMensajes++;
        if (chat.visto != true) sinLeer++;
        if (chat.isEnviado) enviados++;
        if (chat.isRecibido) recibidos++;
      } else if (chat is PersonalComunication) {
        // Para docentes
        if (chat.respuestas?.isNotEmpty ?? false) conMensajes++;
        // Para docentes, las comunicaciones enviadas siempre están "vistas"
        // Los docentes ven las respuestas de los representantes como "no leídas"
        // Esta lógica puede necesitar ajuste según los requirements específicos
        enviados++; // Los docentes envían comunicaciones
      }
    }

    return {
      'total': total,
      'conMensajes': conMensajes,
      'sinLeer': sinLeer,
      'enviados': enviados,
      'recibidos': recibidos,
    };
  }

  /// Obtiene el último mensaje de una comunicación
  /// Funciona tanto para Comunication como PersonalComunication
  String getUltimoMensaje(dynamic comunicacion) {
    if (comunicacion is Comunication) {
      // Para representantes/estudiantes
      if (!comunicacion.tieneRespuestas || comunicacion.respuestas == null) {
        return comunicacion.detalle ?? "Sin último mensaje";
      }

      final ultimaRespuesta = comunicacion.respuestas!.last;
      final comentario = ultimaRespuesta.comentario ?? "";

      // Truncar mensaje largo
      if (comentario.length > 50) {
        return "${comentario.substring(0, 50)}...";
      }
      return comentario;
    } else if (comunicacion is PersonalComunication) {
      // Para docentes
      if (comunicacion.respuestas == null || comunicacion.respuestas!.isEmpty) {
        return comunicacion.detalle ?? "Sin último mensaje";
      }

      final ultimaRespuesta = comunicacion.respuestas!.last;
      final comentario = ultimaRespuesta.comentario ?? "";

      // Truncar mensaje largo
      if (comentario.length > 50) {
        return "${comentario.substring(0, 50)}...";
      }
      return comentario;
    }

    return "Sin contenido";
  }

  /// Obtiene el tiempo restante hasta expiración
  /// Funciona tanto para Comunication como PersonalComunication
  String getTiempoRestante(dynamic comunicacion) {
    DateTime? fechaCaducidad;

    if (comunicacion is Comunication) {
      fechaCaducidad = comunicacion.fechaCaducidad;
    } else if (comunicacion is PersonalComunication) {
      fechaCaducidad = comunicacion.fechaCaducidad;
    }

    if (fechaCaducidad == null) return "Sin límite";

    final ahora = DateTime.now();
    final diferencia = fechaCaducidad.difference(ahora);

    if (diferencia.isNegative) return "Expirado";

    if (diferencia.inDays > 0) {
      return "${diferencia.inDays} días restantes";
    } else if (diferencia.inHours > 0) {
      return "${diferencia.inHours} horas restantes";
    } else {
      return "${diferencia.inMinutes} minutos restantes";
    }
  }

  /// Obtiene el color del avatar basado en el tipo de comunicación
  /// Funciona tanto para Comunication como PersonalComunication
  Color getAvatarColor(dynamic comunicacion) {
    String? tipo;

    if (comunicacion is Comunication) {
      tipo = comunicacion.tipo;
    } else if (comunicacion is PersonalComunication) {
      tipo = comunicacion.tipoComunicacion;
    }

    switch (tipo?.toUpperCase()) {
      case 'DISCIPLINARIO':
        return Colors.red.shade300;
      case 'ACADÉMICO':
        return Colors.blue.shade300;
      case 'ADMINISTRATIVO':
        return Colors.green.shade300;
      case 'URGENTE':
        return Colors.orange.shade300;
      default:
        return Colors.grey.shade300;
    }
  }

  /// Obtiene el ícono del chat basado en el tipo
  /// Funciona tanto para Comunication como PersonalComunication
  IconData getChatIcon(dynamic comunicacion) {
    String? tipo;

    if (comunicacion is Comunication) {
      tipo = comunicacion.tipo;
    } else if (comunicacion is PersonalComunication) {
      tipo = comunicacion.tipoComunicacion;
    }

    switch (tipo?.toUpperCase()) {
      case 'DISCIPLINARIO':
        return Icons.warning_amber_rounded;
      case 'ACADÉMICO':
        return Icons.school_rounded;
      case 'ADMINISTRATIVO':
        return Icons.admin_panel_settings_rounded;
      case 'URGENTE':
        return Icons.priority_high_rounded;
      default:
        return Icons.chat_bubble_outline_rounded;
    }
  }
}
