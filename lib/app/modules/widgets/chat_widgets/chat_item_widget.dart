import 'package:elize/app/modules/global/chat-list/controllers/chat_list_controller.dart';
import 'package:elize/app/modules/widgets/item_splash_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Widget reutilizable para mostrar una tarjeta de chat activo
///
/// Características:
/// - Borde naranja delgado cuando hay mensajes no leídos (configurable)
/// - Avatar con iniciales o imagen
/// - Información del participante (nombre, rol)
/// - Último mensaje con timestamp
/// - Indicador visual de mensajes no leídos
/// - Diseño responsivo según altura de pantalla
class ChatItemWidget extends StatelessWidget {
  final ActiveChat chat;
  final VoidCallback onTap;

  /// Si es false, desactiva el borde naranja para mensajes no leídos
  /// Mantiene la funcionalidad disponible para uso futuro
  final bool showUnreadBorder;

  const ChatItemWidget({
    super.key,
    required this.chat,
    required this.onTap,
    this.showUnreadBorder = false, // ✅ Por defecto DESACTIVADO
  });

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return ItemSplashWidget(
      onTap: onTap,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
          color: Get.theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          // ✅ Borde naranja controlable - solo cuando showUnreadBorder es true
          border: (chat.isUnread && showUnreadBorder)
              ? Border.all(
                  color: Colors.orange,
                  width: 1.5,
                )
              : Border.all(
                  color: Get.theme.colorScheme.outline. withValues(alpha: 0.2),
                  width: 1,
                ),
          // Sombra sutil
          boxShadow: [
            BoxShadow(
              color: Colors.black. withValues(alpha: 0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar del participante
            _buildAvatar(),

            const SizedBox(width: 12),

            // Contenido del chat
            Expanded(
              child: _buildChatContent(),
            ),
          ],
        ),
      ),
    );
  }

  /// Construye el avatar del participante
  Widget _buildAvatar() {
    return Container(
      width: Get.height < 700 ? 48 : 52,
      height: Get.height < 700 ? 48 : 52,
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.primary. withValues(alpha: 0.1),
        shape: BoxShape.circle,
        // ✅ Borde del avatar controlable - solo cuando showUnreadBorder es true
        border: (chat.isUnread && showUnreadBorder)
            ? Border.all(
                color: Colors.orange,
                width: 2,
              )
            : Border.all(
                color: Get.theme.colorScheme.outline. withValues(alpha: 0.3),
                width: 1,
              ),
      ),
      child: chat.participantAvatar != null
          ? ClipOval(
              child: Image.network(
                chat.participantAvatar!,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    _buildDefaultAvatar(),
              ),
            )
          : _buildDefaultAvatar(),
    );
  }

  /// Avatar por defecto con iniciales
  Widget _buildDefaultAvatar() {
    final initials = chat.participantName.isNotEmpty
        ? chat.participantName.split(' ').take(2).map((e) => e[0]).join('')
        : '?';

    return Center(
      child: Text(
        initials.toUpperCase(),
        style: TextStyle(
          // ✅ Color del texto controlable - solo naranja cuando showUnreadBorder es true
          color: (chat.isUnread && showUnreadBorder)
              ? Colors.orange
              : Get.theme.colorScheme.primary,
          fontSize: Get.height < 700 ? 16 : 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  /// Construye el contenido principal del chat
  Widget _buildChatContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Fila superior: Nombre y hora
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Nombre del participante
            Expanded(
              child: Text(
                chat.participantName,
                style: TextStyle(
                  fontWeight: chat.isUnread ? FontWeight.bold : FontWeight.w600,
                  fontSize: Get.height < 700 ? 15 : 17,
                  color: chat.isUnread
                      ? Colors.orange.shade800
                      : Get.theme.colorScheme.onSurface,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            // Hora del último mensaje
            Text(
              chat.formattedTime,
              style: TextStyle(
                fontSize: Get.height < 700 ? 11 : 12,
                color: chat.isUnread
                    ? Colors.orange.shade700
                    : Get.theme.colorScheme.onSecondary,
                fontWeight: chat.isUnread ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),

        const SizedBox(height: 4),

        // Rol del participante (si existe)
        if (chat.participantRole != null) ...[
          Text(
            chat.participantRole!,
            style: TextStyle(
              fontSize: Get.height < 700 ? 10 : 11,
              color: chat.isUnread
                  ? Colors.orange.shade600
                  : Get.theme.colorScheme.onSecondary,
              fontStyle: FontStyle.italic,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
        ],

        // Último mensaje con indicador
        Row(
          children: [
            Expanded(
              child: Text(
                chat.getTruncatedMessage(45), // Máximo 45 caracteres
                style: TextStyle(
                  fontSize: Get.height < 700 ? 12 : 13,
                  color: chat.isUnread
                      ? Get.theme.colorScheme.onSurface
                      : Get.theme.colorScheme.onSecondary,
                  fontWeight:
                      chat.isUnread ? FontWeight.w500 : FontWeight.normal,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            // Indicador de no leído
            if (chat.isUnread) ...[
              const SizedBox(width: 8),
              Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  color: Colors.orange,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
