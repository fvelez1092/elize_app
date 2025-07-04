import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/data/models/global/receptors_comunication_response_model.dart';
import 'package:elize/app/modules/widgets/alerts.dart';
import 'package:elize/app/routes/app_pages.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

/// Modelo temporal para chats activos
class ActiveChat {
  final int id;
  final String participantName;
  final String? participantRole;
  final String lastMessage;
  final DateTime lastMessageTime;
  final String? participantAvatar;
  final bool isUnread;
  final int? studentId; // Para contexto representante-estudiante
  final int? communicationId; // ID de la comunicación asociada

  ActiveChat({
    required this.id,
    required this.participantName,
    this.participantRole,
    required this.lastMessage,
    required this.lastMessageTime,
    this.participantAvatar,
    this.isUnread = false,
    this.studentId,
    this.communicationId,
  });

  /// Formatea el tiempo del último mensaje
  String get formattedTime {
    final now = DateTime.now();
    final difference = now.difference(lastMessageTime);

    if (difference.inDays > 0) {
      return '${difference.inDays}d';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m';
    } else {
      return 'Ahora';
    }
  }

  /// Trunca el último mensaje a los caracteres especificados
  String getTruncatedMessage(int maxLength) {
    if (lastMessage.length <= maxLength) return lastMessage;
    return '${lastMessage.substring(0, maxLength)}...';
  }
}

/// Controlador para la lista de chats activos P2P
class ChatListController extends GetxController {
  // Estado de carga
  final isLoading = false.obs;

  // Lista de chats activos (temporal - en fase posterior se conectará con API)
  final activeChats = <ActiveChat>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadActiveChats();
  }

  /// Carga los chats activos (implementación temporal)
  Future<void> _loadActiveChats() async {
    try {
      isLoading.value = true;

      // Simular delay de carga
      await Future.delayed(const Duration(milliseconds: 500));

      // TODO: En fases posteriores, reemplazar con llamada real a API
      _loadMockChats();
    } catch (e, s) {
      if (kDebugMode) {
        print('Error al cargar chats: $e');
        print('StackTrace: $s');
      }
      showSnackBar('Error al cargar chats', type: TypeSnackBar.error);
    } finally {
      isLoading.value = false;
    }
  }

  /// Carga chats de ejemplo (temporal)
  void _loadMockChats() {
    if (GlobalMemory.to.isPersonal) {
      // Chats de ejemplo para personal (docente)
      activeChats.addAll([
        ActiveChat(
          id: 1,
          participantName: 'María González',
          participantRole: 'Representante de Juan González',
          lastMessage: 'Gracias por la información sobr...',
          lastMessageTime: DateTime.now().subtract(const Duration(minutes: 15)),
          isUnread: true,
          studentId: 101,
        ),
        ActiveChat(
          id: 2,
          participantName: 'Carlos Pérez',
          participantRole: 'Representante de Ana Pérez',
          lastMessage: 'Buenos días, quisiera consultar...',
          lastMessageTime: DateTime.now().subtract(const Duration(hours: 2)),
          isUnread: false,
          studentId: 102,
        ),
      ]);
    } else {
      // Chats de ejemplo para representante
      activeChats.addAll([
        ActiveChat(
          id: 3,
          participantName: 'Prof. Luis Ramírez',
          participantRole: 'Docente de Matemáticas',
          lastMessage:
              'El estudiante ha mostrado mejoras en los últimos exámenes',
          lastMessageTime: DateTime.now().subtract(const Duration(minutes: 30)),
          isUnread: true,
        ),
        ActiveChat(
          id: 4,
          participantName: 'Prof. Elena Vargas',
          participantRole: 'Docente de Ciencias - Tutora',
          lastMessage: 'Perfecto, estaremos en contacto',
          lastMessageTime: DateTime.now().subtract(const Duration(days: 1)),
          isUnread: false,
        ),
      ]);
    }
  }

  /// Abre un chat específico
  void openChat(ActiveChat chat) {
    // TODO: Implementar navegación al chat específico en fases posteriores
    showSnackBar(
      'Abriendo chat con ${chat.participantName}',
      type: TypeSnackBar.info,
    );

    // Marcar como leído si no lo estaba
    if (chat.isUnread) {
      final index = activeChats.indexWhere((c) => c.id == chat.id);
      if (index != -1) {
        activeChats[index] = ActiveChat(
          id: chat.id,
          participantName: chat.participantName,
          participantRole: chat.participantRole,
          lastMessage: chat.lastMessage,
          lastMessageTime: chat.lastMessageTime,
          participantAvatar: chat.participantAvatar,
          isUnread: false,
          studentId: chat.studentId,
          communicationId: chat.communicationId,
        );
      }
    }
  }

  /// Inicia un nuevo chat navegando a la selección de destinatarios
  void startNewChat() async {
    try {
      if (kDebugMode) {
        print('🚀 Iniciando nuevo chat...');
      }

      // TODO: En implementación real, cargar usuarios disponibles desde API
      // Por ahora usamos datos mock para demostrar la funcionalidad
      final mockUsers = _createMockUsers();

      if (kDebugMode) {
        print('📋 Usuarios mock creados: ${mockUsers.length}');
        print('🎯 Navegando a: ${Routes.chatRecipientSelection}');
      }

      final selectedUsers = await Get.toNamed(
        Routes.chatRecipientSelection,
        arguments: {
          'users': mockUsers,
          'title': 'Nuevo Chat',
          'searchMultiple': true,
        },
      );

      if (kDebugMode) {
        print('✅ Resultado de selección: $selectedUsers');
      }

      if (selectedUsers != null && selectedUsers is List<Repector>) {
        _createChatWithUsers(selectedUsers);
      }
    } catch (e) {
      if (kDebugMode) {
        print('❌ Error al iniciar nuevo chat: $e');
      }
      showSnackBar(
        'Error al cargar destinatarios',
        type: TypeSnackBar.error,
      );
    }
  }

  /// Crea usuarios mock para la demo (temporal)
  RxList<Repector> _createMockUsers() {
    if (GlobalMemory.to.isPersonal) {
      // Personal puede chatear con estudiantes y representantes
      return [
        Repector(
          nombre: 'María González',
          cargo: 'Representante',
          cursoParalelo: 'Juan González - 5to A',
          idPersona: 201,
          selected: false.obs,
        ),
        Repector(
          nombre: 'Carlos Pérez',
          cargo: 'Representante',
          cursoParalelo: 'Ana Pérez - 3ro B',
          idPersona: 202,
          selected: false.obs,
        ),
        Repector(
          nombre: 'Ana López',
          cargo: 'Estudiante',
          cursoParalelo: '6to A',
          idPersona: 203,
          selected: false.obs,
        ),
      ].obs;
    } else {
      // Representantes pueden chatear con personal
      return [
        Repector(
          nombre: 'Prof. Luis Ramírez',
          cargo: 'Docente de Matemáticas',
          cursoParalelo: '5to A',
          idPersona: 301,
          selected: false.obs,
        ),
        Repector(
          nombre: 'Prof. Elena Torres',
          cargo: 'Docente de Lengua',
          cursoParalelo: '5to A',
          idPersona: 302,
          selected: false.obs,
        ),
        Repector(
          nombre: 'Dra. Carmen Silva',
          cargo: 'Coordinadora Académica',
          cursoParalelo: 'Primaria',
          idPersona: 303,
          selected: false.obs,
        ),
      ].obs;
    }
  }

  /// Crea chats con los usuarios seleccionados
  void _createChatWithUsers(List<Repector> users) {
    for (final user in users) {
      final newChat = ActiveChat(
        id: DateTime.now().millisecondsSinceEpoch + user.idPersona!,
        participantName: user.nombre ?? 'Usuario desconocido',
        participantRole: user.cargo,
        lastMessage: 'Chat iniciado',
        lastMessageTime: DateTime.now(),
        isUnread: false,
        studentId: user.idPersona,
      );

      activeChats.insert(0, newChat);
    }

    showSnackBar(
      'Chat${users.length > 1 ? 's' : ''} creado${users.length > 1 ? 's' : ''} exitosamente',
      type: TypeSnackBar.success,
    );
  }

  /// Refresca la lista de chats
  Future<void> refreshChats() async {
    await _loadActiveChats();
  }

  /// Elimina un chat
  void deleteChat(ActiveChat chat) {
    activeChats.removeWhere((c) => c.id == chat.id);
    showSnackBar(
      'Chat eliminado',
      type: TypeSnackBar.info,
    );
  }
}
