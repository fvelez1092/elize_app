import 'package:elize/app/data/models/representative/comunication/representative_comunication_response_model.dart';
import 'package:elize/app/data/models/personal/comunication/personal_comunication_response_model.dart';
import 'package:elize/app/modules/representative/comunications/controllers/comunications_controller.dart';
import 'package:elize/app/modules/personal/personal-comunication/controllers/personal_comunication_controller.dart';
import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ActiveChatsController extends GetxController {
  /// Lista reactiva de comunicaciones que califican como chats activos
  /// Funciona tanto para representantes/estudiantes como para docentes
  final RxList<dynamic> activeChats = <dynamic>[].obs;

  /// Lista independiente de comunicaciones para chats activos (sin filtros)
  /// Esta lista no se ve afectada por los filtros de las vistas principales
  final RxList<dynamic> allComunicationsForChats = <dynamic>[].obs;

  // Estados de carga
  final RxBool isLoading = false.obs;
  final RxBool isRefreshing = false.obs;

  // Controllers de comunicaciones (pueden ser nulos según el tipo de usuario)
  ComunicationsController? comunicationsController;
  PersonalComunicationController? personalComunicationController;

  /// Determina si el usuario actual es personal docente
  bool get isPersonalUser => GlobalMemory.to.isPersonal;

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
  void _setupRepresentativeUser() {
    if (Get.isRegistered<ComunicationsController>()) {
      comunicationsController = Get.find<ComunicationsController>();

      // Escuchar cambios en las comunicaciones
      ever(comunicationsController!.allComunications, (_) {
        _updateActiveChats();
      });
    }
  }

  /// Configura el controller para usuarios docentes
  void _setupPersonalUser() {
    if (Get.isRegistered<PersonalComunicationController>()) {
      personalComunicationController =
          Get.find<PersonalComunicationController>();

      // TODO: Implementar listener para cambios en comunicaciones de personal
      // Nota: PersonalComunicationController no tiene una lista reactiva similar a allComunications
      // Se necesitaría modificar ese controller para agregar reactividad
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
        if (comunicationsController != null) {
          final comunications = await comunicationsController!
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
        if (comunicationsController != null) {
          final comunications = await comunicationsController!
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

    if (isPersonalUser) {
      print(
          '🔥 [CHATS ACTIVOS - DOCENTE] FILTRADO DE COMUNICACIONES (SIN FILTROS):');
    } else {
      print(
          '🔥 [CHATS ACTIVOS - REPRESENTANTE] FILTRADO DE COMUNICACIONES (SIN FILTROS):');
    }

    print('   📊 Total comunicaciones disponibles: ${comunicaciones.length}');

    if (comunicaciones.isNotEmpty) {
      print('   📋 ANÁLISIS DE COMUNICACIONES:');
      Map<String, int> estadisticasFiltro = {
        'puedeResponder': 0,
        'noPuedeResponder': 0,
        'tieneVencimiento': 0,
        'sinVencimiento': 0,
        'noVencida': 0,
        'vencida': 0,
        'cumpleCondiciones': 0,
      };

      List<String> muestras = [];

      for (int i = 0; i < comunicaciones.length; i++) {
        var comm = comunicaciones[i];

        bool puedeResponder, tieneVencimiento, noVencida;
        String? asunto;
        DateTime? fechaCaducidad;

        // Extraer campos según el tipo de comunicación
        if (comm is Comunication) {
          // Para representantes/estudiantes
          puedeResponder = comm.puedeResponder;
          tieneVencimiento = comm.fechaCaducidad != null;
          noVencida = !comm.estaVencida;
          asunto = comm.asunto;
          fechaCaducidad = comm.fechaCaducidad;
        } else if (comm is PersonalComunication) {
          // Para docentes
          puedeResponder = comm.enviarRespuesta ?? false;
          tieneVencimiento = comm.fechaCaducidad != null;
          // Calcular si está vencida
          noVencida = comm.fechaCaducidad?.isAfter(DateTime.now()) ?? false;
          asunto = comm.asunto;
          fechaCaducidad = comm.fechaCaducidad;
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

        // Muestras (primeras 3 comunicaciones)
        if (i < 3) {
          String tipoUsuario = comm is Comunication ? 'REP' : 'DOC';
          muestras.add(
              '      📌 ${i + 1}. [$tipoUsuario] "${asunto ?? 'Sin asunto'}"'
              '\n         ✅ Puede responder: $puedeResponder'
              '\n         📅 Tiene vencimiento: $tieneVencimiento ($fechaCaducidad)'
              '\n         ⏰ No vencida: $noVencida'
              '\n         🎯 VÁLIDO PARA CHAT: $cumpleCondiciones');
        }
      }

      print('   📊 ESTADÍSTICAS DE FILTRADO:');
      estadisticasFiltro.forEach((key, value) {
        print('      - $key: $value');
      });

      print('   📋 MUESTRA DE COMUNICACIONES (primeras 3):');
      for (String muestra in muestras) {
        print(muestra);
      }
    }

    // Filtrar comunicaciones que califican como chats activos
    final chatsValidos = comunicaciones
        .where((comunicacion) => _esActiveChat(comunicacion))
        .toList();

    print('   🎯 RESULTADO FINAL:');
    print('      ✅ Chats activos válidos: ${chatsValidos.length}');

    if (chatsValidos.isNotEmpty) {
      List<String> ids = chatsValidos.map((c) {
        if (c is Comunication) return c.id?.toString() ?? 'N/A';
        if (c is PersonalComunication) {
          return c.idEncabezado?.toString() ?? 'N/A';
        }
        return 'Unknown';
      }).toList();
      print('      📋 IDs de chats activos: ${ids.join(', ')}');
    }
    print(
        '═══════════════════════════════════════════════════════════════════');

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
      // 2. No debe estar vencida
      if (comunicacion.estaVencida) return false;
      // 3. Debe tener fecha de caducidad
      if (comunicacion.fechaCaducidad == null) return false;

      return true;
    } else if (comunicacion is PersonalComunication) {
      // Para docentes
      // 1. Debe poder enviar respuesta
      if (!(comunicacion.enviarRespuesta ?? false)) return false;
      // 2. No debe estar vencida
      if (comunicacion.fechaCaducidad != null &&
          comunicacion.fechaCaducidad!.isBefore(DateTime.now())) {
        return false;
      }
      // 3. Debe tener fecha de caducidad
      if (comunicacion.fechaCaducidad == null) return false;

      return true;
    }

    return false; // Tipo desconocido
  }

  /// Abre un chat específico usando la navegación existente
  /// Funciona tanto para Comunication como PersonalComunication
  void openChat(dynamic comunicacion) {
    if (comunicacion is Comunication) {
      // Para representantes/estudiantes - navegar al chat de comunicaciones
      Get.toNamed(Routes.comunicationChat, arguments: comunicacion);
    } else if (comunicacion is PersonalComunication) {
      // Para docentes - navegar al chat de comunicaciones personales
      Get.toNamed(Routes.personalComunicationChat, arguments: comunicacion);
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
        return comunicacion.detalle ?? "Sin contenido";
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
        return comunicacion.detalle ?? "Sin contenido";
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
